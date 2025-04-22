# Python 코루틴 개념 정리

---

## **1️⃣ 코루틴 기초**

코루틴은 진입점이 여러 개인 서브루틴으로, 실행을 일시 중단하고 재개할 수 있다.<br/>

```python
async def simple_coroutine():
    print('코루틴 시작')
    await asyncio.sleep(1)
    print('코루틴 종료')

# 실행
import asyncio
asyncio.run(simple_coroutine())
```

<br/>

✅ **특징:**<br/>
- 비동기 실행
- 실행 중단/재개
- 이벤트 루프 기반
- 단일 스레드에서 동시성 구현
- 효율적인 I/O 처리

<br/>

### 코루틴 실행 방법:

```python
# 메인 함수에서 실행
async def main():
    await simple_coroutine()
    
asyncio.run(main())

# 이벤트 루프 직접 제어
loop = asyncio.get_event_loop()
loop.run_until_complete(simple_coroutine())
loop.close()

# 태스크로 예약
async def run_tasks():
    task = asyncio.create_task(simple_coroutine())
    await task
    
asyncio.run(run_tasks())
```

<br/>

---

## **2️⃣ yield from과 async/await**

Python의 코루틴 문법 진화와 현대적인 비동기 처리 방식이다.<br/>

```python
# 제너레이터 기반 코루틴 (이전 방식)
def old_style_coroutine():
    yield 'First'
    yield 'Second'
    yield 'Third'

# 제너레이터 기반 코루틴 체이닝 (Python 3.3+)
def delegator():
    yield from old_style_coroutine()
    
# 현대적인 코루틴 (Python 3.5+)
async def modern_coroutine():
    await asyncio.sleep(1)
    return 'Result'

# 코루틴 체이닝
async def chain_coroutines():
    first = await modern_coroutine()
    second = await modern_coroutine()
    return [first, second]
```

<br/>

✅ **특징:**<br/>
- 현대적 문법 지원
- 코루틴 체이닝
- 가독성 향상
- 타입 힌팅 지원
- 비동기 컨텍스트 관리자 호환

<br/>

### async/await와 이벤트 루프의 관계:

```python
import asyncio
import time

async def say_after(delay, what):
    await asyncio.sleep(delay)
    print(what)

async def concurrent_example():
    start = time.time()
    
    # 병렬 실행
    task1 = asyncio.create_task(say_after(1, '작업 1 완료'))
    task2 = asyncio.create_task(say_after(2, '작업 2 완료'))
    
    print(f"시작 시간: {time.strftime('%X')}")
    
    # 두 태스크 완료 대기
    await task1
    await task2
    
    end = time.time()
    print(f"끝난 시간: {time.strftime('%X')}")
    print(f"총 소요 시간: {end - start:.2f} 초")  # 약 2초 소요 (병렬 실행)

asyncio.run(concurrent_example())
```

<br/>

---

## **3️⃣ 코루틴 상태와 예외 처리**

코루틴의 다양한 상태 관리와 예외 처리 방법이다.<br/>

```python
async def error_handling():
    try:
        await risky_operation()
    except Exception as e:
        print(f'에러 발생: {e}')
    else:
        print('성공적으로 완료')
    finally:
        print('정리 작업 수행')

async def risky_operation():
    await asyncio.sleep(1)
    raise ValueError('의도적인 에러')
    
# 여러 예외 유형 처리
async def comprehensive_error_handling():
    try:
        await risky_operation()
    except ValueError as e:
        print(f'값 오류: {e}')
    except asyncio.TimeoutError:
        print('시간 초과')
    except asyncio.CancelledError:
        print('작업 취소됨')
        raise  # 취소 예외는 다시 발생시키는 것이 좋다
    except Exception as e:
        print(f'기타 예외: {e}')
```

<br/>

✅ **특징:**<br/>
- 예외 처리 패턴
- 정리 작업 보장
- 상태 관리
- 다양한 예외 유형 대응
- 비동기 컨텍스트 관리자 활용

<br/>

### 상태 추적과 로깅:

