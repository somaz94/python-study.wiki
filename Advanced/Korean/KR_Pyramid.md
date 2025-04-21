# Python Pyramid 개념 정리

---

## **1️⃣ Pyramid 기초**

Pyramid는 유연하고 확장 가능한 파이썬 웹 프레임워크입니다.

```python
from wsgiref.simple_server import make_server
from pyramid.config import Configurator
from pyramid.response import Response

def hello_world(request):
    return Response('Hello World!')

def create_user(request):
    user_data = request.json_body
    # 사용자 생성 로직
    return Response(json={'status': 'created'})

if __name__ == '__main__':
    with Configurator() as config:
        config.add_route('hello', '/')
        config.add_view(hello_world, route_name='hello')
        
        config.add_route('users', '/users')
        config.add_view(create_user, route_name='users', 
                       request_method='POST')
        
        app = config.make_wsgi_app()
    
    server = make_server('0.0.0.0', 6543, app)
    server.serve_forever()
```

✅ **특징:**
- 라우팅 설정
- 뷰 함수 정의
- WSGI 서버 실행

<br/>

---

## **2️⃣ 라우팅과 뷰**

```python
from pyramid.view import view_config
from pyramid.response import Response

@view_config(route_name='home', renderer='json')
def home(request):
    return {'message': 'Welcome!'}

@view_config(route_name='users', request_method='GET', renderer='json')
def get_users(request):
    users = [
        {'id': 1, 'name': 'User 1'},
        {'id': 2, 'name': 'User 2'}
    ]
    return {'users': users}

@view_config(route_name='user', request_method='GET', renderer='json')
def get_user(request):
    user_id = request.matchdict['id']
    return {'user': {'id': user_id, 'name': f'User {user_id}'}}

def includeme(config):
    config.add_route('home', '/')
    config.add_route('users', '/users')
    config.add_route('user', '/users/{id}')
```

✅ **특징:**
- 데코레이터 사용
- URL 패턴 매칭
- JSON 렌더링

<br/>

---

## **3️⃣ 데이터베이스 통합**

```python
from sqlalchemy import engine_from_config
from sqlalchemy.orm import sessionmaker
from pyramid.config import Configurator
from pyramid.response import Response
from models import Base, User

def get_db_session(request):
    maker = request.registry.dbmaker
    session = maker()
    
    def cleanup(request):
        if request.exception is not None:
            session.rollback()
        else:
            session.commit()
        session.close()
    
    request.add_finished_callback(cleanup)
    return session

@view_config(route_name='users', request_method='POST', renderer='json')
def create_user(request):
    session = request.db
    
    user_data = request.json_body
    user = User(
        name=user_data['name'],
        email=user_data['email']
    )
    
    session.add(user)
    session.flush()
    
    return {
        'id': user.id,
        'name': user.name,
        'email': user.email
    }
```

✅ **특징:**
- SQLAlchemy 통합
- 세션 관리
- 트랜잭션 처리

<br/>

---

## **4️⃣ 인증과 권한**

```python
from pyramid.authentication import AuthTktAuthenticationPolicy
from pyramid.authorization import ACLAuthorizationPolicy
from pyramid.security import (
    Allow,
    Everyone,
    Authenticated,
    ALL_PERMISSIONS
)

class RootFactory(object):
    __acl__ = [
        (Allow, Everyone, 'view'),
        (Allow, Authenticated, 'create'),
        (Allow, 'admin', ALL_PERMISSIONS)
    ]
    
    def __init__(self, request):
        pass

def groupfinder(userid, request):
    user = request.db.query(User).filter_by(id=userid).first()
    if user:
        return ['group:' + g.name for g in user.groups]

@view_config(route_name='secure', permission='view')
def secure_view(request):
    return Response('This is a secure view')
```

✅ **특징:**
- 인증 정책
- 권한 관리
- ACL 설정

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 설정 관리
- 라우팅 최적화
- 보안 설정
- 데이터베이스 설계
- 캐싱 전략
- 로깅 구현
- 테스트 작성
- 배포 전략

<br/>

---