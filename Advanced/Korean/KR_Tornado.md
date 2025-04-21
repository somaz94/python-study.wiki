# Python Tornado 개념 정리

---

## **1️⃣ Tornado 기초**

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

✅ **특징:**
- 비동기 처리
- 라우팅 설정
- HTTP 메서드 구현

<br/>

---

## **2️⃣ 비동기 처리**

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

✅ **특징:**
- 코루틴 사용
- WebSocket 지원
- 비동기 통신

<br/>

---

## **3️⃣ 데이터베이스 연동**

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

✅ **특징:**
- 데이터베이스 연결
- 쿼리 실행
- 에러 처리

<br/>

---

## **4️⃣ 인증과 보안**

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
```

✅ **특징:**
- JWT 인증
- 쿠키 관리
- 보안 설정

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 비동기 코드 최적화
- 에러 처리 구현
- 보안 설정 확인
- 로깅 설정
- 캐싱 전략
- 데이터베이스 최적화
- 테스트 작성
- 성능 모니터링

<br/>

---