```python
import logging
import contextlib
import time

logging.basicConfig(level=logging.INFO, format='%(asctime)s - %(levelname)s - %(message)s')

@contextlib.asynccontextmanager
async def track_coroutine_status(name):
    """코루틴 실행 상태를 추적하는 비동기 컨텍스트 관리자"""
    start_time = time.time()
    logging.info(f"코루틴 '{name}' 시작")
    try:
        yield
    except Exception as e:
        logging.error(f"코루틴 '{name}' 실행 중 오류 발생: {e}")
        raise
    finally:
        elapsed = time.time() - start_time
        logging.info(f"코루틴 '{name}' 완료 (소요 시간: {elapsed:.2f}초)")

async def monitored_task():
    async with track_coroutine_status("데이터 처리"):
        await asyncio.sleep(1)  # 작업 시뮬레이션
        # raise ValueError("예시 오류")  # 주석 해제하여 오류 테스트
        await asyncio.sleep(0.5)  # 추가 작업
        return "처리 완료"
```

<br/>

---

## **4️⃣ 코루틴 조합하기**

다양한 방식으로 여러 코루틴을 실행하고 조합하는 방법이다.<br/>

```python
async def operation1():
    await asyncio.sleep(1)
    return "결과 1"

async def operation2():
    await asyncio.sleep(2)
    return "결과 2"

async def operation3():
    await asyncio.sleep(1.5)
    return "결과 3"

async def parallel_operations():
    # 여러 코루틴 동시 실행
    results = await asyncio.gather(
        operation1(),
        operation2(),
        operation3()
    )
    return results  # ['결과 1', '결과 2', '결과 3']

async def sequential_operations():
    # 순차적 실행
    result1 = await operation1()
    result2 = await operation2()
    result3 = await operation3()
    return [result1, result2, result3]

# 특정 순서로 결과 처리
async def process_as_completed():
    tasks = [
        operation1(),
        operation2(),
        operation3()
    ]
    
    for coro in asyncio.as_completed(tasks):
        result = await coro
        print(f"완료된 태스크 결과: {result}")
```

<br/>

✅ **특징:**<br/>
- 병렬 실행
- 순차 실행
- 결과 수집
- 완료 순서 기반 처리
- 태스크 그룹화

<br/>

### 실제 응용 예제:

```python
import aiohttp
import asyncio
from typing import List, Dict, Any

async def fetch_data(url: str) -> Dict[str, Any]:
    """URL에서 비동기적으로 데이터 가져오기"""
    async with aiohttp.ClientSession() as session:
        async with session.get(url) as response:
            return await response.json()

async def fetch_all_data(urls: List[str]) -> List[Dict[str, Any]]:
    """여러 URL에서 병렬로 데이터 가져오기"""
    tasks = [fetch_data(url) for url in urls]
    return await asyncio.gather(*tasks)

async def process_user_data():
    """사용자 데이터 처리 예제"""
    # 여러 API 엔드포인트에서 데이터 가져오기
    user_data = await fetch_data("https://api.example.com/users/1")
    
    # 사용자의 게시물과 댓글 병렬로 가져오기
    posts_url = f"https://api.example.com/users/{user_data['id']}/posts"
    comments_url = f"https://api.example.com/users/{user_data['id']}/comments"
    
    posts, comments = await asyncio.gather(
        fetch_data(posts_url),
        fetch_data(comments_url)
    )
    
    # 데이터 처리 및 결합
    result = {
        "user": user_data,
        "posts": posts,
        "comments": comments,
        "activity_score": len(posts) + len(comments)
    }
    
    return result
```

<br/>

---

## **5️⃣ 타임아웃과 취소**

코루틴 실행 제어를 위한 타임아웃 설정과 취소 메커니즘이다.<br/>

```python
async def long_operation():
    print("긴 작업 시작")
    await asyncio.sleep(10)  # 긴 작업 시뮬레이션
    print("긴 작업 완료")
    return "완료"

async def with_timeout():
    try:
        # Python 3.11+
        async with asyncio.timeout(2.0):
            await long_operation()
            
        # Python 3.10 이하
        # async with asyncio.timeout_at(asyncio.get_event_loop().time() + 2.0):
        #     await long_operation()
    except asyncio.TimeoutError:
        print('작업 시간 초과')

async def cancellation_demo():
    try:
        task = asyncio.create_task(long_operation())
        await asyncio.sleep(1)
        task.cancel()
        await task
    except asyncio.CancelledError:
        print('작업이 취소됨')
        
# 취소 처리가 구현된 작업
async def cancellable_operation():
    try:
        while True:
            print("작업 수행 중...")
            await asyncio.sleep(0.5)
    except asyncio.CancelledError:
        print("취소 신호 감지")
        # 정리 작업 수행
        print("리소스 정리 중...")
        await asyncio.sleep(0.5)
        print("정리 완료")
        raise  # 취소 신호 전파
```

