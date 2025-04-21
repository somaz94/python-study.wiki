# Python 로깅 개념 정리

---

## **1️⃣ 로깅 기초**

파이썬의 logging 모듈을 사용한 기본적인 로깅입니다.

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

✅ **특징:**
- 다양한 로그 레벨
- 파일 출력
- 포맷 지정

---

## **2️⃣ 로그 핸들러**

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

✅ **특징:**
- 파일 로테이션
- 다중 핸들러
- 레벨별 처리

---

## **3️⃣ 로깅 설정 파일**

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

✅ **특징:**
- 설정 파일 분리
- 유연한 구성
- 재사용성

---

## **4️⃣ 커스텀 로거와 필터**

```python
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

✅ **특징:**
- 민감 정보 마스킹
- 로그 필터링
- 커스텀 로직

---

## **5️⃣ 로깅 컨텍스트**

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

✅ **특징:**
- 컨텍스트 추적
- 스레드 안전성
- 요청 식별

---

## **주요 팁**
✅ **모범 사례:**
- 적절한 로그 레벨 사용
- 구조화된 로깅
- 예외 처리 포함
- 성능 고려
- 로그 로테이션 설정
- 민감 정보 보호
- 컨텍스트 정보 포함
- 모니터링 연동

<br/>

---