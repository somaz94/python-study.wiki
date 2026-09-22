# Python 디버깅 개념 정리

---

## **1️⃣ print 디버깅**

가장 기본적인 디버깅 방법이다.

```python
def calculate_total(items):
    total = 0
    for item in items:
        print(f"현재 아이템: {item}")  # 디버깅용 출력
        total += item
        print(f"현재 합계: {total}")   # 디버깅용 출력
    return total

# 실행
items = [1, 2, 3, 4, 5]
result = calculate_total(items)
print(f"최종 결과: {result}")
```

✅ **특징:**
- 간단한 구현
- 즉각적인 확인
- 코드 흐름 추적

✅ **고급 print 디버깅 기법:**
- 구분자 사용: `print("===DEBUG===", var)`
- 조건부 디버깅: `if debug_mode: print(var)`
- f-string 표현식: `print(f"{var=}")` (Python 3.8+)
- 컨텍스트 추가: `print(f"[함수: {func_name}] 값: {value}")`

<br/>

---

## **2️⃣ pdb 사용하기**

Python 내장 디버거인 pdb를 활용한 대화형 디버깅 방법이다.

```python
import pdb

def complex_function(data):
    result = []
    for item in data:
        # 브레이크포인트 설정
        pdb.set_trace()  # Python 3.7 이하
        # breakpoint()  # Python 3.7 이상
        processed = item * 2
        result.append(processed)
    return result

# pdb 명령어
"""
n(next): 다음 줄 실행
s(step): 함수 내부로 들어가기
c(continue): 다음 브레이크포인트까지 실행
p variable: 변수 출력
l(list): 현재 위치 주변 코드 출력
w(where): 콜스택 출력
q(quit): 디버거 종료
"""
```

✅ **특징:**
- 대화형 디버깅
- 상태 검사
- 단계별 실행

✅ **고급 pdb 기능:**
- 조건부 브레이크포인트: `pdb.set_trace() if condition else None`
- 포스트모템 디버깅: `python -m pdb your_script.py`
- 명령어 반복: Enter 키로 마지막 명령어 반복
- 표현식 평가: `!expression`으로 표현식 직접 실행
- 코드 실행: `!` 접두사를 사용하여 Python 명령 실행

<br/>

---

## **3️⃣ IDE 디버거 사용**

통합 개발 환경(IDE)에서 제공하는 디버깅 도구를 활용하는 방법이다.

```python
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age
    
    def get_info(self):
        # IDE에서 브레이크포인트 설정
        info = f"이름: {self.name}, 나이: {self.age}"
        processed_info = self.process_info(info)
        return processed_info
    
    def process_info(self, info):
        # 여기서도 브레이크포인트 설정 가능
        return info.upper()
```

✅ **특징:**
- 시각적 디버깅
- 변수 감시
- 호출 스택 확인

✅ **주요 IDE 디버깅 기능:**
- VS Code: 조건부 브레이크포인트, 변수 감시, 호출 스택 보기
- PyCharm: 원격 디버깅, 다중 스레드 디버깅, 표현식 평가
- Jupyter Notebook: `%debug` 매직 명령어로 예외 발생 지점 디버깅
- Spyder: 변수 탐색기, 직접 실행 콘솔

<br/>

---

## **4️⃣ logging으로 디버깅하기**

로깅 모듈을 사용하여 체계적으로 디버깅 정보를 기록하는 방법이다.

```python
import logging

# 로깅 설정
logging.basicConfig(
    level=logging.DEBUG,
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s',
    filename='debug.log'
)

logger = logging.getLogger(__name__)

def process_data(data):
    logger.debug(f"데이터 처리 시작: {data}")
    try:
        result = data * 2
        logger.info(f"데이터 처리 완료: {result}")
        return result
    except Exception as e:
        logger.error(f"에러 발생: {str(e)}")
        raise
```

✅ **특징:**
- 영구적인 기록
- 레벨별 로깅
- 파일 출력 지원

