# Python 로깅 개념 정리

---

## **개요**

파이썬의 로깅(logging)은 애플리케이션 실행 중에 발생하는 이벤트를 추적하고 기록하는 중요한 메커니즘이다. 효과적인 로깅은 개발, 디버깅, 운영 단계에서 문제 해결과 시스템 모니터링을 위한 필수적인 도구이다.<br/>

로깅은 단순한 print 문보다 많은 장점을 제공한다:
- 로그 레벨을 통한 중요도 구분
- 파일, 콘솔, 네트워크 등 다양한 출력 대상 지원
- 포맷팅과 필터링 기능
- 멀티스레드/멀티프로세스 환경에서의 안전성
- 계층적 로거 구조를 통한 유연한 구성

파이썬의 표준 라이브러리에 포함된 `logging` 모듈은 이러한 기능을 모두 제공하면서도 사용하기 쉽게 설계되어 있다.

<br/>

---

## **1️⃣ 로깅 기초**

파이썬의 logging 모듈을 사용한 기본적인 로깅 방법이다.<br/>

```python
import logging

# 기본 로깅 설정
logging.basicConfig(
    level=logging.DEBUG,
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s',
    filename='app.log'
)

# 로거 생성
logger = logging.getLogger(__name__)

# 로그 레벨 사용
logger.debug('디버그 메시지')
logger.info('정보 메시지')
logger.warning('경고 메시지')
logger.error('에러 메시지')
logger.critical('치명적 에러 메시지')
```

✅ **특징:**<br/>
- 다양한 로그 레벨
- 파일 출력
- 포맷 지정

<br/>

### 로그 레벨 상세
1. **DEBUG (10)**: 상세한 디버깅 정보, 개발 중에 유용
2. **INFO (20)**: 일반적인 정보 메시지, 정상 동작 확인
3. **WARNING (30)**: 잠재적 문제 상황, 하지만 프로그램은 계속 실행
4. **ERROR (40)**: 특정 기능이 동작하지 않는 오류 상황
5. **CRITICAL (50)**: 프로그램 자체가 실행을 계속할 수 없는 심각한 오류

<br/>

### 기본 로깅 구성 요소
- **Logger**: 로깅 인터페이스를 제공하는 객체
- **Handler**: 로그 메시지를 적절한 대상으로 전달
- **Formatter**: 로그 메시지의 최종 형식 지정
- **Filter**: 어떤 로그 메시지를 출력할지 결정

<br/>

### 로거 이름 패턴
- `__name__` 변수 사용: 모듈 이름을 로거 이름으로 사용하여 계층적 구조 생성
- 루트 로거: 이름 없이 `logging.getLogger()`로 생성
- 애플리케이션 전용 로거: `logging.getLogger('app_name')`

```python
# 계층적 로거 예시
logger = logging.getLogger('app.module.submodule')
```

<br/>

---

## **2️⃣ 로그 핸들러**

로그 핸들러는 로그 메시지를 다양한 출력 대상으로 전달하는 역할을 한다.<br/>

```python
import logging
from logging.handlers import RotatingFileHandler, TimedRotatingFileHandler

# 파일 핸들러 설정
file_handler = RotatingFileHandler(
    'app.log',
    maxBytes=1024*1024,  # 1MB
    backupCount=5
)
file_handler.setLevel(logging.DEBUG)

# 콘솔 핸들러
console_handler = logging.StreamHandler()
console_handler.setLevel(logging.WARNING)

# 포매터 설정
formatter = logging.Formatter(
    '%(asctime)s - %(name)s - %(levelname)s - %(message)s'
)
file_handler.setFormatter(formatter)
console_handler.setFormatter(formatter)

# 로거에 핸들러 추가
logger = logging.getLogger(__name__)
logger.addHandler(file_handler)
logger.addHandler(console_handler)
```

✅ **특징:**<br/>
- 파일 로테이션
- 다중 핸들러
- 레벨별 처리

### 주요 핸들러 유형
1. **StreamHandler**: 스트림(보통 sys.stdout, sys.stderr)으로 로그 출력
2. **FileHandler**: 파일에 로그 기록
3. **RotatingFileHandler**: 파일 크기 기반 로테이션
4. **TimedRotatingFileHandler**: 시간 기반 로테이션 (일별, 시간별 등)
5. **SMTPHandler**: 이메일로 로그 전송
6. **SysLogHandler**: 시스템 로그로 전송
7. **HTTPHandler**: HTTP 서버로 로그 전송
8. **SocketHandler**: TCP/IP 소켓으로 로그 전송
9. **NullHandler**: 로그 무시 (라이브러리 개발용)

<br/>

