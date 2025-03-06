# 파이썬 코루틴

## 1. 코루틴 기초
코루틴은 진입점이 여러 개인 서브루틴으로, 실행을 일시 중단하고 재개할 수 있습니다.

```python
async def simple_coroutine():
    print('코루틴 시작')
    await asyncio.sleep(1)
    print('코루틴 종료')

# 실행
import asyncio
asyncio.run(simple_coroutine())
```

## 2. yield from과 async/await

```python
# 제너레이터 기반 코루틴 (이전 방식)
def old_style_coroutine():
    yield 'First'
    yield 'Second'
    yield 'Third'

# 현대적인 코루틴
async def modern_coroutine():
    await asyncio.sleep(1)
    return 'Result'

# 코루틴 체이닝
async def chain_coroutines():
    first = await modern_coroutine()
    second = await modern_coroutine()
    return [first, second]
```

## 3. 코루틴 상태와 예외 처리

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
```

## 4. 코루틴 조합하기

```python
async def parallel_operations():
    # 여러 코루틴 동시 실행
    results = await asyncio.gather(
        operation1(),
        operation2(),
        operation3()
    )
    return results

async def sequential_operations():
    # 순차적 실행
    result1 = await operation1()
    result2 = await operation2()
    result3 = await operation3()
    return [result1, result2, result3]
```

## 5. 타임아웃과 취소

```python
async def with_timeout():
    try:
        async with asyncio.timeout(2.0):
            await long_operation()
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
```

## 6. 실용적인 예제

### 비동기 생산자-소비자 패턴
```python
import asyncio
from asyncio import Queue

async def producer(queue):
    for i in range(5):
        await queue.put(f'item-{i}')
        await asyncio.sleep(1)
    await queue.put(None)  # 종료 신호

async def consumer(queue):
    while True:
        item = await queue.get()
        if item is None:
            break
        print(f'처리: {item}')
        queue.task_done()

async def main():
    queue = Queue()
    producer_task = asyncio.create_task(producer(queue))
    consumer_task = asyncio.create_task(consumer(queue))
    await asyncio.gather(producer_task, consumer_task)
```

### 비동기 이벤트 처리
```python
class AsyncEventHandler:
    def __init__(self):
        self.events = {}

    async def register(self, event_type, callback):
        if event_type not in self.events:
            self.events[event_type] = []
        self.events[event_type].append(callback)

    async def emit(self, event_type, data):
        if event_type in self.events:
            await asyncio.gather(
                *(callback(data) for callback in self.events[event_type])
            )

async def example_usage():
    handler = AsyncEventHandler()
    
    async def on_message(data):
        print(f'메시지 수신: {data}')
    
    async def on_error(data):
        print(f'에러 발생: {data}')
    
    await handler.register('message', on_message)
    await handler.register('error', on_error)
    
    await handler.emit('message', 'Hello World')
    await handler.emit('error', 'Connection Lost')
```

## 7. 디버깅과 프로파일링

```python
import logging
import asyncio

logging.basicConfig(level=logging.DEBUG)
logger = logging.getLogger('코루틴')

async def debuggable_coroutine():
    logger.debug('코루틴 시작')
    await asyncio.sleep(1)
    logger.debug('코루틴 종료')

# 성능 측정
async def measure_time(coro):
    start = asyncio.get_event_loop().time()
    await coro
    end = asyncio.get_event_loop().time()
    print(f'실행 시간: {end - start:.2f}초')
```

## 주요 팁
- async/await 문법 사용하기
- 적절한 에러 처리 구현
- 코루틴 취소 처리 구현
- 동시성 제어 도구 활용
- 디버깅 로그 추가
- 성능 모니터링 구현
- 메모리 누수 주의
