# 파이썬 Tornado

## 1. Tornado 기초
Tornado는 비동기 네트워킹 라이브러리와 웹 프레임워크를 포함하는 파이썬 웹 프레임워크입니다.

```python
import tornado.ioloop
import tornado.web

class MainHandler(tornado.web.RequestHandler):
    def get(self):
        self.write("Hello, World!")

class UserHandler(tornado.web.RequestHandler):
    def get(self, user_id):
        user = self.get_user(user_id)
        self.write({"id": user_id, "data": user})
    
    def post(self):
        data = tornado.escape.json_decode(self.request.body)
        # 사용자 생성 로직
        self.write({"status": "created", "data": data})

def make_app():
    return tornado.web.Application([
        (r"/", MainHandler),
        (r"/users/([0-9]+)", UserHandler),
        (r"/users", UserHandler),
    ])

if __name__ == "__main__":
    app = make_app()
    app.listen(8888)
    tornado.ioloop.IOLoop.current().start()
```

## 2. 비동기 처리

```python
from tornado.gen import coroutine
from tornado.concurrent import Future

class AsyncHandler(tornado.web.RequestHandler):
    @coroutine
    def get(self):
        result = yield self.async_operation()
        self.write({"result": result})
    
    async def async_operation(self):
        # 비동기 작업 시뮬레이션
        await tornado.gen.sleep(1)
        return "async operation completed"

class WebSocketHandler(tornado.websocket.WebSocketHandler):
    async def open(self):
        print("WebSocket opened")
    
    async def on_message(self, message):
        await self.write_message(f"You said: {message}")
    
    def on_close(self):
        print("WebSocket closed")
```

## 3. 데이터베이스 연동

```python
import torndb
from tornado.gen import coroutine

class DatabaseMixin:
    @property
    def db(self):
        return self.application.db

class UserHandler(tornado.web.RequestHandler, DatabaseMixin):
    @coroutine
    def get(self, user_id):
        query = "SELECT * FROM users WHERE id = %s"
        user = yield self.db.execute(query, user_id)
        if not user:
            raise tornado.web.HTTPError(404)
        self.write({"user": user})

# 애플리케이션 설정
class Application(tornado.web.Application):
    def __init__(self):
        handlers = [
            (r"/users/([0-9]+)", UserHandler),
        ]
        settings = {
            "debug": True,
            "db_host": "localhost",
            "db_database": "test",
            "db_user": "user",
            "db_password": "password",
        }
        super(Application, self).__init__(handlers, **settings)
        
        # 데이터베이스 연결
        self.db = torndb.Connection(
            host=settings["db_host"],
            database=settings["db_database"],
            user=settings["db_user"],
            password=settings["db_password"],
        )
```

## 4. 인증과 보안

```python
from tornado.web import authenticated
import jwt

class BaseHandler(tornado.web.RequestHandler):
    def get_current_user(self):
        token = self.get_secure_cookie("token")
        if not token:
            return None
        try:
            user_data = jwt.decode(
                token, 
                self.settings["secret_key"],
                algorithms=["HS256"]
            )
            return user_data
        except:
            return None

class LoginHandler(BaseHandler):
    async def post(self):
        username = self.get_argument("username")
        password = self.get_argument("password")
        
        user = await self.authenticate_user(username, password)
        if user:
            token = jwt.encode(
                {"user_id": user["id"]},
                self.settings["secret_key"],
                algorithm="HS256"
            )
            self.set_secure_cookie("token", token)
            self.write({"token": token})
        else:
            raise tornado.web.HTTPError(401)

class SecureHandler(BaseHandler):
    @authenticated
    async def get(self):
        user = self.current_user
        self.write({"message": f"안녕하세요, {user['id']}님!"})
```

## 5. 템플릿 시스템

```python
class TemplateHandler(tornado.web.RequestHandler):
    def get(self):
        items = ["항목1", "항목2", "항목3"]
        self.render(
            "template.html",
            title="내 페이지",
            items=items
        )

# template.html
"""
<!DOCTYPE html>
<html>
<head>
    <title>{{ title }}</title>
</head>
<body>
    <h1>{{ title }}</h1>
    <ul>
        {% for item in items %}
            <li>{{ item }}</li>
        {% end %}
    </ul>
</body>
</html>
"""
```

## 6. 실용적인 예제

### 실시간 채팅 애플리케이션
```python
class ChatWebSocket(tornado.websocket.WebSocketHandler):
    clients = set()
    
    def check_origin(self, origin):
        return True
    
    async def open(self):
        ChatWebSocket.clients.add(self)
        await self.broadcast({"type": "status", "message": "새 사용자가 참여했습니다"})
    
    async def on_message(self, message):
        parsed = tornado.escape.json_decode(message)
        await self.broadcast({
            "type": "message",
            "user": parsed["user"],
            "message": parsed["message"]
        })
    
    def on_close(self):
        ChatWebSocket.clients.remove(self)
    
    async def broadcast(self, message):
        for client in ChatWebSocket.clients:
            await client.write_message(message)
```

### REST API 서비스
```python
class RESTHandler(tornado.web.RequestHandler):
    def set_default_headers(self):
        self.set_header("Content-Type", "application/json")
        self.set_header("Access-Control-Allow-Origin", "*")
    
    def write_error(self, status_code, **kwargs):
        self.write({"error": self._reason})

class UserRESTHandler(RESTHandler):
    async def get(self, user_id=None):
        if user_id:
            user = await self.get_user(user_id)
            if not user:
                raise tornado.web.HTTPError(404, "사용자를 찾을 수 없습니다")
            self.write(user)
        else:
            users = await self.get_all_users()
            self.write({"users": users})
    
    async def post(self):
        data = tornado.escape.json_decode(self.request.body)
        try:
            user_id = await self.create_user(data)
            self.set_status(201)
            self.write({"id": user_id})
        except ValueError as e:
            raise tornado.web.HTTPError(400, str(e))
```

### 파일 업로드 처리
```python
class FileUploadHandler(tornado.web.RequestHandler):
    async def post(self):
        file_info = self.request.files['file'][0]
        original_fname = file_info['filename']
        extension = os.path.splitext(original_fname)[1]
        fname = f'file_{str(uuid.uuid4())}{extension}'
        
        with open(os.path.join('uploads', fname), 'wb') as output_file:
            output_file.write(file_info['body'])
        
        self.write({
            'status': 'success',
            'filename': fname
        })
```

## 7. 주요 팁
- 비동기 처리 활용
- 웹소켓 최적화
- 보안 설정 확인
- 에러 처리 구현
- 로깅 설정
- 캐싱 전략
- 데이터베이스 최적화
- 테스트 작성