### 로그 로테이션 전략
```python
# 크기 기반 로테이션 (더 상세한 예시)
size_handler = RotatingFileHandler(
    'app.log',
    maxBytes=10*1024*1024,  # 10MB
    backupCount=10
)

# 시간 기반 로테이션
time_handler = TimedRotatingFileHandler(
    'app.log',
    when='midnight',  # 매일 자정
    interval=1,       # 1일마다
    backupCount=30    # 30일치 보관
)

# 사용자 정의 로테이션 (S3 백업 예시)
import boto3
from logging.handlers import RotatingFileHandler

class S3RotatingFileHandler(RotatingFileHandler):
    def __init__(self, filename, mode='a', maxBytes=0, backupCount=0,
                 encoding=None, delay=False, bucket_name=None):
        self.bucket_name = bucket_name
        super().__init__(filename, mode, maxBytes, backupCount, encoding, delay)
    
    def doRollover(self):
        # 기본 로테이션 수행
        super().doRollover()
        
        # S3에 백업
        if self.bucket_name:
            s3 = boto3.client('s3')
            backup_file = f"{self.baseFilename}.1"
            s3.upload_file(
                backup_file, 
                self.bucket_name, 
                f"logs/{os.path.basename(backup_file)}"
            )
```

<br/>

### 핸들러 레벨 설정
각 핸들러는 독립적인 로그 레벨을 가질 수 있어, 다양한 중요도의 메시지를 적절한 출력 대상으로 보낼 수 있다.

```python
# 레벨별 다중 핸들러 설정 예시
logger = logging.getLogger('app')
logger.setLevel(logging.DEBUG)  # 로거 자체는 모든 메시지 처리

# 모든 로그는 파일에 기록
file_handler = logging.FileHandler('full.log')
file_handler.setLevel(logging.DEBUG)
logger.addHandler(file_handler)

# 경고 이상은 콘솔에 출력
console_handler = logging.StreamHandler()
console_handler.setLevel(logging.WARNING)
logger.addHandler(console_handler)

# 에러 이상은 이메일로 전송
email_handler = logging.handlers.SMTPHandler(
    mailhost=('smtp.example.com', 587),
    fromaddr='app@example.com',
    toaddrs=['admin@example.com'],
    subject='Application Error',
    credentials=('username', 'password'),
    secure=()
)
email_handler.setLevel(logging.ERROR)
logger.addHandler(email_handler)
```

<br/>

---

## **3️⃣ 로깅 설정 파일**

로깅 설정을 코드와 분리하여 외부 파일로 관리할 수 있다.<br/>

```python
# logging.conf
[loggers]
keys=root,myapp

[handlers]
keys=consoleHandler,fileHandler

[formatters]
keys=simpleFormatter

[logger_root]
level=DEBUG
handlers=consoleHandler

[logger_myapp]
level=DEBUG
handlers=fileHandler
qualname=myapp
propagate=0

[handler_consoleHandler]
class=StreamHandler
level=DEBUG
formatter=simpleFormatter
args=(sys.stdout,)

[handler_fileHandler]
class=FileHandler
level=DEBUG
formatter=simpleFormatter
args=('app.log', 'a')

[formatter_simpleFormatter]
format=%(asctime)s - %(name)s - %(levelname)s - %(message)s
datefmt=%Y-%m-%d %H:%M:%S
```

✅ **특징:**<br/>
- 설정 파일 분리
- 유연한 구성
- 재사용성

<br/>

### 설정 파일 로드 방법
```python
import logging
import logging.config

# .conf 파일 사용
logging.config.fileConfig('logging.conf')

# 설정 파일에 정의된 로거 사용
logger = logging.getLogger('myapp')
logger.info('설정 파일에서 로드된 로거로 메시지 기록')
```

<br/>

### JSON/YAML 기반 설정:
복잡한, 계층적 구성이 필요한 경우 dictConfig를 사용하는 것이 유용하다.

```python
# logging.json 예시
{
    "version": 1,
    "disable_existing_loggers": false,
    "formatters": {
        "standard": {
            "format": "%(asctime)s - %(name)s - %(levelname)s - %(message)s"
        },
        "detailed": {
            "format": "%(asctime)s - %(name)s - %(levelname)s - %(pathname)s:%(lineno)d - %(message)s"
        }
    },
    "handlers": {
        "console": {
            "class": "logging.StreamHandler",
            "level": "INFO",
            "formatter": "standard",
            "stream": "ext://sys.stdout"
        },
        "file": {
            "class": "logging.handlers.RotatingFileHandler",
            "level": "DEBUG",
            "formatter": "detailed",
            "filename": "app.log",
            "maxBytes": 10485760,
            "backupCount": 5,
            "encoding": "utf8"
        }
    },
    "loggers": {
        "": {
            "handlers": ["console"],
            "level": "INFO"
        },
        "myapp": {
            "handlers": ["file"],
            "level": "DEBUG",
            "propagate": false
        }
    }
}
```