✅ **고급 로깅 기법:**
- 로거 계층 구조 활용
- 여러 핸들러 사용 (파일, 콘솔, 이메일)
- 로그 포맷 커스터마이징
- 로그 회전(rotation) 설정
- 컨텍스트 정보 포함

```python
# 고급 로깅 설정 예시
import logging
from logging.handlers import RotatingFileHandler
import traceback

# 로거 생성
logger = logging.getLogger('my_app')
logger.setLevel(logging.DEBUG)

# 파일 핸들러 (크기 기반 로테이션)
file_handler = RotatingFileHandler('app.log', maxBytes=1024*1024, backupCount=5)
file_handler.setLevel(logging.INFO)

# 콘솔 핸들러
console_handler = logging.StreamHandler()
console_handler.setLevel(logging.DEBUG)

# 포맷 지정
formatter = logging.Formatter('%(asctime)s - %(name)s - %(levelname)s - [%(filename)s:%(lineno)d] - %(message)s')
file_handler.setFormatter(formatter)
console_handler.setFormatter(formatter)

# 핸들러 추가
logger.addHandler(file_handler)
logger.addHandler(console_handler)

# 로깅 사용 예
def complex_operation(x, y):
    logger.debug(f"complex_operation 시작: x={x}, y={y}")
    try:
        result = x / y
        logger.info(f"계산 결과: {result}")
        return result
    except Exception as e:
        logger.error(f"에러 발생: {str(e)}\n{traceback.format_exc()}")
        raise
```

<br/>

---

## **5️⃣ 디버깅 도구들**

다양한 디버깅 도구를 활용하여 효율적으로 문제를 해결하는 방법이다.

```python
# Python Debugger (ipdb)
"""
pip install ipdb
import ipdb; ipdb.set_trace()
"""

# pudb (시각적 디버거)
"""
pip install pudb
import pudb; pudb.set_trace()
"""

# 변수 검사
from pprint import pprint

def inspect_object(obj):
    print("\n== 객체 정보 ==")
    pprint(vars(obj))
    print("\n== 타입 정보 ==")
    pprint(dir(obj))
```

✅ **특징:**
- 다양한 도구 지원
- 상세한 객체 검사
- 시각화 기능

✅ **추가 디버깅 도구:**
- `icecream`: `from icecream import ic; ic(variable)` 형태로 간편한 디버깅 출력
- `pytest`: 테스트 기반 디버깅을 위한 프레임워크
- `trace`: 코드 실행 추적 및 커버리지 분석
- `memory-profiler`: 메모리 사용량 분석
- `line_profiler`: 라인별 실행 시간 분석

<br/>

---

## **6️⃣ 예외 처리 및 디버깅**

예외 처리를 활용한 효과적인 디버깅 전략이다.

```python
def robust_function(data):
    try:
        result = process_data(data)
        return result
    except ValueError as e:
        print(f"값 오류: {str(e)}")
        # 디버깅을 위한 추가 정보
        print(f"문제 데이터: {data}")
        return None
    except TypeError as e:
        print(f"타입 오류: {str(e)}")
        # 타입 정보 출력
        print(f"데이터 타입: {type(data)}")
        return None
    except Exception as e:
        # 예상치 못한 예외의 전체 스택 트레이스 출력
        import traceback
        print(f"예상치 못한 오류: {str(e)}")
        traceback.print_exc()
        return None
```

✅ **효과적인 예외 처리 디버깅 전략:**
- 구체적인 예외 포착
- 컨텍스트 정보 로깅
- 복구 메커니즘 구현
- 스택 트레이스 분석
- 사용자 정의 예외 활용

