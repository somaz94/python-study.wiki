# 파이썬 REST API

## 1. REST API 기초
REST(Representational State Transfer)는 웹 서비스를 위한 아키텍처 스타일입니다.

```python
from flask import Flask, request, jsonify
from flask_restful import Resource, Api

app = Flask(__name__)
api = Api(app)

# 기본 REST 엔드포인트
class UserResource(Resource):
    def get(self, user_id):
        # GET 요청 처리
        return {'user_id': user_id}
    
    def post(self):
        # POST 요청 처리
        data = request.get_json()
        return {'status': 'created'}, 201
    
    def put(self, user_id):
        # PUT 요청 처리
        data = request.get_json()
        return {'status': 'updated'}
    
    def delete(self, user_id):
        # DELETE 요청 처리
        return '', 204

api.add_resource(UserResource, '/users/<int:user_id>')
```

## 2. REST API 클라이언트

```python
import requests

class RESTClient:
    def __init__(self, base_url, api_key=None):
        self.base_url = base_url.rstrip('/')
        self.session = requests.Session()
        
        if api_key:
            self.session.headers.update({
                'Authorization': f'Bearer {api_key}',
                'Content-Type': 'application/json'
            })
    
    def get(self, endpoint, params=None):
        url = f"{self.base_url}/{endpoint.lstrip('/')}"
        response = self.session.get(url, params=params)
        response.raise_for_status()
        return response.json()
    
    def post(self, endpoint, data):
        url = f"{self.base_url}/{endpoint.lstrip('/')}"
        response = self.session.post(url, json=data)
        response.raise_for_status()
        return response.json()
```

## 3. API 인증과 보안

```python
from functools import wraps
import jwt

def require_auth(f):
    @wraps(f)
    def decorated(*args, **kwargs):
        auth_header = request.headers.get('Authorization')
        if not auth_header:
            return {'message': '인증 토큰이 필요합니다'}, 401
        
        try:
            token = auth_header.split(' ')[1]
            payload = jwt.decode(
                token, 
                app.config['SECRET_KEY'],
                algorithms=['HS256']
            )
            return f(*args, **kwargs)
        except jwt.ExpiredSignatureError:
            return {'message': '토큰이 만료되었습니다'}, 401
        except jwt.InvalidTokenError:
            return {'message': '유효하지 않은 토큰입니다'}, 401
    
    return decorated

class SecureResource(Resource):
    @require_auth
    def get(self):
        return {'message': '보호된 리소스'}
```

## 4. API 버전 관리

```python
class APIv1(Resource):
    def get(self):
        return {'version': '1.0', 'data': 'some data'}

class APIv2(Resource):
    def get(self):
        return {'version': '2.0', 'data': 'enhanced data'}

# URL 기반 버전 관리
api.add_resource(APIv1, '/v1/resource')
api.add_resource(APIv2, '/v2/resource')

# 헤더 기반 버전 관리
class VersionedResource(Resource):
    def get(self):
        version = request.headers.get('API-Version', '1.0')
        if version == '1.0':
            return {'version': '1.0', 'data': 'some data'}
        elif version == '2.0':
            return {'version': '2.0', 'data': 'enhanced data'}
```

## 5. 응답 형식과 에러 처리

```python
class APIResponse:
    @staticmethod
    def success(data=None, message=None, status_code=200):
        response = {
            'success': True,
            'data': data,
            'message': message
        }
        return response, status_code
    
    @staticmethod
    def error(message, status_code=400):
        response = {
            'success': False,
            'error': message
        }
        return response, status_code

class UserAPI(Resource):
    def get(self, user_id):
        try:
            user = find_user(user_id)
            if not user:
                return APIResponse.error(
                    '사용자를 찾을 수 없습니다', 
                    404
                )
            return APIResponse.success(user)
        except Exception as e:
            return APIResponse.error(str(e), 500)
```

## 6. 실용적인 예제

### CRUD API 구현
```python
from flask_sqlalchemy import SQLAlchemy

db = SQLAlchemy(app)

class User(db.Model):
    id = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(80), nullable=False)
    email = db.Column(db.String(120), unique=True, nullable=False)

class UserAPI(Resource):
    def get(self, user_id=None):
        if user_id:
            user = User.query.get_or_404(user_id)
            return {
                'id': user.id,
                'name': user.name,
                'email': user.email
            }
        
        users = User.query.all()
        return [{
            'id': user.id,
            'name': user.name,
            'email': user.email
        } for user in users]
    
    def post(self):
        data = request.get_json()
        user = User(
            name=data['name'],
            email=data['email']
        )
        
        try:
            db.session.add(user)
            db.session.commit()
            return {'id': user.id}, 201
        except Exception as e:
            db.session.rollback()
            return {'error': str(e)}, 400
```

### 페이지네이션 구현
```python
class PaginatedResource(Resource):
    def get(self):
        page = request.args.get('page', 1, type=int)
        per_page = request.args.get('per_page', 10, type=int)
        
        pagination = User.query.paginate(
            page=page,
            per_page=per_page,
            error_out=False
        )
        
        return {
            'items': [{
                'id': user.id,
                'name': user.name
            } for user in pagination.items],
            'meta': {
                'page': page,
                'per_page': per_page,
                'total': pagination.total,
                'pages': pagination.pages
            }
        }
```

### 캐시 구현
```python
from functools import wraps
from datetime import datetime, timedelta

def cache_response(timeout=5):
    def decorator(f):
        cache = {}
        
        @wraps(f)
        def decorated(*args, **kwargs):
            key = str(args) + str(kwargs)
            
            if key in cache:
                result, timestamp = cache[key]
                if datetime.now() - timestamp < timedelta(minutes=timeout):
                    return result
            
            result = f(*args, **kwargs)
            cache[key] = (result, datetime.now())
            return result
        
        return decorated
    return decorator

class CachedResource(Resource):
    @cache_response(timeout=5)
    def get(self):
        # 비용이 많이 드는 연산
        return {'data': 'expensive computation result'}
```

## 7. 주요 팁
- API 문서화
- 적절한 HTTP 상태 코드 사용
- 요청 검증
- 응답 형식 표준화
- 보안 고려
- 캐싱 전략
- 속도 제한 구현
- 모니터링 추가