```python
# JSON 설정 로드
import json
import logging.config

with open('logging.json', 'r') as f:
    config = json.load(f)
    
logging.config.dictConfig(config)
logger = logging.getLogger('myapp')
```

<br/>

### 환경별 설정
개발, 테스트, 프로덕션 환경에 따라 다른 로깅 설정을 적용할 수 있다.

```python
import os
import logging.config
import yaml

# 환경 변수에 따른 설정 파일 선택
env = os.environ.get('ENVIRONMENT', 'development')
config_path = f'config/logging_{env}.yaml'

# YAML 설정 로드
with open(config_path, 'r') as f:
    config = yaml.safe_load(f)
    
logging.config.dictConfig(config)
```

<br/>

### 동적 설정 변경
애플리케이션 실행 중에도 로깅 설정을 변경할 수 있다.

```python
# 실행 중 로그 레벨 변경
def set_log_level(logger_name, level):
    """로거의 레벨을 동적으로 변경"""
    logger = logging.getLogger(logger_name)
    logger.setLevel(getattr(logging, level))
    
    # 핸들러 레벨도 변경
    for handler in logger.handlers:
        handler.setLevel(getattr(logging, level))
    
    return f"로거 '{logger_name}'의 레벨이 {level}로 변경되었습니다."

# 사용 예: 디버그 모드 전환
set_log_level('myapp', 'DEBUG')  # 더 상세한 로깅으로 전환
```

<br/>

---

## **4️⃣ 커스텀 로거와 필터**

로깅 시스템을 확장하여 특별한 요구사항을 처리할 수 있다.<br/>

```python
import logging
import re
from datetime import datetime

class SecurityFilter(logging.Filter):
    def __init__(self, param=None):
        self.param = param
        
    def filter(self, record):
        if hasattr(record, 'msg'):
            record.msg = self.mask_sensitive_data(record.msg)
        return True
    
    def mask_sensitive_data(self, msg):
        if isinstance(msg, str):
            msg = re.sub(r'\d{4}-\d{4}-\d{4}-\d{4}', 'XXXX-XXXX-XXXX-XXXX', msg)
            msg = re.sub(r'password=.*?[,\s]', 'password=****', msg)
        return msg

class CustomLogger(logging.Logger):
    def __init__(self, name):
        super().__init__(name)
        self.addFilter(SecurityFilter())
```

✅ **특징:**<br/>
- 민감 정보 마스킹
- 로그 필터링
- 커스텀 로직

<br/>

### 로깅 시스템 확장 방법

<br/>

**1. 커스텀 필터 활용:**<br/>
```python
import logging
import re

class SensitiveDataFilter(logging.Filter):
    """민감한 개인정보를 마스킹하는 필터"""
    
    def __init__(self):
        super().__init__()
        # 정규식 패턴 컴파일
        self.patterns = {
            'credit_card': re.compile(r'\b(?:\d{4}[- ]?){3}\d{4}\b'),
            'email': re.compile(r'\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b'),
            'phone': re.compile(r'\b01[016789][- ]?\d{3,4}[- ]?\d{4}\b'),
            'ssn': re.compile(r'\b\d{6}[- ]?\d{7}\b')
        }
        self.replacements = {
            'credit_card': 'XXXX-XXXX-XXXX-XXXX',
            'email': '[이메일 삭제됨]',
            'phone': '[전화번호 삭제됨]',
            'ssn': '[주민번호 삭제됨]'
        }
    
    def filter(self, record):
        if isinstance(record.msg, str):
            for key, pattern in self.patterns.items():
                record.msg = pattern.sub(self.replacements[key], record.msg)
        return True

# 필터 적용
logger = logging.getLogger('secure')
logger.addFilter(SensitiveDataFilter())

# 사용 예시
logger.info("사용자 이메일: user@example.com, 카드번호: 1234-5678-9012-3456")
# 출력: "사용자 이메일: [이메일 삭제됨], 카드번호: XXXX-XXXX-XXXX-XXXX"
```

<br/>