```python
# 사용자 정의 예외 예시
class DataValidationError(Exception):
    def __init__(self, message, invalid_fields=None):
        super().__init__(message)
        self.invalid_fields = invalid_fields or []
        self.timestamp = datetime.now()
    
    def __str__(self):
        return f"{super().__str__()} (잘못된 필드: {self.invalid_fields}, 시간: {self.timestamp})"

# 사용 예시
def validate_user_data(user_data):
    invalid_fields = []
    
    if not isinstance(user_data.get('age'), int):
        invalid_fields.append('age')
    
    if not isinstance(user_data.get('name'), str):
        invalid_fields.append('name')
    
    if invalid_fields:
        raise DataValidationError("사용자 데이터 유효성 검사 실패", invalid_fields)
    
    return True
```

<br/>

---

## **7️⃣ 성능 디버깅**

코드의 성능 문제를 찾고 최적화하기 위한 디버깅 기법이다.

```python
# 시간 측정
import time

def measure_time(func):
    def wrapper(*args, **kwargs):
        start_time = time.time()
        result = func(*args, **kwargs)
        end_time = time.time()
        print(f"{func.__name__} 실행 시간: {end_time - start_time:.6f}초")
        return result
    return wrapper

@measure_time
def slow_function(size):
    result = []
    for i in range(size):
        result.append(i ** 2)
    return result

# 프로파일링
import cProfile

def profile_function(func, *args, **kwargs):
    profiler = cProfile.Profile()
    profiler.enable()
    result = func(*args, **kwargs)
    profiler.disable()
    profiler.print_stats(sort='cumtime')
    return result

# 사용 예시
profile_function(slow_function, 10000)
```

✅ **성능 디버깅 도구:**
- `cProfile`: 함수 호출 통계
- `timeit`: 코드 블록 실행 시간 측정
- `line_profiler`: 라인별 실행 시간 분석
- `memory_profiler`: 메모리 사용량 분석
- `objgraph`: 객체 참조 시각화

```python
# 고급 시간 측정 컨텍스트 매니저
import time
from contextlib import contextmanager

@contextmanager
def timer(name="작업"):
    start_time = time.time()
    yield
    elapsed = time.time() - start_time
    print(f"{name} 완료: {elapsed:.6f}초")

# 사용 예시
with timer("데이터 처리"):
    result = process_large_dataset()
```

<br/>

---

## **8️⃣ 병렬 및 비동기 코드 디버깅**

멀티스레딩, 멀티프로세싱, 비동기 코드의 디버깅 기법이다.

```python
import threading
import logging

# 스레드 디버깅을 위한 로깅 설정
logging.basicConfig(
    level=logging.DEBUG,
    format='%(asctime)s - %(threadName)s - %(message)s'
)

def thread_function(name, data):
    logging.debug(f"스레드 {name} 시작")
    try:
        # 작업 수행
        result = process_data(data)
        logging.debug(f"스레드 {name} 결과: {result}")
    except Exception as e:
        logging.error(f"스레드 {name} 오류: {str(e)}")
    finally:
        logging.debug(f"스레드 {name} 종료")

# 비동기 코드 디버깅
import asyncio

async def async_function(name, data):
    print(f"비동기 함수 {name} 시작")
    try:
        # 비동기 작업 시뮬레이션
        await asyncio.sleep(1)
        result = data * 2
        print(f"비동기 함수 {name} 결과: {result}")
        return result
    except Exception as e:
        print(f"비동기 함수 {name} 오류: {str(e)}")
        raise
```

✅ **병렬 코드 디버깅 전략:**
- 스레드별 로깅 구분
- 경쟁 조건 식별
- 데드락 감지
- 공유 상태 모니터링
- 스레드 덤프 분석

✅ **비동기 코드 디버깅 전략:**
- 이벤트 루프 모니터링
- 코루틴 추적
- 비동기 컨텍스트 로깅
- 태스크 상태 검사
- 예외 전파 추적

<br/>

---

## **9️⃣ 원격 및 프로덕션 디버깅**

실제 운영 환경에서의 문제를 디버깅하는 기법이다.

