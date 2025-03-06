# 파이썬 gRPC

## 1. gRPC 기초
gRPC는 구글이 개발한 고성능 RPC(Remote Procedure Call) 프레임워크입니다.

```python
# 프로토버프 정의 (user.proto)
syntax = "proto3";

package user;

service UserService {
    rpc GetUser (UserRequest) returns (UserResponse) {}
    rpc CreateUser (CreateUserRequest) returns (UserResponse) {}
}

message UserRequest {
    string user_id = 1;
}

message CreateUserRequest {
    string name = 1;
    string email = 2;
}

message UserResponse {
    string user_id = 1;
    string name = 2;
    string email = 3;
}

# 서버 구현
import grpc
from concurrent import futures
import user_pb2
import user_pb2_grpc

class UserServicer(user_pb2_grpc.UserServiceServicer):
    def GetUser(self, request, context):
        user = find_user(request.user_id)
        return user_pb2.UserResponse(
            user_id=user.id,
            name=user.name,
            email=user.email
        )
    
    def CreateUser(self, request, context):
        user = create_user(request.name, request.email)
        return user_pb2.UserResponse(
            user_id=user.id,
            name=user.name,
            email=user.email
        )

def serve():
    server = grpc.server(futures.ThreadPoolExecutor(max_workers=10))
    user_pb2_grpc.add_UserServiceServicer_to_server(
        UserServicer(), server
    )
    server.add_insecure_port('[::]:50051')
    server.start()
    server.wait_for_termination()
```

## 2. 클라이언트 구현

```python
import grpc
import user_pb2
import user_pb2_grpc

class UserClient:
    def __init__(self):
        self.channel = grpc.insecure_channel('localhost:50051')
        self.stub = user_pb2_grpc.UserServiceStub(self.channel)
    
    def get_user(self, user_id):
        request = user_pb2.UserRequest(user_id=user_id)
        try:
            response = self.stub.GetUser(request)
            return {
                'user_id': response.user_id,
                'name': response.name,
                'email': response.email
            }
        except grpc.RpcError as e:
            print(f"RPC 에러: {e.details()}")
            return None
    
    def create_user(self, name, email):
        request = user_pb2.CreateUserRequest(
            name=name,
            email=email
        )
        try:
            response = self.stub.CreateUser(request)
            return {
                'user_id': response.user_id,
                'name': response.name,
                'email': response.email
            }
        except grpc.RpcError as e:
            print(f"RPC 에러: {e.details()}")
            return None
```

## 3. 스트리밍 구현

```python
# 프로토버프 정의
service UserService {
    rpc GetUserStream (UserRequest) returns (stream UserResponse) {}
    rpc CreateUsers (stream CreateUserRequest) returns (UsersResponse) {}
    rpc ChatStream (stream ChatMessage) returns (stream ChatMessage) {}
}

# 서버 구현
class UserServicer(user_pb2_grpc.UserServiceServicer):
    async def GetUserStream(self, request, context):
        users = get_users_batch(request.user_id)
        for user in users:
            yield user_pb2.UserResponse(
                user_id=user.id,
                name=user.name,
                email=user.email
            )
    
    async def CreateUsers(self, request_iterator, context):
        users = []
        async for request in request_iterator:
            user = create_user(request.name, request.email)
            users.append(user)
        return user_pb2.UsersResponse(users=users)
    
    async def ChatStream(self, request_iterator, context):
        async for message in request_iterator:
            # 메시지 처리 및 응답
            response = process_message(message)
            yield response
```

## 4. 인터셉터 구현