**2. 커스텀 로거 구현:**<br/>
```python
import logging
import time

class PerformanceLogger(logging.Logger):
    """실행 시간을 자동으로 측정하는 로거"""
    
    def __init__(self, name, level=logging.NOTSET):
        super().__init__(name, level)
        self.start_times = {}
    
    def start_timer(self, task_name):
        """작업 타이머 시작"""
        self.start_times[task_name] = time.time()
        self.info(f"작업 시작: {task_name}")
    
    def end_timer(self, task_name):
        """작업 타이머 종료 및 경과 시간 로깅"""
        if task_name in self.start_times:
            elapsed = time.time() - self.start_times[task_name]
            self.info(f"작업 완료: {task_name} (소요 시간: {elapsed:.3f}초)")
            del self.start_times[task_name]
        else:
            self.warning(f"알 수 없는 작업: {task_name}")

# 커스텀 로거 클래스 등록
logging.setLoggerClass(PerformanceLogger)

# 사용 예시
logger = logging.getLogger('performance')
logger.start_timer('데이터 처리')
# ... 시간이 걸리는 작업 수행 ...
logger.end_timer('데이터 처리')
```

<br/>

**3. 커스텀 핸들러 구현:**<br/>
```python
import logging
import requests

class SlackHandler(logging.Handler):
    """Slack으로 로그 메시지를 전송하는 핸들러"""
    
    def __init__(self, webhook_url, channel="#alerts", username="Logger"):
        super().__init__()
        self.webhook_url = webhook_url
        self.channel = channel
        self.username = username
    
    def emit(self, record):
        try:
            # 로그 메시지 포맷팅
            log_message = self.format(record)
            
            # Slack 메시지 페이로드
            payload = {
                "channel": self.channel,
                "username": self.username,
                "text": log_message,
                "icon_emoji": ":warning:" if record.levelno >= logging.WARNING else ":information_source:"
            }
            
            # Slack webhook 호출
            requests.post(self.webhook_url, json=payload)
        except Exception:
            self.handleError(record)

# 사용 예시
slack_handler = SlackHandler('https://hooks.slack.com/services/YOUR/SLACK/WEBHOOK')
slack_handler.setLevel(logging.ERROR)  # 오류만 Slack으로 전송
formatter = logging.Formatter('%(levelname)s - %(message)s')
slack_handler.setFormatter(formatter)

logger = logging.getLogger('app')
logger.addHandler(slack_handler)
```

<br/>

✅ **로깅 시스템 확장 사례:**
- **비즈니스 이벤트 로깅**: 중요 비즈니스 이벤트를 별도로 기록
- **감사(Audit) 로깅**: 규제 준수를 위한 감사 추적 기록
- **구조화된 로깅**: JSON 형식으로 로그 출력하여 검색 및 분석 용이
- **로그 통합**: 여러 서비스의 로그를 중앙 집중식으로 수집
- **조건부 로깅**: 특정 조건에서만 상세 로깅 활성화

<br/>

---

## **5️⃣ 로깅 컨텍스트**

로깅에 컨텍스트 정보를 추가하여 로그의 가치를 높이는 기법이다.<br/>

```python
from contextvars import ContextVar
from threading import Lock

request_id = ContextVar('request_id', default=None)

class ContextualLogger:
    def __init__(self, logger):
        self.logger = logger
        self._lock = Lock()
    
    def _format_message(self, message):
        rid = request_id.get()
        return f"[RequestID: {rid}] {message}" if rid else message
    
    def info(self, message, *args, **kwargs):
        with self._lock:
            self.logger.info(self._format_message(message), *args, **kwargs)
```

✅ **특징:**<br/>
- 컨텍스트 추적
- 스레드 안전성
- 요청 식별

<br/>

### 로깅 컨텍스트 구현 방법

<br/>

**1. 컨텍스트 변수 활용:**<br/>
```python
import logging
from contextvars import ContextVar
import uuid

# 컨텍스트 변수 정의
request_id = ContextVar('request_id', default=None)
user_id = ContextVar('user_id', default=None)

class ContextFilter(logging.Filter):
    """로그 레코드에 컨텍스트 정보 추가"""
    
    def filter(self, record):
        # 컨텍스트 변수에서 값 가져오기
        record.request_id = request_id.get()
        record.user_id = user_id.get()
        return True

# 웹 요청 처리 예시
def process_request(request_data, user=None):
    # 컨텍스트 설정
    req_id = str(uuid.uuid4())
    request_id.set(req_id)
    
    if user:
        user_id.set(user['id'])
    
    logger = logging.getLogger('app')
    logger.info(f"요청 처리 시작: {request_data}")
    
    # 처리 로직...
    
    logger.info("요청 처리 완료")
    return {"status": "success", "request_id": req_id}
```

<br/>

**2. 스레드 로컬 스토리지 사용:**<br/>
```python
import logging
import threading
import uuid

# 스레드 로컬 스토리지
context = threading.local()

class ThreadContextFilter(logging.Filter):
    """스레드 로컬 컨텍스트를 로그에 추가"""
    
    def filter(self, record):
        if hasattr(context, 'request_id'):
            record.request_id = context.request_id
        else:
            record.request_id = 'no-request-id'
            
        if hasattr(context, 'user_id'):
            record.user_id = context.user_id
        else:
            record.user_id = 'anonymous'
            
        return True

# 스레드 컨텍스트 초기화
def init_request_context():
    context.request_id = str(uuid.uuid4())
    context.start_time = time.time()

# 컨텍스트 클리어
def clear_request_context():
    if hasattr(context, 'request_id'):
        delattr(context, 'request_id')
    if hasattr(context, 'start_time'):
        delattr(context, 'start_time')
```

