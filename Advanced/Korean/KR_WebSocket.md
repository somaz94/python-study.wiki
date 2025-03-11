### 📌 Python WebSocket 개념 정리

---

## **1️⃣ WebSocket 기초**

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

✅ **특징:**
- 양방향 통신
- 비동기 처리
- 실시간 데이터 전송

---

## **2️⃣ 이벤트 핸들링**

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
```

✅ **특징:**
- 클라이언트 관리
- 메시지 브로드캐스트
- 연결 관리

---

## **3️⃣ 에러 처리와 재연결**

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
```

✅ **특징:**
- 자동 재연결
- 에러 처리
- 지수 백오프

---

## **4️⃣ 프로토콜 구현**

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
        except json.JSONDecodeError:
            await websocket.send(json.dumps({
                'type': 'error',
                'payload': '잘못된 JSON 형식'
            }))
```

✅ **특징:**
- 이벤트 기반 처리
- JSON 메시지 포맷
- 에러 핸들링

---

## **5️⃣ 보안 구현**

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
    
    async def authenticate_connection(self, websocket, path):
        try:
            token = await websocket.recv()
            user_id = self.verify_token(token)
            return user_id
        except ValueError as e:
            await websocket.close()
            return None
```

✅ **특징:**
- JWT 인증
- 토큰 검증
- 보안 연결

---

## **주요 팁**
✅ **모범 사례:**
- 연결 상태 관리
- 재연결 로직 구현
- 메시지 직렬화
- 에러 처리
- 보안 고려
- 성능 최적화
- 로깅 구현
- 테스트 작성
