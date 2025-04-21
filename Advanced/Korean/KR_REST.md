# Python REST API 개념 정리

---

## **1️⃣ REST API 기초**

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

✅ **특징:**
- HTTP 메서드 구현
- 리소스 기반 설계
- 상태 코드 활용

<br/>

---

## **2️⃣ REST API 클라이언트**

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

✅ **특징:**
- 세션 관리
- 헤더 설정
- 에러 처리

<br/>

---

## **3️⃣ API 인증과 보안**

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

✅ **특징:**
- JWT 인증
- 데코레이터 패턴
- 에러 처리

<br/>

---

## **4️⃣ API 버전 관리**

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

✅ **특징:**
- 버전 관리
- URL 라우팅
- 헤더 기반 버전

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- API 문서화
- 적절한 HTTP 상태 코드 사용
- 요청 검증
- 응답 형식 표준화
- 보안 고려
- 캐싱 전략
- 속도 제한 구현
- 모니터링 추가

<br/>

---