<br/>

**3. 컨텍스트 매니저 패턴:**<br/>
```python
import logging
from contextlib import contextmanager
import time

logger = logging.getLogger('app')

@contextmanager
def log_context(**kwargs):
    """로깅 컨텍스트를 설정하는 컨텍스트 매니저"""
    # 이전 MDC 저장
    old_mdc = logging.MDC.get_map() if hasattr(logging, 'MDC') else {}
    
    # 새 컨텍스트 설정
    for k, v in kwargs.items():
        logging.MDC.put(k, v) if hasattr(logging, 'MDC') else None
    
    try:
        yield
    finally:
        # 이전 MDC 복원
        logging.MDC.clear() if hasattr(logging, 'MDC') else None
        for k, v in old_mdc.items():
            logging.MDC.put(k, v) if hasattr(logging, 'MDC') else None

# 사용 예시
with log_context(operation='data_export', user_id='12345'):
    logger.info("데이터 내보내기 시작")
    # ... 작업 수행 ...
    logger.info("데이터 내보내기 완료")
```

<br/>

---

## **6️⃣ 구조화된 로깅**

로그를 구조화된 형식(주로 JSON)으로 출력하여 검색 및 분석을 용이하게 하는 방법이다.<br/>

```python
import logging
import json
from datetime import datetime

class JsonFormatter(logging.Formatter):
    """로그 메시지를 JSON 형식으로 포맷팅"""
    
    def format(self, record):
        log_object = {
            "timestamp": datetime.fromtimestamp(record.created).isoformat(),
            "level": record.levelname,
            "message": record.getMessage(),
            "logger": record.name,
            "path": record.pathname,
            "line": record.lineno,
            "function": record.funcName
        }
        
        # 예외 정보 추가
        if record.exc_info:
            log_object["exception"] = self.formatException(record.exc_info)
            
        # 추가 속성 포함
        for key, value in record.__dict__.items():
            if key not in log_object and not key.startswith('_') and isinstance(value, (str, int, float, bool, type(None))):
                log_object[key] = value
                
        return json.dumps(log_object)

# 사용 예시
handler = logging.StreamHandler()
handler.setFormatter(JsonFormatter())

logger = logging.getLogger('app')
logger.addHandler(handler)
logger.setLevel(logging.INFO)

# 구조화된 로그 출력
logger.info("사용자 로그인", extra={
    "user_id": "user123",
    "ip_address": "192.168.1.1",
    "browser": "Chrome 90.0",
    "status": "success"
})
```


<br/>

### 구조화된 로깅의 이점
- 기계가 읽기 쉬운 형식
- 필드 기반 검색 및 필터링
- 로그 집계 및 분석 용이
- 로그 시각화 도구와의 통합

<br/>

### 구조화된 로깅 구현 방법

<br/>

**1. Python 기본 로깅과 JSON 포맷터:**<br/>
앞서 보여준 JsonFormatter 클래스 사용

<br/>

**2. 서드파티 라이브러리 활용:**<br/>
```python
# python-json-logger 사용 예시
import logging
from pythonjsonlogger import jsonlogger

logger = logging.getLogger()

handler = logging.StreamHandler()
formatter = jsonlogger.JsonFormatter('%(timestamp)s %(level)s %(name)s %(message)s')
handler.setFormatter(formatter)
logger.addHandler(handler)

# structlog 사용 예시
import structlog

structlog.configure(
    processors=[
        structlog.processors.TimeStamper(fmt="iso"),
        structlog.processors.JSONRenderer()
    ],
    context_class=dict,
    logger_factory=structlog.stdlib.LoggerFactory(),
)

logger = structlog.get_logger()
logger.info("이벤트 발생", user_id=123, action="login")
```

<br/>

