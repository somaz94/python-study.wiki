# 파이썬 Sanic

## 1. Sanic 기초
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

## 2. 미들웨어와 리스너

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

## 3. 블루프린트와 라우팅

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

## 4. 인증과 보안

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

## 5. 데이터베이스 통합

```python
from databases import Database

database = Database('postgresql://user:password@localhost/test')

@app.listener('before_server_start')
async def connect_to_db(*args, **kwargs):
    await database.connect()

@app.listener('after_server_stop')
async def disconnect_from_db(*args, **kwargs):
    await database.disconnect()

class UserAPI:
    @app.route('/users/<user_id:int>')
    async def get_user(request, user_id):
        query = "SELECT * FROM users WHERE id = :id"
        user = await database.fetch_one(
            query=query,
            values={"id": user_id}
        )
        if user:
            return json(dict(user))
        return json({'error': '사용자를 찾을 수 없습니다'}, status=404)
```

## 6. 실용적인 예제

### RESTful API 구현
```python
from sanic_openapi import swagger_blueprint

app.blueprint(swagger_blueprint)

class ItemAPI:
    @app.get("/items")
    async def get_items(request):
        items = await database.fetch_all(
            "SELECT * FROM items"
        )
        return json([dict(item) for item in items])
    
    @app.post("/items")
    async def create_item(request):
        data = request.json
        query = """
            INSERT INTO items (name, description)
            VALUES (:name, :description)
            RETURNING id
        """
        item_id = await database.execute(
            query=query,
            values=data
        )
        return json({"id": item_id}, status=201)
    
    @app.put("/items/<item_id:int>")
    async def update_item(request, item_id):
        data = request.json
        query = """
            UPDATE items
            SET name = :name, description = :description
            WHERE id = :id
        """
        await database.execute(
            query=query,
            values={**data, "id": item_id}
        )
        return json({"status": "updated"})
```

### 웹소켓 구현
```python
from sanic.websocket import WebSocketProtocol

@app.websocket('/ws')
async def chat(request, ws):
    while True:
        data = await ws.recv()
        await ws.send(f"서버 응답: {data}")

# 웹소켓 서버 실행
if __name__ == "__main__":
    app.run(protocol=WebSocketProtocol)
```

### 파일 업로드 처리
```python
from sanic.response import file

@app.post("/upload")
async def upload_file(request):
    if not request.files:
        return json({"error": "파일이 없습니다"}, status=400)
    
    file = request.files.get('file')
    if not file:
        return json({"error": "파일이 없습니다"}, status=400)
    
    file_name = file.name
    file_path = f"uploads/{file_name}"
    
    await file.save(file_path)
    return json({
        "message": "파일이 업로드되었습니다",
        "file_name": file_name
    })

@app.get("/files/<file_name>")
async def get_file(request, file_name):
    return await file(f"uploads/{file_name}")
```

### 캐시 구현
```python
from aiocache import Cache
from aiocache.serializers import JsonSerializer

cache = Cache(Cache.MEMORY, serializer=JsonSerializer())

@app.get("/cached-data")
@cache.cached(ttl=300)  # 5분 캐시
async def get_cached_data(request):
    # 비용이 많이 드는 작업 시뮬레이션
    await asyncio.sleep(1)
    return json({
        "data": "캐시된 데이터",
        "timestamp": str(datetime.now())
    })
```

## 7. 주요 팁
- 비동기 코드 최적화
- 에러 처리 구현
- 미들웨어 활용
- 캐싱 전략
- 데이터베이스 최적화
- 보안 설정
- 로깅 구현
- 테스트 작성
