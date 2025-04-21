# Python gRPC 개념 정리

---

## **1️⃣ gRPC 기초**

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
```

✅ **특징:**
- 프로토콜 버퍼
- 강력한 타입 시스템
- 다중 언어 지원

<br/>

---

## **2️⃣ 서버 구현**

```python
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
```

✅ **특징:**
- 서비스 구현
- 요청 처리
- 응답 생성

<br/>

---

## **3️⃣ 클라이언트 구현**

```python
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
```

✅ **특징:**
- 채널 설정
- 스텁 생성
- 에러 처리

---

## **4️⃣ 스트리밍**

```python
service UserService {
    rpc GetUserStream (UserRequest) returns (stream UserResponse) {}
    rpc CreateUsers (stream CreateUserRequest) returns (UsersResponse) {}
    rpc ChatStream (stream ChatMessage) returns (stream ChatMessage) {}
}

class UserServicer(user_pb2_grpc.UserServiceServicer):
    async def GetUserStream(self, request, context):
        users = get_users_batch(request.user_id)
        for user in users:
            yield user_pb2.UserResponse(
                user_id=user.id,
                name=user.name,
                email=user.email
            )
```

✅ **특징:**
- 서버 스트리밍
- 클라이언트 스트리밍
- 양방향 스트리밍

<br/>

---

## **5️⃣ 인터셉터**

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
```

✅ **특징:**
- 인증/인가
- 로깅
- 메타데이터 처리

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 프로토버프 설계 신중히
- 스트리밍 적절히 활용
- 에러 처리 표준화
- 인터셉터 활용
- 성능 최적화
- 보안 고려
- 모니터링 구현
- 테스트 작성

<br/>

---