**3. 로그 이벤트에 메타데이터 추가:**<br/>
```python
import logging
import json
import socket
import os
import platform

class EnhancedJsonFormatter(logging.Formatter):
    """시스템 정보가 포함된 향상된 JSON 포맷터"""
    
    def __init__(self):
        super().__init__()
        # 정적 메타데이터 미리 계산
        self.static_metadata = {
            "hostname": socket.gethostname(),
            "pid": os.getpid(),
            "python_version": platform.python_version(),
            "platform": platform.platform(),
            "application": os.environ.get("APP_NAME", "unknown")
        }
    
    def format(self, record):
        log_data = {
            "timestamp": self.formatTime(record, self.datefmt),
            "level": record.levelname,
            "logger": record.name,
            "message": record.getMessage(),
            "location": f"{record.pathname}:{record.lineno}",
            **self.static_metadata
        }
        
        # 동적 메타데이터 추가
        for key, value in record.__dict__.items():
            if key not in log_data and not key.startswith('_'):
                if isinstance(value, (str, int, float, bool, type(None))):
                    log_data[key] = value
        
        # 스택 트레이스 처리
        if record.exc_info:
            log_data["exception"] = self.formatException(record.exc_info)
            
        return json.dumps(log_data)
```

<br/>

---

## **7️⃣ 고급 로깅 패턴**

다양한 애플리케이션 상황에 맞는 고급 로깅 패턴과 기법이다.<br/>

<br/>

### 로그 집계 및 중앙화
```python
# Sentry 연동 예시
import logging
import sentry_sdk
from sentry_sdk.integrations.logging import LoggingIntegration

# Sentry 설정
sentry_logging = LoggingIntegration(
    level=logging.INFO,        # 캡처할 최소 로그 레벨
    event_level=logging.ERROR  # 이벤트로 전송할 최소 레벨
)

sentry_sdk.init(
    dsn="https://examplePublicKey@o0.ingest.sentry.io/0",
    integrations=[sentry_logging]
)

# ELK 스택용 로깅 설정
import logging
from logstash_async.handler import AsynchronousLogstashHandler

# Logstash 핸들러 설정
logstash_handler = AsynchronousLogstashHandler(
    host='logstash.example.com',
    port=5959,
    database_path='logstash.db'
)

# 로거 설정
logger = logging.getLogger('app')
logger.addHandler(logstash_handler)
logger.setLevel(logging.INFO)
```

<br/>

### 분산 시스템 로깅
```python
# OpenTelemetry와 트레이싱 통합 예시
import logging
from opentelemetry import trace
from opentelemetry.trace.status import Status, StatusCode

# 현재 스팬에서 트레이스 ID 가져오기
class TraceContextFilter(logging.Filter):
    def filter(self, record):
        current_span = trace.get_current_span()
        if current_span:
            ctx = current_span.get_span_context()
            record.trace_id = format(ctx.trace_id, '032x')
            record.span_id = format(ctx.span_id, '016x')
        else:
            record.trace_id = '0' * 32
            record.span_id = '0' * 16
        return True

# 로거 설정
logger = logging.getLogger('app')
logger.addFilter(TraceContextFilter())
```

<br/>

### 조건부 로깅과 샘플링
```python
import logging
import random

class SamplingFilter(logging.Filter):
    """특정 비율로 로그를 샘플링하는 필터"""
    
    def __init__(self, rate=0.1):
        self.rate = rate  # 로그 샘플링 비율 (0.0 ~ 1.0)
    
    def filter(self, record):
        # DEBUG 로그는 샘플링
        if record.levelno == logging.DEBUG:
            return random.random() < self.rate
        # 그 외 레벨은 모두 로깅
        return True

# 사용 예시
debug_handler = logging.FileHandler('debug.log')
debug_handler.setLevel(logging.DEBUG)
debug_handler.addFilter(SamplingFilter(rate=0.01))  # 디버그 로그의 1%만 기록

logger = logging.getLogger('app')
logger.addHandler(debug_handler)
```

<br/>

### 비동기 로깅
```python
import logging
import logging.handlers
import queue
import threading

# 로그 메시지를 담을 큐
log_queue = queue.Queue(-1)  # 무제한 큐 크기

# 큐 핸들러
queue_handler = logging.handlers.QueueHandler(log_queue)

# 실제 핸들러
file_handler = logging.FileHandler('app.log')
console_handler = logging.StreamHandler()

# 리스너 설정
listener = logging.handlers.QueueListener(
    log_queue, file_handler, console_handler, respect_handler_level=True
)

# 로거 설정
logger = logging.getLogger()
logger.addHandler(queue_handler)
logger.setLevel(logging.INFO)

# 리스너 시작
listener.start()

# 애플리케이션 종료 시 리스너 정지
# atexit.register(listener.stop)
```

<br/>

---

## **8️⃣ 로깅 보안 및 규정 준수**

로깅 시스템에서 민감한 정보를 보호하고 규정을 준수하는 방법이다.<br/>

<br/>