<br/>

✅ **특징:**<br/>
- 타임아웃 설정
- 작업 취소 메커니즘
- 리소스 관리
- 취소 신호 처리
- 우아한 종료 구현

<br/>

### 타임아웃 유틸리티 구현:

```python
import functools
import asyncio
from typing import TypeVar, Callable, Awaitable, Optional, Any, cast

T = TypeVar('T')

def with_timeout(timeout: float):
    """
    지정된 타임아웃으로 코루틴 함수를 감싸는 데코레이터
    
    Args:
        timeout: 타임아웃(초)
    
    예외:
        asyncio.TimeoutError: 작업이 지정된 시간 내에 완료되지 않으면 발생
    """
    def decorator(func: Callable[..., Awaitable[T]]) -> Callable[..., Awaitable[T]]:
        @functools.wraps(func)
        async def wrapper(*args: Any, **kwargs: Any) -> T:
            return await asyncio.wait_for(func(*args, **kwargs), timeout=timeout)
        return wrapper
    return decorator

@with_timeout(2.0)
async def fetch_with_timeout(url: str) -> str:
    """2초 타임아웃이 있는 URL 데이터 가져오기"""
    async with aiohttp.ClientSession() as session:
        async with session.get(url) as response:
            return await response.text()
```

<br/>

---

## **6️⃣ 코루틴과 스레드/프로세스 통합**

코루틴과 다른 동시성 메커니즘을 함께 사용하는 방법이다.<br/>

```python
import asyncio
import concurrent.futures
import time
import functools

def cpu_bound_task(x):
    """CPU 집약적 작업 (스레드/프로세스 풀에서 실행)"""
    result = 0
    for i in range(10**7):
        result += i + x
    return result

async def run_in_threadpool(func, *args):
    """함수를 스레드 풀에서 실행"""
    loop = asyncio.get_running_loop()
    with concurrent.futures.ThreadPoolExecutor() as pool:
        return await loop.run_in_executor(
            pool, functools.partial(func, *args)
        )

async def run_in_processpool(func, *args):
    """함수를 프로세스 풀에서 실행"""
    loop = asyncio.get_running_loop()
    with concurrent.futures.ProcessPoolExecutor() as pool:
        return await loop.run_in_executor(
            pool, functools.partial(func, *args)
        )

async def mixed_concurrency():
    """코루틴, 스레드, 프로세스 혼합 사용"""
    # I/O 바운드 작업은 코루틴으로
    io_task = asyncio.create_task(asyncio.sleep(1))
    
    # CPU 바운드 작업은 프로세스 풀로
    cpu_task1 = run_in_processpool(cpu_bound_task, 1)
    cpu_task2 = run_in_processpool(cpu_bound_task, 2)
    
    # 파일 I/O는 스레드 풀로 (블로킹 I/O)
    file_task = run_in_threadpool(lambda: open('large_file.txt', 'r').read())
    
    # 모든 작업 완료 대기
    results = await asyncio.gather(
        io_task,
        cpu_task1,
        cpu_task2,
        file_task
    )
    
    return results
```

<br/>

✅ **특징:**<br/>
- 코루틴과 스레드 풀 통합
- 프로세스 풀 활용
- 블로킹 코드 처리
- 작업 유형별 최적 실행 방식
- 리소스 효율성 극대화

<br/>

---

## **7️⃣ 실전 패턴과 고급 사용법**

실제 애플리케이션에서 활용 가능한 비동기 패턴과 고급 기법이다.<br/>

### 세마포어를 활용한 동시성 제한:

