# 파이썬 보안 프로그래밍

## 1. 입력 검증과 이스케이핑

```python
import re
from html import escape
from urllib.parse import quote

def validate_input(user_input: str) -> bool:
    # 기본적인 입력 검증
    if not user_input:
        return False
    
    # SQL 인젝션 패턴 검사
    sql_patterns = r'(\b(SELECT|INSERT|UPDATE|DELETE|DROP|UNION|ALTER)\b)'
    if re.search(sql_patterns, user_input, re.IGNORECASE):
        return False
    
    # XSS 패턴 검사
    xss_patterns = r'<script|javascript:|on\w+='
    if re.search(xss_patterns, user_input, re.IGNORECASE):
        return False
    
    return True

def sanitize_html(html_content: str) -> str:
    return escape(html_content)

def sanitize_url(url: str) -> str:
    return quote(url)
```

## 2. 암호화와 해싱

```python
from cryptography.fernet import Fernet
import hashlib
import secrets
import base64
from typing import Tuple

class Encryption:
    def __init__(self):
        self.key = Fernet.generate_key()
        self.cipher_suite = Fernet(self.key)
    
    def encrypt(self, data: str) -> bytes:
        return self.cipher_suite.encrypt(data.encode())
    
    def decrypt(self, encrypted_data: bytes) -> str:
        return self.cipher_suite.decrypt(encrypted_data).decode()

def hash_password(password: str, salt: bytes = None) -> Tuple[bytes, bytes]:
    if salt is None:
        salt = secrets.token_bytes(32)
    
    # Argon2 또는 bcrypt 사용 권장
    key = hashlib.pbkdf2_hmac(
        'sha256',
        password.encode(),
        salt,
        100000  # 반복 횟수
    )
    
    return key, salt

def verify_password(password: str, stored_key: bytes, salt: bytes) -> bool:
    new_key, _ = hash_password(password, salt)
    return secrets.compare_digest(new_key, stored_key)
```

## 3. 세션과 토큰 관리

```python
from datetime import datetime, timedelta
import jwt
from typing import Dict, Optional

class SessionManager:
    def __init__(self, secret_key: str):
        self.secret_key = secret_key
        self.sessions: Dict[str, dict] = {}
    
    def create_session(self, user_id: str) -> str:
        session_id = secrets.token_urlsafe(32)
        self.sessions[session_id] = {
            'user_id': user_id,
            'created_at': datetime.now(),
            'expires_at': datetime.now() + timedelta(hours=24)
        }
        return session_id
    
    def validate_session(self, session_id: str) -> bool:
        session = self.sessions.get(session_id)
        if not session:
            return False
        
        if datetime.now() > session['expires_at']:
            del self.sessions[session_id]
            return False
        
        return True

class JWTManager:
    def __init__(self, secret_key: str):
        self.secret_key = secret_key
    
    def create_token(self, user_data: dict) -> str:
        payload = {
            **user_data,
            'exp': datetime.utcnow() + timedelta(hours=24)
        }
        return jwt.encode(payload, self.secret_key, algorithm='HS256')
    
    def verify_token(self, token: str) -> Optional[dict]:
        try:
            return jwt.decode(token, self.secret_key, algorithms=['HS256'])
        except jwt.InvalidTokenError:
            return None
```

## 4. HTTPS와 SSL/TLS

```python
import ssl
import socket
from http.server import HTTPServer, SimpleHTTPRequestHandler

def create_https_server(
    certfile: str,
    keyfile: str,
    port: int = 443
) -> HTTPServer:
    context = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
    context.load_cert_chain(certfile, keyfile)
    
    server = HTTPServer(('0.0.0.0', port), SimpleHTTPRequestHandler)
    server.socket = context.wrap_socket(server.socket, server_side=True)
    return server

# 클라이언트 인증서 검증
def verify_client_cert(cert_path: str) -> bool:
    context = ssl.create_default_context()
    context.load_verify_locations(cert_path)
    
    try:
        with socket.create_connection(('example.com', 443)) as sock:
            with context.wrap_socket(sock, server_hostname='example.com') as ssock:
                cert = ssock.getpeercert()
                # 인증서 검증 로직
                return True
    except ssl.SSLError:
        return False
```

## 5. 보안 헤더와 CORS

```python
from flask import Flask, Response
from functools import wraps

app = Flask(__name__)

def security_headers(response: Response) -> Response:
    """보안 헤더 추가"""
    headers = {
        'Strict-Transport-Security': 'max-age=31536000; includeSubDomains',
        'X-Content-Type-Options': 'nosniff',
        'X-Frame-Options': 'SAMEORIGIN',
        'X-XSS-Protection': '1; mode=block',
        'Content-Security-Policy': "default-src 'self'",
        'Referrer-Policy': 'strict-origin-when-cross-origin'
    }
    
    for header, value in headers.items():
        response.headers[header] = value
    
    return response

def cors_headers(response: Response) -> Response:
    """CORS 헤더 추가"""
    response.headers['Access-Control-Allow-Origin'] = 'https://trusted-domain.com'
    response.headers['Access-Control-Allow-Methods'] = 'GET, POST, PUT, DELETE'
    response.headers['Access-Control-Allow-Headers'] = 'Content-Type'
    return response

@app.after_request
def after_request(response: Response) -> Response:
    security_headers(response)
    cors_headers(response)
    return response
```

## 6. 실용적인 예제

### 보안 미들웨어
```python
from typing import Callable
from flask import Request, Response

class SecurityMiddleware:
    def __init__(self, app):
        self.app = app
    
    def __call__(self, environ, start_response):
        request = Request(environ)
        
        # 요청 검증
        if not self.validate_request(request):
            response = Response('Invalid Request', status=400)
            return response(environ, start_response)
        
        # 응답 처리
        response = Response.from_app(self.app, environ)
        self.secure_response(response)
        
        return response(environ, start_response)
    
    def validate_request(self, request: Request) -> bool:
        # 요청 검증 로직
        return True
    
    def secure_response(self, response: Response):
        # 응답 보안 처리
        security_headers(response)
```

### 보안 로깅
```python
import logging
from typing import Any, Dict
import json

class SecurityLogger:
    def __init__(self):
        self.logger = logging.getLogger('security')
        self.setup_logger()
    
    def setup_logger(self):
        handler = logging.FileHandler('security.log')
        formatter = logging.Formatter(
            '%(asctime)s - %(levelname)s - %(message)s'
        )
        handler.setFormatter(formatter)
        self.logger.addHandler(handler)
        self.logger.setLevel(logging.INFO)
    
    def log_security_event(
        self,
        event_type: str,
        details: Dict[str, Any]
    ):
        self.logger.info(
            f"Security Event: {event_type} - "
            f"{json.dumps(details, default=str)}"
        )
```

## 7. 주요 팁
- 정기적인 보안 감사
- 의존성 취약점 검사
- 접근 제어 구현
- 로깅과 모니터링
- 에러 처리와 정보 노출
- 안전한 파일 처리
- 데이터베이스 보안
- API 보안
- 백업과 복구
- 보안 업데이트