### 민감 정보 보호
```python
import logging
import re

class GDPRCompliantFilter(logging.Filter):
    """GDPR을 준수하는 로깅 필터"""
    
    def __init__(self):
        super().__init__()
        # 마스킹할 패턴 정의
        self.patterns = {
            'email': (r'\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b', '[이메일]'),
            'phone': (r'\b\+?[0-9]{1,3}[-\s]?[0-9]{3,4}[-\s]?[0-9]{3,4}[-\s]?[0-9]{3,4}\b', '[전화번호]'),
            'credit_card': (r'\b(?:\d{4}[- ]?){3}\d{4}\b', '[카드번호]'),
            'ip': (r'\b\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}\b', '[IP주소]'),
            'password': (r'password["\']?\s*[:=]\s*["\']?[^"\',\s]+', 'password=*****'),
            'ssn': (r'\d{3}-\d{2}-\d{4}', '[주민번호]'),
        }
        
    def filter(self, record):
        if isinstance(record.msg, str):
            for _, (pattern, replacement) in self.patterns.items():
                record.msg = re.sub(pattern, replacement, record.msg)
        return True

# 암호화된 로그 핸들러
import logging
from cryptography.fernet import Fernet

class EncryptedFileHandler(logging.FileHandler):
    """로그를 암호화하여 저장하는 핸들러"""
    
    def __init__(self, filename, mode='a', encoding=None, delay=False, key=None):
        super().__init__(filename, mode, encoding, delay)
        if key:
            self.fernet = Fernet(key)
        else:
            # 키 생성 및 저장 (실제로는 안전하게 관리해야 함)
            key = Fernet.generate_key()
            with open('log_key.key', 'wb') as key_file:
                key_file.write(key)
            self.fernet = Fernet(key)
    
    def emit(self, record):
        try:
            msg = self.format(record)
            # 로그 메시지 암호화
            encrypted_msg = self.fernet.encrypt(msg.encode())
            # 바이너리 모드로 변경
            if self.stream is None:
                self.stream = self._open()
            self.stream.write(encrypted_msg + b'\n')
            self.flush()
        except Exception:
            self.handleError(record)
```

<br/>

### 감사(Audit) 로깅
```python
import logging
import functools
import inspect
import json
from datetime import datetime

# 감사 로거 설정
audit_logger = logging.getLogger('audit')
audit_handler = logging.FileHandler('audit.log')
audit_formatter = logging.Formatter('%(asctime)s - %(levelname)s - %(message)s')
audit_handler.setFormatter(audit_formatter)
audit_logger.addHandler(audit_handler)
audit_logger.setLevel(logging.INFO)

def audit_log(action=None):
    """함수 호출을 감사 로그에 기록하는 데코레이터"""
    def decorator(func):
        @functools.wraps(func)
        def wrapper(*args, **kwargs):
            # 호출 정보 수집
            func_args = inspect.getcallargs(func, *args, **kwargs)
            # 민감한 인자 마스킹
            for arg_name in func_args:
                if arg_name.lower() in ('password', 'secret', 'token'):
                    func_args[arg_name] = '*****'
            
            # 감사 이벤트 기록
            event = {
                'timestamp': datetime.now().isoformat(),
                'action': action or func.__name__,
                'function': f"{func.__module__}.{func.__name__}",
                'args': json.dumps(func_args, default=str)
            }
            
            audit_logger.info(f"AUDIT: {json.dumps(event)}")
            
            # 함수 실행 및 결과 반환
            return func(*args, **kwargs)
        return wrapper
    return decorator

# 사용 예시
@audit_log(action='user_update')
def update_user(user_id, name=None, email=None, password=None):
    # 사용자 정보 업데이트 로직
    pass
```

<br/>

---

## **9️⃣ 로깅 성능 최적화**

로깅 시스템을 효율적으로 설계하고 성능 영향을 최소화하는 방법이다.<br/>

<br/>

### 로깅 성능 개선 기법:**<br/>

<br/>

**1. 지연 평가(Lazy Evaluation):**<br/>
```python
import logging

logger = logging.getLogger('app')

# 비효율적인 로깅 - 항상 문자열 연산 수행
def inefficient(data):
    logger.debug("복잡한 데이터 처리 결과: " + str(process_data(data)))

# 효율적인 로깅 - 필요할 때만 문자열 연산 수행
def efficient(data):
    if logger.isEnabledFor(logging.DEBUG):
        logger.debug("복잡한 데이터 처리 결과: %s", process_data(data))
        
# 더 효율적인 로깅 - f-string 사용 방지
def more_efficient(data):
    # logger.debug(f"복잡한 데이터 처리 결과: {process_data(data)}")  # 비효율적
    logger.debug("복잡한 데이터 처리 결과: %s", process_data(data))   # 효율적
```

<br/>

**2. 비동기 로깅:**<br/>
```python
# 앞서 설명한 QueueHandler와 QueueListener 활용
```

<br/>

