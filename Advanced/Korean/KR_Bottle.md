# Python Bottle 개념 정리

---

## **1️⃣ Bottle 기초**

Bottle은 단일 파일로 구성된 간단하고 가벼운 WSGI 웹 프레임워크입니다.

```python
from bottle import Bottle, run, response

app = Bottle()

@app.route('/')
def hello():
    return 'Hello World!'

@app.route('/api/users/<id:int>')
def get_user(id):
    response.content_type = 'application/json'
    return {
        'id': id,
        'name': f'User {id}',
        'email': f'user{id}@example.com'
    }

@app.route('/api/users', method='POST')
def create_user():
    data = request.json
    # 사용자 생성 로직
    return {'status': 'created', 'data': data}

if __name__ == '__main__':
    run(app, host='localhost', port=8080, debug=True)
```

✅ **특징:**
- 단일 파일 구성
- 간단한 라우팅 시스템
- JSON 응답 지원

<br/>

---

## **2️⃣ 라우팅과 HTTP 메서드**

```python
from bottle import route, get, post, put, delete

@route('/hello/<name>')
def hello(name):
    return f'Hello {name}!'

@get('/api/items')
def get_items():
    return {'items': ['item1', 'item2', 'item3']}

@post('/api/items')
def create_item():
    data = request.json
    # 아이템 생성 로직
    return {'status': 'created'}

@put('/api/items/<id:int>')
def update_item(id):
    data = request.json
    # 아이템 업데이트 로직
    return {'status': 'updated'}

@delete('/api/items/<id:int>')
def delete_item(id):
    # 아이템 삭제 로직
    return {'status': 'deleted'}
```

✅ **특징:**
- 다양한 HTTP 메서드 지원
- URL 패턴 매칭
- 데코레이터 기반 라우팅

<br/>

---

## **3️⃣ 템플릿과 정적 파일**

```python
from bottle import template, static_file

@route('/static/<filename:path>')
def serve_static(filename):
    return static_file(filename, root='./static')

@route('/hello/<name>')
def hello_template(name):
    return template('hello_template', name=name)

# views/hello_template.tpl
"""
<!DOCTYPE html>
<html>
<head>
    <title>Hello {{name}}</title>
</head>
<body>
    <h1>Hello {{name}}!</h1>
</body>
</html>
"""
```

✅ **특징:**
- 템플릿 엔진 내장
- 정적 파일 서빙
- 간단한 템플릿 문법

<br/>

---

## **4️⃣ 데이터베이스 통합**

```python
import sqlite3
from bottle import response

def db_connection():
    return sqlite3.connect('database.db')

@route('/users')
def get_users():
    conn = db_connection()
    c = conn.cursor()
    
    try:
        c.execute('SELECT * FROM users')
        users = [
            {'id': row[0], 'name': row[1], 'email': row[2]}
            for row in c.fetchall()
        ]
        return {'users': users}
    finally:
        conn.close()

@post('/users')
def create_user():
    data = request.json
    conn = db_connection()
    c = conn.cursor()
    
    try:
        c.execute(
            'INSERT INTO users (name, email) VALUES (?, ?)',
            (data['name'], data['email'])
        )
        conn.commit()
        return {'id': c.lastrowid}
    finally:
        conn.close()
```

✅ **특징:**
- 다양한 DB 지원
- 커넥션 관리
- 트랜잭션 처리

<br/>

---

## **5️⃣ 미들웨어와 플러그인**

```python
from bottle import hook, response

@hook('before_request')
def setup_request():
    request.db = db_connection()

@hook('after_request')
def cleanup_request():
    if hasattr(request, 'db'):
        request.db.close()

class AuthPlugin:
    def apply(self, callback, route):
        def wrapper(*args, **kwargs):
            token = request.headers.get('Authorization')
            if not token:
                response.status = 401
                return {'error': '인증이 필요합니다'}
            
            # 토큰 검증 로직
            return callback(*args, **kwargs)
        return wrapper

app.install(AuthPlugin())
```

✅ **특징:**
- 미들웨어 시스템
- 플러그인 아키텍처
- 인증 처리 지원

<br/>

---

## **6️⃣ 실용적인 예제**

### RESTful API 구현
```python
class UserAPI:
    def __init__(self):
        self.users = {}
    
    @route('/api/users', method='GET')
    def get_users(self):
        return {'users': list(self.users.values())}
    
    @route('/api/users/<id:int>', method='GET')
    def get_user(self, id):
        user = self.users.get(id)
        if not user:
            response.status = 404
            return {'error': '사용자를 찾을 수 없습니다'}
        return user
    
    @route('/api/users', method='POST')
    def create_user(self):
        data = request.json
        user_id = len(self.users) + 1
        user = {
            'id': user_id,
            'name': data['name'],
            'email': data['email']
        }
        self.users[user_id] = user
        response.status = 201
        return user

api = UserAPI()
```

### 파일 업로드 처리
```python
@route('/upload', method='POST')
def upload_file():
    upload = request.files.get('upload')
    if not upload:
        return {'error': '파일이 없습니다'}
    
    name, ext = os.path.splitext(upload.filename)
    if ext not in ('.png', '.jpg', '.jpeg'):
        return {'error': '지원하지 않는 파일 형식입니다'}
    
    save_path = f"uploads/{upload.filename}"
    upload.save(save_path)
    return {'filename': upload.filename}

@route('/uploads/<filename:path>')
def serve_upload(filename):
    return static_file(filename, root='./uploads')
```

<br/>

### 세션 관리
```python
from bottle import request, response
import uuid

class Session:
    def __init__(self):
        self.sessions = {}
    
    def create_session(self, user_id):
        session_id = str(uuid.uuid4())
        self.sessions[session_id] = {
            'user_id': user_id,
            'created_at': datetime.now()
        }
        return session_id
    
    def get_session(self, session_id):
        return self.sessions.get(session_id)
    
    def delete_session(self, session_id):
        self.sessions.pop(session_id, None)

session_manager = Session()

@route('/login', method='POST')
def login():
    data = request.json
    # 사용자 인증 로직
    user_id = authenticate_user(data)
    if user_id:
        session_id = session_manager.create_session(user_id)
        response.set_cookie('session_id', session_id)
        return {'status': 'logged in'}
    
    response.status = 401
    return {'error': '인증 실패'}
```

<br/>

### 에러 처리
```python
@error(404)
def error404(error):
    return {
        'error': '페이지를 찾을 수 없습니다',
        'status': 404
    }

@error(500)
def error500(error):
    return {
        'error': '서버 오류가 발생했습니다',
        'status': 500
    }

def handle_errors(fn):
    def wrapper(*args, **kwargs):
        try:
            return fn(*args, **kwargs)
        except Exception as e:
            response.status = 500
            return {'error': str(e)}
    return wrapper
```

✅ **주요 팁:**
- 라우팅 최적화
- 에러 처리 구현
- 세션 관리
- 보안 설정
- 데이터베이스 연결 관리
- 정적 파일 처리
- 로깅 설정
- 배포 전략

<br/>

---