# Python 보안 프로그래밍 개념 정리

---

## **1️⃣ 입력 검증과 이스케이핑**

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

✅ **특징:**
- 입력 검증
- SQL 인젝션 방지
- XSS 방지

<br/>

---

## **2️⃣ 암호화와 해싱**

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
    
    key = hashlib.pbkdf2_hmac(
        'sha256',
        password.encode(),
        salt,
        100000  # 반복 횟수
    )
    
    return key, salt
```

✅ **특징:**
- 대칭 암호화
- 비밀번호 해싱
- 솔트 사용

<br/>

---

## **3️⃣ 세션과 토큰 관리**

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

class JWTManager:
    def __init__(self, secret_key: str):
        self.secret_key = secret_key
    
    def create_token(self, user_data: dict) -> str:
        payload = {
            **user_data,
            'exp': datetime.utcnow() + timedelta(hours=24)
        }
        return jwt.encode(payload, self.secret_key, algorithm='HS256')
```

✅ **특징:**
- 세션 관리
- JWT 토큰
- 만료 시간 설정

<br/>

---

## **4️⃣ HTTPS와 SSL/TLS**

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
```

✅ **특징:**
- SSL/TLS 설정
- HTTPS 서버
- 인증서 관리

<br/>

---

## **주요 팁**
✅ **모범 사례:**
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

<br/>

---