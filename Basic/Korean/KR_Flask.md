# 파이썬 Flask

## 1. Flask 기초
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

## 2. 블루프린트와 구조화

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

## 3. 데이터베이스 통합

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

@app.route('/users', methods=['GET'])
def get_users():
    users = User.query.all()
    return jsonify([user.to_dict() for user in users])
```

## 4. 인증과 보안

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

@login_manager.user_loader
def load_user(user_id):
    return User.query.get(int(user_id))

@app.route('/protected')
@login_required
def protected():
    return '보호된 페이지입니다'
```

## 5. 에러 처리와 로깅

```python
import logging
from logging.handlers import RotatingFileHandler

# 에러 핸들러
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
    file_handler.setLevel(logging.INFO)
    app.logger.addHandler(file_handler)
    app.logger.setLevel(logging.INFO)
    app.logger.info('애플리케이션 시작')
```

## 6. 실용적인 예제

### RESTful API 구현
```python
from flask_restful import Resource, Api

api = Api(app)

class UserResource(Resource):
    def get(self, user_id=None):
        if user_id:
            user = User.query.get_or_404(user_id)
            return user.to_dict()
        users = User.query.all()
        return [user.to_dict() for user in users]
    
    def post(self):
        data = request.get_json()
        user = User(name=data['name'], email=data['email'])
        db.session.add(user)
        db.session.commit()
        return user.to_dict(), 201
    
    def put(self, user_id):
        user = User.query.get_or_404(user_id)
        data = request.get_json()
        user.name = data.get('name', user.name)
        user.email = data.get('email', user.email)
        db.session.commit()
        return user.to_dict()

api.add_resource(UserResource, '/api/users', '/api/users/<int:user_id>')
```

### 비동기 작업 처리
```python
from celery import Celery

celery = Celery('tasks', broker='redis://localhost:6379/0')

@celery.task
def send_email(to, subject, body):
    # 이메일 전송 로직
    pass

@app.route('/send-newsletter')
def send_newsletter():
    users = User.query.all()
    for user in users:
        send_email.delay(
            user.email,
            '뉴스레터',
            '새로운 소식이 있습니다!'
        )
    return '뉴스레터 전송이 시작되었습니다'
```

### 파일 업로드
```python
import os
from werkzeug.utils import secure_filename

UPLOAD_FOLDER = 'uploads'
ALLOWED_EXTENSIONS = {'txt', 'pdf', 'png', 'jpg', 'jpeg', 'gif'}

app.config['UPLOAD_FOLDER'] = UPLOAD_FOLDER

def allowed_file(filename):
    return '.' in filename and \
           filename.rsplit('.', 1)[1].lower() in ALLOWED_EXTENSIONS

@app.route('/upload', methods=['POST'])
def upload_file():
    if 'file' not in request.files:
        return jsonify({'error': '파일이 없습니다'}), 400
    
    file = request.files['file']
    if file.filename == '':
        return jsonify({'error': '선택된 파일이 없습니다'}), 400
    
    if file and allowed_file(file.filename):
        filename = secure_filename(file.filename)
        file.save(os.path.join(app.config['UPLOAD_FOLDER'], filename))
        return jsonify({'message': '파일이 업로드되었습니다'})
```

### 웹소켓 구현
```python
from flask_socketio import SocketIO, emit

socketio = SocketIO(app)

@socketio.on('connect')
def handle_connect():
    emit('response', {'data': '연결되었습니다'})

@socketio.on('message')
def handle_message(message):
    emit('response', {'data': f'받은 메시지: {message}'}, broadcast=True)

if __name__ == '__main__':
    socketio.run(app, debug=True)
```

## 7. 주요 팁
- 적절한 구조화
- 보안 설정 확인
- 에러 처리 구현
- 로깅 설정
- 캐싱 전략
- 데이터베이스 최적화
- 테스트 작성
- 문서화
