# Python Sanic 개념 정리

---

## **1️⃣ Sanic 기초**

Sanic은 빠른 HTTP API를 구축하기 위한 비동기 웹 프레임워크입니다.

```python
from sanic import Sanic
from sanic.response import json

app = Sanic("MyApp")

@app.route("/")
async def test(request):
    return json({"hello": "world"})

@app.route("/users/<user_id:int>")
async def get_user(request, user_id):
    return json({
        "user_id": user_id,
        "name": "Test User",
        "email": "test@example.com"
    })

@app.post("/users")
async def create_user(request):
    data = request.json
    # 사용자 생성 로직
    return json({"status": "created", "data": data}, status=201)

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8000)
```

✅ **특징:**
- 비동기 처리
- 라우팅 설정
- JSON 응답

<br/>

---

## **2️⃣ 미들웨어와 리스너**

```python
@app.middleware('request')
async def add_request_id(request):
    request.id = str(uuid.uuid4())

@app.middleware('response')
async def add_response_header(request, response):
    response.headers['X-Request-ID'] = request.id

@app.listener('before_server_start')
async def setup_db(app, loop):
    app.db = await create_db_pool(
        host='localhost',
        user='user',
        password='password',
        database='test'
    )

@app.listener('after_server_stop')
async def close_db(app, loop):
    await app.db.close()
```

✅ **특징:**
- 요청/응답 처리
- 서버 생명주기
- 데이터베이스 연결

<br/>

---

## **3️⃣ 블루프린트와 라우팅**

```python
from sanic import Blueprint

bp = Blueprint('my_blueprint', url_prefix='/api')

@bp.route('/items')
async def get_items(request):
    return json({"items": []})

@bp.route('/items/<item_id:int>', methods=['GET', 'PUT', 'DELETE'])
async def handle_item(request, item_id):
    if request.method == 'GET':
        return json({"item_id": item_id})
    elif request.method == 'PUT':
        return json({"status": "updated"})
    elif request.method == 'DELETE':
        return json({"status": "deleted"})

app.blueprint(bp)
```

✅ **특징:**
- 모듈화
- URL 접두사
- HTTP 메서드

<br/>

---

## **4️⃣ 인증과 보안**

```python
from functools import wraps
import jwt

def protected(f):
    @wraps(f)
    async def decorated_function(request, *args, **kwargs):
        auth_header = request.headers.get('Authorization')
        if not auth_header:
            return json(
                {'error': '인증이 필요합니다'}, 
                status=401
            )
        
        try:
            token = auth_header.split(' ')[1]
            payload = jwt.decode(
                token, 
                app.config.SECRET_KEY,
                algorithms=['HS256']
            )
            request.user = payload
            return await f(request, *args, **kwargs)
        except jwt.ExpiredSignatureError:
            return json(
                {'error': '토큰이 만료되었습니다'}, 
                status=401
            )
        except jwt.InvalidTokenError:
            return json(
                {'error': '유효하지 않은 토큰입니다'}, 
                status=401
            )
    
    return decorated_function

@app.route('/protected')
@protected
async def protected_route(request):
    return json({'user': request.user})
```

✅ **특징:**
- JWT 인증
- 데코레이터 패턴
- 에러 처리

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 비동기 코드 최적화
- 에러 처리 구현
- 미들웨어 활용
- 캐싱 전략
- 데이터베이스 최적화
- 보안 설정
- 로깅 구현
- 테스트 작성

<br/>

---