```python
class AuthInterceptor(grpc.ServerInterceptor):
    def intercept_service(self, continuation, handler_call_details):
        metadata = dict(handler_call_details.invocation_metadata)
        token = metadata.get('authorization')
        
        if not token:
            return self._unauthenticated()
        
        try:
            user = verify_token(token)
            context = set_user_context(user)
            return continuation(handler_call_details, context)
        except Exception:
            return self._unauthenticated()
    
    def _unauthenticated(self):
        return grpc.unary_unary_rpc_method_handler(
            lambda req, ctx: ctx.abort(
                grpc.StatusCode.UNAUTHENTICATED,
                '인증이 필요합니다'
            )
        )

# 서버에 인터셉터 추가
server = grpc.server(
    futures.ThreadPoolExecutor(max_workers=10),
    interceptors=[AuthInterceptor()]
)
```

## 5. 에러 처리

```python
class ErrorHandler:
    @staticmethod
    def handle_error(context, error):
        if isinstance(error, NotFoundError):
            context.abort(
                grpc.StatusCode.NOT_FOUND,
                str(error)
            )
        elif isinstance(error, ValidationError):
            context.abort(
                grpc.StatusCode.INVALID_ARGUMENT,
                str(error)
            )
        else:
            context.abort(
                grpc.StatusCode.INTERNAL,
                '내부 서버 오류'
            )

class UserServicer(user_pb2_grpc.UserServiceServicer):
    def GetUser(self, request, context):
        try:
            user = find_user(request.user_id)
            if not user:
                raise NotFoundError('사용자를 찾을 수 없습니다')
            return user_pb2.UserResponse(
                user_id=user.id,
                name=user.name,
                email=user.email
            )
        except Exception as e:
            ErrorHandler.handle_error(context, e)
```

## 6. 실용적인 예제

### 채팅 서비스
```python
# chat.proto
service ChatService {
    rpc JoinChat (JoinRequest) returns (stream ChatMessage) {}
    rpc SendMessage (ChatMessage) returns (SendResponse) {}
}

# 서버 구현
class ChatServicer(chat_pb2_grpc.ChatServiceServicer):
    def __init__(self):
        self.chats = {}
    
    async def JoinChat(self, request, context):
        chat_id = request.chat_id
        if chat_id not in self.chats:
            self.chats[chat_id] = []
        
        queue = asyncio.Queue()
        self.chats[chat_id].append(queue)
        
        try:
            while True:
                message = await queue.get()
                yield chat_pb2.ChatMessage(
                    user_id=message.user_id,
                    content=message.content,
                    timestamp=message.timestamp
                )
        except Exception:
            self.chats[chat_id].remove(queue)
    
    async def SendMessage(self, request, context):
        chat_id = request.chat_id
        if chat_id in self.chats:
            for queue in self.chats[chat_id]:
                await queue.put(request)
        return chat_pb2.SendResponse(success=True)
```

### 파일 전송
```python
# file.proto
service FileService {
    rpc UploadFile (stream FileChunk) returns (UploadResponse) {}
    rpc DownloadFile (FileRequest) returns (stream FileChunk) {}
}

# 서버 구현
class FileServicer(file_pb2_grpc.FileServiceServicer):
    async def UploadFile(self, request_iterator, context):
        file_data = bytearray()
        
        async for chunk in request_iterator:
            if chunk.metadata:
                filename = chunk.metadata.filename
            else:
                file_data.extend(chunk.content)
        
        # 파일 저장
        save_file(filename, file_data)
        return file_pb2.UploadResponse(success=True)
    
    async def DownloadFile(self, request, context):
        filename = request.filename
        chunk_size = 1024 * 1024  # 1MB
        
        # 메타데이터 전송
        yield file_pb2.FileChunk(
            metadata=file_pb2.FileMetadata(filename=filename)
        )
        
        # 파일 내용 전송
        with open(filename, 'rb') as f:
            while True:
                chunk = f.read(chunk_size)
                if not chunk:
                    break
                yield file_pb2.FileChunk(content=chunk)
```

## 7. 주요 팁
- 프로토버프 설계 신중히
- 스트리밍 적절히 활용
- 에러 처리 표준화
- 인터셉터 활용
- 성능 최적화
- 보안 고려
- 모니터링 구현
