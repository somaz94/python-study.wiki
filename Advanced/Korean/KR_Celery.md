# Python Celery 개념 정리

---

## **1️⃣ Celery 기본 설정**

Celery는 분산 작업 큐를 제공하는 비동기 작업 큐입니다.

```python
# tasks.py
from celery import Celery

# Celery 인스턴스 생성
app = Celery('tasks',
             broker='redis://localhost:6379/0',
             backend='redis://localhost:6379/0')

# 기본 태스크 정의
@app.task
def add(x: int, y: int) -> int:
    return x + y

# 태스크 설정
app.conf.update(
    task_serializer='json',
    accept_content=['json'],
    result_serializer='json',
    timezone='Asia/Seoul',
    enable_utc=True,
)
```

✅ **특징:**
- Redis/RabbitMQ 브로커 지원
- 비동기 작업 처리
- 유연한 설정 관리

<br/>

---

## **2️⃣ 태스크 정의와 실행**

```python
from celery import Task
from typing import Any, Dict

class CustomTask(Task):
    def on_success(self, retval: Any, task_id: str, args: tuple, kwargs: Dict) -> None:
        print(f"Task {task_id} completed successfully")
    
    def on_failure(self, exc: Exception, task_id: str, args: tuple, kwargs: Dict, einfo: Any) -> None:
        print(f"Task {task_id} failed: {exc}")

@app.task(base=CustomTask, bind=True)
def process_data(self, data: Dict) -> Dict:
    try:
        # 데이터 처리 로직
        result = {'processed': data['value'] * 2}
        return result
    except Exception as e:
        self.retry(exc=e, countdown=60)  # 1분 후 재시도

# 태스크 체이닝
from celery import chain

@app.task
def validate_data(data: Dict) -> Dict:
    if 'value' not in data:
        raise ValueError("Missing 'value' key")
    return data

# 태스크 체인 실행
task_chain = chain(
    validate_data.s({'value': 10}),
    process_data.s()
)
result = task_chain()
```

✅ **특징:**
- 커스텀 태스크 클래스
- 태스크 체이닝
- 에러 처리와 재시도

<br/>

---

## **3️⃣ 주기적 태스크 설정**

```python
from celery.schedules import crontab

app.conf.beat_schedule = {
    'daily-cleanup': {
        'task': 'tasks.cleanup',
        'schedule': crontab(hour=0, minute=0),  # 매일 자정
    },
    'hourly-check': {
        'task': 'tasks.health_check',
        'schedule': 3600.0,  # 1시간마다
        'args': ('system',)
    }
}

@app.task
def cleanup():
    """일일 정리 작업"""
    # 정리 작업 수행
    pass

@app.task
def health_check(system: str):
    """시스템 상태 확인"""
    # 상태 확인 로직
    pass
```

✅ **특징:**
- Crontab 스케줄링
- 주기적 작업 실행
- 인자 전달 지원

<br/>

---

## **4️⃣ 에러 처리와 재시도**

```python
from celery.exceptions import MaxRetriesExceededError
from typing import Optional

@app.task(
    bind=True,
    max_retries=3,
    default_retry_delay=60,
    autoretry_for=(ConnectionError,),
    retry_backoff=True
)
def process_with_retry(self, data: Dict) -> Optional[Dict]:
    try:
        # 처리 로직
        result = external_api_call(data)
        return result
    except ConnectionError as exc:
        # 자동 재시도
        raise self.retry(exc=exc)
    except Exception as exc:
        # 다른 예외 처리
        self.update_state(state='FAILURE', meta={'error': str(exc)})
        return None

class TaskManager:
    def __init__(self):
        self.tasks = {}
    
    def register_task(self, task_id: str, task):
        self.tasks[task_id] = task
    
    def revoke_task(self, task_id: str):
        if task_id in self.tasks:
            app.control.revoke(task_id, terminate=True)
            del self.tasks[task_id]
```

✅ **특징:**
- 자동 재시도 설정
- 상세한 에러 처리
- 태스크 상태 관리

<br/>

---

## **5️⃣ 워커 설정과 모니터링**

```python
from celery.signals import worker_ready, worker_shutting_down
from prometheus_client import Counter, Gauge

# 메트릭 정의
task_counter = Counter('celery_tasks_total', 'Total number of Celery tasks')
task_latency = Gauge('celery_task_latency_seconds', 'Task processing latency')

@worker_ready.connect
def worker_ready_handler(**kwargs):
    print("Celery worker is ready!")

@worker_shutting_down.connect
def worker_shutdown_handler(**kwargs):
    print("Celery worker is shutting down...")

class MonitoredTask(Task):
    def __call__(self, *args, **kwargs):
        task_counter.inc()
        with task_latency.time():
            return super().__call__(*args, **kwargs)

@app.task(base=MonitoredTask)
def monitored_task():
    # 작업 수행
    pass
```

✅ **특징:**
- 워커 생명주기 관리
- 메트릭 수집
- 모니터링 통합

---

## **6️⃣ 실용적인 예제**

### 이메일 발송 시스템
```python
from celery import group
from typing import List, Dict
import smtplib
from email.mime.text import MIMEText

@app.task(rate_limit='100/m')  # 분당 100개 제한
def send_email(to_email: str, subject: str, body: str) -> bool:
    try:
        msg = MIMEText(body)
        msg['Subject'] = subject
        msg['To'] = to_email
        
        with smtplib.SMTP('smtp.gmail.com', 587) as server:
            server.starttls()
            server.login('your@email.com', 'password')
            server.send_message(msg)
        return True
    except Exception as e:
        print(f"Failed to send email: {e}")
        return False

def send_bulk_emails(email_list: List[Dict]):
    # 병렬 처리로 이메일 발송
    tasks = group(
        send_email.s(
            email['to'],
            email['subject'],
            email['body']
        ) for email in email_list
    )
    result = tasks.apply_async()
    return result
```

### 파일 처리 시스템
```python
import os
from PIL import Image
from typing import Tuple

@app.task
def process_image(image_path: str, size: Tuple[int, int]) -> str:
    try:
        with Image.open(image_path) as img:
            # 이미지 리사이징
            img.thumbnail(size)
            
            # 저장 경로 생성
            filename = os.path.basename(image_path)
            output_path = f"processed_{filename}"
            
            # 처리된 이미지 저장
            img.save(output_path)
            return output_path
    except Exception as e:
        print(f"Image processing failed: {e}")
        raise

class ImageProcessor:
    def __init__(self):
        self.processing_queue = []
    
    def add_image(self, image_path: str, size: Tuple[int, int]):
        task = process_image.delay(image_path, size)
        self.processing_queue.append(task)
    
    def get_results(self):
        return [task.get() for task in self.processing_queue if task.ready()]
```

✅ **주요 팁:**
- 적절한 태스크 분할
- 재시도 전략 수립
- 모니터링 구축
- 리소스 관리
- 에러 처리
- 백프레셔 구현
- 로깅 설정
- 성능 최적화
- 보안 고려
- 확장성 고려
