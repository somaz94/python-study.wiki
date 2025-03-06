# 파이썬 로깅

## 1. 로깅 기초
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

## 2. 로그 핸들러 설정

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

# 시간 기반 로테이팅 핸들러
time_handler = TimedRotatingFileHandler(
    'time_app.log',
    when='midnight',
    interval=1,
    backupCount=7
)
time_handler.setLevel(logging.INFO)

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
logger.addHandler(time_handler)
```

## 3. 로깅 설정 파일

```python
# logging.conf
"""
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
"""

# 설정 파일 사용
import logging
import logging.config

logging.config.fileConfig('logging.conf')
logger = logging.getLogger('myapp')
```

## 4. 커스텀 로거와 필터

```python
class SecurityFilter(logging.Filter):
    def __init__(self, param=None):
        self.param = param
        
    def filter(self, record):
        # 민감한 정보 필터링
        if hasattr(record, 'msg'):
            record.msg = self.mask_sensitive_data(record.msg)
        return True
    
    def mask_sensitive_data(self, msg):
        # 신용카드, 비밀번호 등 마스킹
        if isinstance(msg, str):
            msg = re.sub(r'\d{4}-\d{4}-\d{4}-\d{4}', 'XXXX-XXXX-XXXX-XXXX', msg)
            msg = re.sub(r'password=.*?[,\s]', 'password=****', msg)
        return msg

class CustomLogger(logging.Logger):
    def __init__(self, name):
        super().__init__(name)
        self.addFilter(SecurityFilter())
    
    def audit(self, msg, *args, **kwargs):
        # 감사 로그 레벨 추가
        if self.isEnabledFor(logging.INFO):
            self._log(logging.INFO, f"AUDIT: {msg}", args, **kwargs)

# 커스텀 로거 등록
logging.setLoggerClass(CustomLogger)
logger = logging.getLogger(__name__)
```

## 5. 로깅 컨텍스트와 스레드 안전성

```python
from contextvars import ContextVar
from threading import Lock
import threading

# 컨텍스트 변수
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
    
    def error(self, message, *args, **kwargs):
        with self._lock:
            self.logger.error(self._format_message(message), *args, **kwargs)

# 사용 예제
logger = ContextualLogger(logging.getLogger(__name__))

def process_request(request_data):
    request_id.set(str(uuid.uuid4()))
    logger.info(f"요청 처리 시작: {request_data}")
    # 처리 로직
    logger.info("요청 처리 완료")
```

## 6. 실용적인 예제

### 웹 애플리케이션 로깅
```python
from flask import Flask, request, g
import logging
import uuid

app = Flask(__name__)

class RequestLogger:
    def __init__(self, app):
        self.app = app
        self.logger = logging.getLogger('webapp')
        self.setup_logging()
    
    def setup_logging(self):
        handler = RotatingFileHandler(
            'webapp.log',
            maxBytes=1024*1024,
            backupCount=5
        )
        formatter = logging.Formatter(
            '%(asctime)s - %(request_id)s - %(levelname)s - %(message)s'
        )
        handler.setFormatter(formatter)
        self.logger.addHandler(handler)
    
    def log_request(self):
        g.request_id = str(uuid.uuid4())
        self.logger.info(
            'Request started',
            extra={'request_id': g.request_id}
        )
    
    def log_response(self, response):
        self.logger.info(
            f'Request completed: {response.status_code}',
            extra={'request_id': g.request_id}
        )
        return response

request_logger = RequestLogger(app)

@app.before_request
def before_request():
    request_logger.log_request()

@app.after_request
def after_request(response):
    return request_logger.log_response(response)
```

### 비동기 로깅
```python
import asyncio
import logging
from logging.handlers import QueueHandler, QueueListener
import queue

class AsyncLogger:
    def __init__(self):
        self.log_queue = queue.Queue()
        self.setup_logging()
    
    def setup_logging(self):
        # 큐 핸들러 설정
        queue_handler = QueueHandler(self.log_queue)
        
        # 파일 핸들러 설정
        file_handler = RotatingFileHandler(
            'async_app.log',
            maxBytes=1024*1024,
            backupCount=5
        )
        
        # 리스너 설정
        self.listener = QueueListener(
            self.log_queue,
            file_handler
        )
        
        # 로거 설정
        self.logger = logging.getLogger('async_logger')
        self.logger.addHandler(queue_handler)
        
        # 리스너 시작
        self.listener.start()
    
    async def log_async(self, level, message):
        self.logger.log(level, message)
    
    def cleanup(self):
        self.listener.stop()

# 사용 예제
async_logger = AsyncLogger()

async def process_task():
    await async_logger.log_async(
        logging.INFO,
        "비동기 작업 시작"
    )
    # 작업 처리
    await async_logger.log_async(
        logging.INFO,
        "비동기 작업 완료"
    )
```

### 성능 모니터링 로깅
```python
import time
from functools import wraps

def log_performance(logger):
    def decorator(func):
        @wraps(func)
        def wrapper(*args, **kwargs):
            start_time = time.time()
            result = func(*args, **kwargs)
            end_time = time.time()
            
            logger.info(
                f'Function: {func.__name__}, '
                f'Duration: {end_time - start_time:.2f}s, '
                f'Args: {args}, '
                f'Kwargs: {kwargs}'
            )
            return result
        return wrapper
    return decorator

# 사용 예제
logger = logging.getLogger('performance')

@log_performance(logger)
def process_data(data):
    # 데이터 처리 로직
    time.sleep(1)  # 시뮬레이션
    return data
```

## 7. 주요 팁
- 적절한 로그 레벨 사용
- 로그 로테이션 설정
- 구조화된 로깅 활용
- 예외 처리와 연계
- 성능 영향 고려
- 보안 정보 보호
- 로그 분석 도구 활용
- 모니터링 시스템 연동