```python
# 로깅 기반 원격 디버깅
import logging
import json
import socket

class ContextFilter(logging.Filter):
    def __init__(self):
        self.hostname = socket.gethostname()
        
    def filter(self, record):
        record.hostname = self.hostname
        return True

# 원격 로깅 설정
def setup_remote_logging():
    logger = logging.getLogger()
    logger.setLevel(logging.INFO)
    
    # 컨텍스트 필터 추가
    context_filter = ContextFilter()
    logger.addFilter(context_filter)
    
    # JSON 포맷터
    class JsonFormatter(logging.Formatter):
        def format(self, record):
            log_record = {
                'time': self.formatTime(record),
                'name': record.name,
                'level': record.levelname,
                'hostname': getattr(record, 'hostname', ''),
                'message': record.getMessage(),
                'path': record.pathname,
                'line': record.lineno
            }
            if record.exc_info:
                log_record['exception'] = self.formatException(record.exc_info)
            return json.dumps(log_record)
    
    # 핸들러 설정
    handler = logging.FileHandler('app.log')
    handler.setFormatter(JsonFormatter())
    logger.addHandler(handler)
    
    return logger
```

✅ **프로덕션 디버깅 전략:**
- 구조화된 로깅
- 분산 트레이싱
- 모니터링 도구 활용
- 오류 보고 시스템 구축
- 복구 메커니즘 구현
- A/B 테스트 및 카나리 배포

<br/>

---

## **🔟 디버깅 모범 사례**

효율적인 디버깅을 위한 주요 팁과 모범 사례이다.

✅ **모범 사례:**
- **체계적인 접근법**: 문제를 명확히 정의하고 가설을 세우고 검증하는 과학적 방법 사용
- **디버깅 전략 다변화**: 다양한 디버깅 도구와 방법을 상황에 맞게 활용
- **로깅 전략 수립**: 일관된 로깅 스타일과 레벨 사용, 컨텍스트 정보 포함
- **디버거 단축키 숙지**: 효율적인 디버깅을 위한 도구 단축키 학습
- **조건부 브레이크포인트 활용**: 특정 조건에서만 실행을 중단하여 효율적으로 디버깅
- **변수 감시 기능 활용**: 중요 변수의 상태 변화 모니터링
- **스택 트레이스 분석**: 오류 발생 경로와 컨텍스트 이해
- **로그 레벨 적절히 사용**: 상황에 맞는 로그 레벨 선택
- **프로덕션 환경 고려**: 성능과 보안을 고려한 디버깅 전략 수립
- **성능 영향 고려**: 디버깅 코드가 성능에 미치는 영향 인식

✅ **디버깅 절차:**
1. **문제 재현**: 오류가 발생하는 정확한 조건 파악
2. **증상 분석**: 오류 메시지, 로그, 스택 트레이스 검토
3. **가설 수립**: 가능한 원인에 대한 가설 세우기
4. **가설 검증**: 디버깅 도구를 사용하여 가설 테스트
5. **해결책 구현**: 문제 해결 및 수정
6. **테스트**: 수정 사항이 문제를 해결했는지 확인
7. **문서화**: 발견한 문제와 해결 방법 기록

<br/>

---

## **1️⃣1️⃣ 고급 디버깅 기법**

복잡한 문제를 해결하기 위한 고급 디버깅 기법이다.

```python
# 모의 객체(Mock)를 사용한 디버깅
from unittest.mock import patch, MagicMock

def test_with_mock():
    # 외부 API 호출을 모의 객체로 대체
    with patch('module.api_call') as mock_api:
        # 모의 반환값 설정
        mock_api.return_value = {'status': 'success', 'data': [1, 2, 3]}
        
        # 테스트 대상 함수 호출
        result = process_api_data()
        
        # 호출 검증
        mock_api.assert_called_once()
        print(f"API 호출 인자: {mock_api.call_args}")
        
        # 결과 검증
        assert result == [2, 4, 6]

# 디버깅을 위한 데코레이터
def debug_function_calls(func):
    def wrapper(*args, **kwargs):
        args_repr = [repr(a) for a in args]
        kwargs_repr = [f"{k}={v!r}" for k, v in kwargs.items()]
        signature = ", ".join(args_repr + kwargs_repr)
        print(f"함수 호출: {func.__name__}({signature})")
        try:
            result = func(*args, **kwargs)
            print(f"함수 반환: {func.__name__} -> {result!r}")
            return result
        except Exception as e:
            print(f"함수 예외: {func.__name__} -> {type(e).__name__}: {e}")
            raise
    return wrapper

@debug_function_calls
def complex_calculation(x, y, z=1):
    return (x * y) / z
```