**3. 배치 처리:**<br/>
```python
import logging
import threading
import time
import queue

class BatchingHandler(logging.Handler):
    """로그 메시지를 배치로 처리하는 핸들러"""
    
    def __init__(self, capacity=100, flush_interval=5.0, target_handler=None):
        super().__init__()
        self.capacity = capacity  # 최대 배치 크기
        self.flush_interval = flush_interval  # 강제 플러시 간격(초)
        self.target_handler = target_handler  # 실제 처리할 핸들러
        self.buffer = []  # 로그 메시지 버퍼
        self.lock = threading.Lock()
        self.timer = None
        self._start_timer()
    
    def emit(self, record):
        with self.lock:
            self.buffer.append(record)
            
            # 버퍼가 용량을 초과하면 플러시
            if len(self.buffer) >= self.capacity:
                self.flush()
    
    def flush(self):
        with self.lock:
            if not self.buffer:
                return
                
            # 타겟 핸들러로 모든 로그 레코드 전달
            if self.target_handler:
                for record in self.buffer:
                    self.target_handler.handle(record)
            
            self.buffer.clear()
        
        # 타이머 재시작
        self._start_timer()
    
    def _start_timer(self):
        if self.timer:
            self.timer.cancel()
        
        self.timer = threading.Timer(self.flush_interval, self.flush)
        self.timer.daemon = True
        self.timer.start()
    
    def close(self):
        self.flush()
        if self.timer:
            self.timer.cancel()
        super().close()
```

<br/>

**4. 로그 샘플링:**<br/>
```python
# 앞서 설명한 SamplingFilter 활용
```

<br/>

---

## **1️⃣0️⃣ 로깅 모범 사례**

효과적인 로깅을 위한 주요 팁과 모범 사례이다.<br/>

✅ **모범 사례:**<br/>
- **적절한 로그 레벨 사용**: 상황에 맞는 로그 레벨 선택으로 필터링 용이하게
- **구조화된 로깅**: 기계가 파싱하기 쉬운 형식으로 로그 출력
- **예외 처리 포함**: 예외 발생 시 스택 트레이스와 컨텍스트 정보 함께 기록
- **성능 고려**: 로깅이 애플리케이션 성능에 미치는 영향 최소화
- **로그 로테이션 설정**: 디스크 공간 관리와 로그 파일 정리
- **민감 정보 보호**: 개인정보 및 보안 정보 마스킹
- **컨텍스트 정보 포함**: 로그 분석 용이하게 다양한 컨텍스트 정보 추가
- **모니터링 연동**: 로그 시스템과 모니터링 도구 통합
- **일관된 형식**: 로그 형식을 일관되게 유지하여 파싱 및 분석 용이하게
- **로그 집계**: 여러 서비스의 로그를 중앙에서 관리
- **로그 레벨 컨트롤**: 실행 중 로그 레벨을 변경할 수 있는 메커니즘 제공
- **텍스트 기반 로그**: 사람이 읽기 쉬운 텍스트 로그와 기계가 읽기 쉬운 구조화된 로그 모두 고려

✅ **로깅 체크리스트:**<br/>
1. **로깅 설계**: 애플리케이션 요구사항에 맞는 로깅 전략 수립
2. **로거 계층 구조**: 모듈별 적절한 로거 계층 설계
3. **핸들러 구성**: 상황에 맞는 다양한 출력 대상 설정
4. **포맷 정의**: 필요한 정보를 모두 포함하는 로그 포맷 지정
5. **로그 레벨 정책**: 각 환경(개발, 테스트, 운영)별 로그 레벨 정책 수립
6. **보안 고려**: 민감 정보 처리 방안 마련
7. **성능 테스트**: 로깅이 애플리케이션 성능에 미치는 영향 측정
8. **로그 관리**: 로그 로테이션, 보관, 아카이빙 정책 수립
9. **모니터링 통합**: 알림 시스템과 로그 시스템 연동
10. **로그 분석**: 로그 분석 도구 및 방법론 준비

<br/>

---

## **요약**

파이썬의 로깅 시스템은 강력하고 유연한 기능을 제공하여 다양한 애플리케이션 요구사항을 충족할 수 있다. 기본적인 로그 출력부터 고급 분산 시스템 로깅까지, 적절한 로깅 전략은 애플리케이션 개발, 디버깅, 운영의 모든 단계에서 중요한 역할을 한다.<br/>

효과적인 로깅은 단순히 메시지를 출력하는 것 이상의 의미를 갖는다. 구조화된 정보, 컨텍스트 데이터, 성능 최적화, 보안 고려사항이 모두 통합된 전략이 필요하다. 이러한 종합적인 접근 방식을 통해 로그는 단순한 기록을 넘어 강력한 문제 해결 도구이자 시스템 이해의 핵심 자원이 될 수 있다.<br/>

---