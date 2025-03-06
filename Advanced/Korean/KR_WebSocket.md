# 파이썬 WebSocket

## 1. WebSocket 기초
WebSocket은 클라이언트와 서버 간의 양방향 실시간 통신을 제공하는 프로토콜입니다.

```python
import websockets
import asyncio

# 기본 WebSocket 서버
async def echo(websocket, path):
    async for message in websocket:
        await websocket.send(f"Echo: {message}")

# 서버 시작
async def start_server():
    server = await websockets.serve(echo, "localhost", 8765)
    await server.wait_closed()

# 실행
asyncio.run(start_server())

# 기본 WebSocket 클라이언트
async def connect_to_server():
    async with websockets.connect("ws://localhost:8765") as websocket:
        await websocket.send("Hello!")
        response = await websocket.recv()
        print(response)
```

## 2. 이벤트 핸들링

```python
class WebSocketServer:
    def __init__(self):
        self.clients = set()
    
    async def register(self, websocket):
        self.clients.add(websocket)
        try:
            await self.handle_client(websocket)
        finally:
            self.clients.remove(websocket)
    
    async def handle_client(self, websocket):
        try:
            async for message in websocket:
                await self.broadcast(message)
        except websockets.exceptions.ConnectionClosed:
            pass
    
    async def broadcast(self, message):
        if self.clients:
            await asyncio.gather(
                *[client.send(message) for client in self.clients]
            )

# 서버 시작
server = WebSocketServer()
start_server = websockets.serve(server.register, "localhost", 8765)
asyncio.get_event_loop().run_until_complete(start_server)
asyncio.get_event_loop().run_forever()
```

## 3. 에러 처리와 재연결

```python
class WebSocketClient:
    def __init__(self, uri):
        self.uri = uri
        self.websocket = None
        self.retry_count = 0
        self.max_retries = 5
    
    async def connect(self):
        while self.retry_count < self.max_retries:
            try:
                self.websocket = await websockets.connect(self.uri)
                self.retry_count = 0
                return True
            except websockets.exceptions.ConnectionClosed:
                self.retry_count += 1
                await asyncio.sleep(2 ** self.retry_count)
        return False
    
    async def receive_messages(self):
        while True:
            try:
                message = await self.websocket.recv()
                await self.handle_message(message)
            except websockets.exceptions.ConnectionClosed:
                if not await self.connect():
                    break
    
    async def handle_message(self, message):
        print(f"받은 메시지: {message}")
```

## 4. 프로토콜 구현

```python
import json

class WebSocketProtocol:
    def __init__(self):
        self.handlers = {}
    
    def register_handler(self, event_type, handler):
        self.handlers[event_type] = handler
    
    async def handle_message(self, websocket, message):
        try:
            data = json.loads(message)
            event_type = data.get('type')
            payload = data.get('payload')
            
            if event_type in self.handlers:
                response = await self.handlers[event_type](payload)
                await websocket.send(json.dumps({
                    'type': f"{event_type}_response",
                    'payload': response
                }))
            else:
                await websocket.send(json.dumps({
                    'type': 'error',
                    'payload': '알 수 없는 이벤트 타입'
                }))
        except json.JSONDecodeError:
            await websocket.send(json.dumps({
                'type': 'error',
                'payload': '잘못된 JSON 형식'
            }))
```

## 5. 보안 구현

```python
import jwt
from datetime import datetime, timedelta

class SecureWebSocket:
    def __init__(self, secret_key):
        self.secret_key = secret_key
    
    def create_token(self, user_id):
        payload = {
            'user_id': user_id,
            'exp': datetime.utcnow() + timedelta(hours=1)
        }
        return jwt.encode(payload, self.secret_key, algorithm='HS256')
    
    def verify_token(self, token):
        try:
            payload = jwt.decode(token, self.secret_key, 
                               algorithms=['HS256'])
            return payload['user_id']
        except jwt.ExpiredSignatureError:
            raise ValueError('토큰이 만료됨')
        except jwt.InvalidTokenError:
            raise ValueError('유효하지 않은 토큰')
    
    async def authenticate_connection(self, websocket, path):
        try:
            token = await websocket.recv()
            user_id = self.verify_token(token)
            return user_id
        except ValueError as e:
            await websocket.send(str(e))
            await websocket.close()
            return None
```

## 6. 실용적인 예제

### 채팅 서버
```python
class ChatServer:
    def __init__(self):
        self.rooms = {}
        self.clients = {}
    
    async def register(self, websocket):
        client_id = id(websocket)
        self.clients[client_id] = {'socket': websocket, 'rooms': set()}
        
        try:
            async for message in websocket:
                await self.handle_message(client_id, message)
        finally:
            await self.disconnect(client_id)
    
    async def handle_message(self, client_id, message):
        data = json.loads(message)
        if data['type'] == 'join':
            await self.join_room(client_id, data['room'])
        elif data['type'] == 'message':
            await self.broadcast_room(
                data['room'],
                client_id,
                data['content']
            )
    
    async def join_room(self, client_id, room):
        if room not in self.rooms:
            self.rooms[room] = set()
        self.rooms[room].add(client_id)
        self.clients[client_id]['rooms'].add(room)
    
    async def broadcast_room(self, room, sender_id, content):
        if room in self.rooms:
            message = json.dumps({
                'type': 'message',
                'sender': sender_id,
                'content': content
            })
            
            await asyncio.gather(*[
                self.clients[cid]['socket'].send(message)
                for cid in self.rooms[room]
            ])
```

### 실시간 모니터링
```python
class MonitoringServer:
    def __init__(self):
        self.clients = set()
        self.monitoring_task = None
    
    async def start_monitoring(self):
        while True:
            data = self.collect_metrics()
            await self.broadcast(data)
            await asyncio.sleep(1)
    
    def collect_metrics(self):
        import psutil
        return {
            'cpu': psutil.cpu_percent(),
            'memory': psutil.virtual_memory().percent,
            'disk': psutil.disk_usage('/').percent
        }
    
    async def register(self, websocket):
        self.clients.add(websocket)
        if not self.monitoring_task:
            self.monitoring_task = asyncio.create_task(
                self.start_monitoring()
            )
        
        try:
            await websocket.wait_closed()
        finally:
            self.clients.remove(websocket)
            if not self.clients:
                self.monitoring_task.cancel()
                self.monitoring_task = None
```

## 7. 주요 팁
- 연결 상태 관리
- 재연결 로직 구현
- 메시지 직렬화
- 에러 처리
- 보안 고려
- 성능 최적화
- 로깅 구현
- 테스트 작성