✅ **고급 디버깅 전략:**
- **이진 검색 디버깅**: 오류 원인을 빠르게 찾기 위해 코드를 절반씩 나누어 검사
- **러버덕 디버깅**: 문제를 다른 사람(또는 물체)에게 설명하면서 해결책 발견
- **동적 코드 삽입**: 런타임에 코드 수정하여 디버깅
- **행동 중심 디버깅**: 코드가 "무엇을 하는지"가 아닌 "어떻게 동작하는지" 집중
- **거꾸로 디버깅**: 오류 발생 지점에서 역방향으로 추적
- **비교 디버깅**: 작동하는 버전과 오류가 있는 버전 비교

<br/>

---

## **1️⃣2️⃣ 파이썬 버전별 디버깅 기능**

파이썬 버전에 따른 새로운 디버깅 기능과 도구들이다.

✅ **Python 3.7+:**
- `breakpoint()` 내장 함수: `pdb.set_trace()`의 대체
- `PYTHONBREAKPOINT` 환경 변수로 디버거 전환

✅ **Python 3.8+:**
- 디버그용 f-strings: `f"{variable=}"`로 변수명과 값 함께 출력
- 향상된 에러 메시지와 스택 트레이스

✅ **Python 3.9+:**<
- 향상된 타입 힌트 지원으로 타입 관련 디버깅 개선
- 보다 정확한 줄 번호 추적

✅ **Python 3.10+:**
- 더 자세한 문법 오류 메시지와 제안
- 구조적 패턴 매칭을 활용한 오류 처리

✅ **Python 3.11+:**
- 향상된 트레이스백: 오류 발생 위치를 더 정확히 표시
- 예외 노트: `add_note()` 메서드로 예외에 컨텍스트 정보 추가
- 디버깅 성능 향상

<br/>

---

## **1️⃣3️⃣ 디버깅 연습**

실제 디버깅 연습 사례를 통해 기술을 향상시키는 방법이다.

✅ **연습용 버그 유형:**
- **논리 오류**: 알고리즘이나 조건문 오류
- **타입 오류**: 예상치 못한 타입 변환
- **범위 오류**: 배열 인덱스 초과
- **경쟁 조건**: 병렬 코드의 타이밍 문제
- **메모리 누수**: 자원이 해제되지 않는 문제
- **무한 루프**: 종료 조건이 없는 반복문

✅ **연습 프로젝트:**
- 의도적으로 버그가 있는 코드를 만들고 해결하기
- 오픈 소스 프로젝트의 이슈 해결에 참여하기
- 코드 리뷰를 통해 다른 사람의 코드 디버깅하기
- 디버깅 도구의 새로운 기능 학습하기
- 성능 병목 현상 찾고 최적화하기

<br/>

---

## **요약**

효과적인 디버깅은 파이썬 개발의 핵심 기술이다. 기본적인 print 문부터 고급 프로파일링 도구까지 다양한 방법을 상황에 맞게 활용하는 것이 중요하다. 디버깅은 단순히 버그를 수정하는 것이 아니라, 코드의 작동 방식을 이해하고 개선하는 과정이다. 체계적인 접근법과 적절한 도구를 활용하면 복잡한 문제도 효율적으로 해결할 수 있다.<br/>

문제 해결 과정에서 배운 교훈을 문서화하고 팀과 공유하는 것도 중요하다. 디버깅은 기술적인 측면뿐만 아니라 인내심과 논리적 사고를 요구하는 기술이므로, 지속적인 연습과 학습을 통해 향상시켜야 한다.<br/>

---