# 파이썬 Pyramid

## 1. Pyramid 기초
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

## 2. 라우팅과 뷰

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
    # 사용자 조회 로직
    return {'user': {'id': user_id, 'name': f'User {user_id}'}}

def includeme(config):
    config.add_route('home', '/')
    config.add_route('users', '/users')
    config.add_route('user', '/users/{id}')
```

## 3. 데이터베이스 통합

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

## 4. 인증과 권한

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

def main(global_config, **settings):
    config = Configurator(settings=settings)
    
    # 보안 정책 설정
    authn_policy = AuthTktAuthenticationPolicy(
        'seekrit',
        callback=groupfinder,
        hashalg='sha512'
    )
    authz_policy = ACLAuthorizationPolicy()
    
    config.set_authentication_policy(authn_policy)
    config.set_authorization_policy(authz_policy)
```

## 5. 템플릿과 정적 파일

```python
from pyramid.renderers import render_to_response

@view_config(route_name='home', renderer='templates/home.jinja2')
def home(request):
    return {
        'project': 'Pyramid',
        'title': 'Welcome'
    }

# templates/home.jinja2
"""
<!DOCTYPE html>
<html>
<head>
    <title>{{title}}</title>
</head>
<body>
    <h1>Welcome to {{project}}</h1>
    <p>This is a Pyramid application.</p>
</body>
</html>
"""

def includeme(config):
    config.add_static_view('static', 'static', cache_max_age=3600)
```

## 6. 실용적인 예제

### RESTful API 구현
```python
@view_config(route_name='api_users', renderer='json')
class UserAPI:
    def __init__(self, request):
        self.request = request
    
    def get(self):
        users = self.request.db.query(User).all()
        return {
            'users': [
                {
                    'id': user.id,
                    'name': user.name,
                    'email': user.email
                }
                for user in users
            ]
        }
    
    def post(self):
        user_data = self.request.json_body
        user = User(**user_data)
        self.request.db.add(user)
        return {
            'id': user.id,
            'name': user.name,
            'email': user.email
        }

def includeme(config):
    config.add_route('api_users', '/api/users')
    config.scan()
```

### 파일 업로드 처리
```python
import os
import shutil
from pyramid.response import FileResponse

@view_config(route_name='upload', request_method='POST')
def upload_file(request):
    filename = request.POST['file'].filename
    input_file = request.POST['file'].file
    
    file_path = os.path.join('uploads', filename)
    
    temp_file_path = file_path + '~'
    input_file.seek(0)
    with open(temp_file_path, 'wb') as output_file:
        shutil.copyfileobj(input_file, output_file)
    
    os.rename(temp_file_path, file_path)
    
    return Response('파일이 업로드되었습니다')

@view_config(route_name='download')
def download_file(request):
    filename = request.matchdict['filename']
    file_path = os.path.join('uploads', filename)
    
    return FileResponse(
        file_path,
        request=request,
        content_type='application/octet-stream'
    )
```

### 이벤트 시스템
```python
from pyramid.events import subscriber, NewRequest

@subscriber(NewRequest)
def add_cors_headers(event):
    def cors_headers(request, response):
        response.headers.update({
            'Access-Control-Allow-Origin': '*',
            'Access-Control-Allow-Methods': 'GET,POST,PUT,DELETE',
            'Access-Control-Allow-Headers': 'Content-Type,Authorization'
        })
    
    event.request.add_response_callback(cors_headers)

class UserEvent:
    def __init__(self, request, user):
        self.request = request
        self.user = user

@subscriber(UserEvent)
def handle_user_event(event):
    # 사용자 이벤트 처리
    user = event.user
    request = event.request
    # 로깅, 알림 등의 처리
```

## 7. 주요 팁
- 설정 관리
- 라우팅 최적화
- 보안 설정
- 데이터베이스 설계
- 캐싱 전략
- 로깅 구현
- 테스트 작성
- 배포 전략