```python
import asyncio
import aiohttp
from typing import List, Dict

async def fetch_with_semaphore(semaphore, url):
    """세마포어로 동시 요청 수 제한"""
    async with semaphore:
        print(f"{url} 요청 시작")
        async with aiohttp.ClientSession() as session:
            async with session.get(url) as response:
                data = await response.json()
                print(f"{url} 요청 완료")
                return data

async def rate_limited_requests(urls: List[str], limit: int = 5):
    """동시 요청 수를 제한하여 API 호출"""
    semaphore = asyncio.Semaphore(limit)
    tasks = [fetch_with_semaphore(semaphore, url) for url in urls]
    return await asyncio.gather(*tasks)
```

<br/>

### 비동기 이터레이터와 제너레이터:

```python
import asyncio
from typing import AsyncIterator, List

async def async_range(start: int, stop: int, delay: float = 0.1) -> AsyncIterator[int]:
    """비동기 범위 생성기"""
    for i in range(start, stop):
        await asyncio.sleep(delay)
        yield i

async def process_stream(stream: AsyncIterator[int]) -> List[int]:
    """비동기 스트림 처리"""
    result = []
    async for item in stream:
        result.append(item * 2)
    return result

async def demo_async_iterator():
    """비동기 이터레이터 데모"""
    stream = async_range(0, 10)
    processed = await process_stream(stream)
    print(f"결과: {processed}")
```

<br/>

### 비동기 컨텍스트 관리자:

```python
import asyncio
import aiofiles
from typing import AsyncIterator

class AsyncResource:
    """비동기 리소스 관리 예제"""
    
    def __init__(self, name: str):
        self.name = name
        
    async def __aenter__(self):
        print(f"{self.name} 리소스 초기화 중...")
        await asyncio.sleep(0.1)  # 초기화 시뮬레이션
        print(f"{self.name} 준비 완료")
        return self
        
    async def __aexit__(self, exc_type, exc_val, exc_tb):
        print(f"{self.name} 정리 중...")
        await asyncio.sleep(0.1)  # 정리 작업 시뮬레이션
        print(f"{self.name} 정리 완료")
        
    async def process(self, data: str) -> str:
        print(f"{self.name}에서 처리: {data}")
        await asyncio.sleep(0.2)  # 처리 시뮬레이션
        return f"{data} 처리됨"

async def async_file_processing(filename: str) -> str:
    """비동기 파일 처리 예제"""
    async with AsyncResource("파일 처리기") as processor:
        async with aiofiles.open(filename, mode='r') as file:
            content = await file.read()
            result = await processor.process(content)
        
        return result
```

<br/>

✅ **특징:**<br/>
- 세마포어 기반 동시성 제어
- 비동기 이터레이터/제너레이터
- 비동기 컨텍스트 관리자
- 스트림 처리 패턴
- 리소스 효율적 관리

<br/>

---

## **주요 팁**

✅ **모범 사례:**<br/>
- **async/await 문법 사용**: 최신 Python 비동기 문법을 활용하여 가독성과 유지보수성 향상
- **적절한 에러 처리 구현**: 모든 비동기 작업에 try/except 블록 활용
- **코루틴 취소 처리 구현**: CancelledError를 적절히 처리하여 리소스 누수 방지
- **동시성 제어 도구 활용**: 세마포어나 락을 활용하여 동시 실행 제한
- **디버깅 로그 추가**: 비동기 작업 추적을 위한 로깅 구현
- **성능 모니터링 구현**: 작업 시간 측정 및 병목 지점 식별
- **메모리 누수 주의**: 미완료 태스크와 이벤트 루프 관리에 주의
- **블로킹 코드 처리**: CPU 집약적 작업은 프로세스 풀로, 블로킹 I/O는 스레드 풀로 이동
- **동기 코드와 통합**: 기존 동기 코드를 비동기 환경에 통합하는 방법 숙지
- **테스트 방법론**: 비동기 코드 테스트를 위한 방법론 적용
- **타임아웃 설정**: 모든 외부 리소스 호출에 타임아웃 설정
- **우아한 종료 처리**: 애플리케이션 종료 시 실행 중인 태스크 정리
- **버전 호환성 주의**: Python 버전별 asyncio API 차이 인지
- **서드파티 라이브러리 활용**: aiohttp, aiofiles 등의 비동기 라이브러리 활용
- **태스크 그룹화**: 관련 태스크 그룹화 및 수명 주기 관리

<br/>

---
