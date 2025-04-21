# Python Flask 개념 정리

---

## **1️⃣ Flask 기초**

Flask는 가볍고 유연한 파이썬 웹 프레임워크입니다.

```python
from flask import Flask, request, jsonify

app = Flask(__name__)

@app.route('/')
def hello_world():
    return 'Hello, World!'

@app.route('/users/<int:user_id>')
def get_user(user_id):
    user = find_user(user_id)
    if not user:
        return jsonify({'error': '사용자를 찾을 수 없습니다'}), 404
    return jsonify(user)

@app.route('/users', methods=['POST'])
def create_user():
    data = request.get_json()
    user = create_new_user(data)
    return jsonify(user), 201
```

✅ **특징:**
- 간단한 라우팅
- JSON 응답
- HTTP 메서드 지원

<br/>

---

## **2️⃣ 블루프린트와 구조화**

```python
from flask import Blueprint

# blueprints/user.py
user_bp = Blueprint('user', __name__)

@user_bp.route('/')
def user_list():
    users = get_all_users()
    return jsonify(users)

@user_bp.route('/<int:user_id>')
def user_detail(user_id):
    user = get_user(user_id)
    return jsonify(user)

# app.py
from blueprints.user import user_bp

app = Flask(__name__)
app.register_blueprint(user_bp, url_prefix='/users')
```

✅ **특징:**
- 모듈화
- 코드 구조화
- URL 프리픽스

<br/>

---

## **3️⃣ 데이터베이스 통합**

```python
from flask_sqlalchemy import SQLAlchemy

app.config['SQLALCHEMY_DATABASE_URI'] = 'sqlite:///app.db'
db = SQLAlchemy(app)

class User(db.Model):
    id = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(80), nullable=False)
    email = db.Column(db.String(120), unique=True, nullable=False)
    
    def to_dict(self):
        return {
            'id': self.id,
            'name': self.name,
            'email': self.email
        }
```

✅ **특징:**
- ORM 지원
- 모델 정의
- 쿼리 인터페이스

<br/>

---

## **4️⃣ 인증과 보안**

```python
from flask_login import LoginManager, UserMixin, login_required
from werkzeug.security import generate_password_hash, check_password_hash

login_manager = LoginManager()
login_manager.init_app(app)

class User(UserMixin, db.Model):
    id = db.Column(db.Integer, primary_key=True)
    username = db.Column(db.String(80), unique=True)
    password_hash = db.Column(db.String(120))
    
    def set_password(self, password):
        self.password_hash = generate_password_hash(password)
    
    def check_password(self, password):
        return check_password_hash(self.password_hash, password)
```

✅ **특징:**
- 사용자 인증
- 비밀번호 해싱
- 세션 관리

<br/>

---

## **5️⃣ 에러 처리와 로깅**

```python
import logging
from logging.handlers import RotatingFileHandler

@app.errorhandler(404)
def not_found_error(error):
    return jsonify({'error': '페이지를 찾을 수 없습니다'}), 404

@app.errorhandler(500)
def internal_error(error):
    db.session.rollback()
    return jsonify({'error': '서버 오류가 발생했습니다'}), 500

# 로깅 설정
if not app.debug:
    file_handler = RotatingFileHandler('app.log', maxBytes=10240, backupCount=10)
    file_handler.setFormatter(logging.Formatter(
        '%(asctime)s %(levelname)s: %(message)s [in %(pathname)s:%(lineno)d]'
    ))
    app.logger.addHandler(file_handler)
```

✅ **특징:**
- 에러 핸들링
- 로그 관리
- 디버깅 지원

<br/>

---

## **6️⃣ 실용적인 기능**

```python
# RESTful API
from flask_restful import Resource, Api

api = Api(app)

class UserResource(Resource):
    def get(self, user_id=None):
        if user_id:
            user = User.query.get_or_404(user_id)
            return user.to_dict()
        return [user.to_dict() for user in User.query.all()]

# 웹소켓
from flask_socketio import SocketIO, emit

socketio = SocketIO(app)

@socketio.on('message')
def handle_message(message):
    emit('response', {'data': f'받은 메시지: {message}'}, broadcast=True)
```

✅ **특징:**
- RESTful API
- 웹소켓 지원
- 실시간 통신

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 적절한 구조화
- 보안 설정 확인
- 에러 처리 구현
- 로깅 설정
- 캐싱 전략
- 데이터베이스 최적화
- 테스트 작성
- 문서화

<br/>

---