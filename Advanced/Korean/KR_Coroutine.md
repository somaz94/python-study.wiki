### 📌 Python 코루틴 개념 정리

---

## **1️⃣ 코루틴 기초**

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

✅ **특징:**
- 비동기 실행
- 실행 중단/재개
- 이벤트 루프 기반

<br/>

---

## **2️⃣ yield from과 async/await**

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

✅ **특징:**
- 현대적 문법 지원
- 코루틴 체이닝
- 가독성 향상

---

## **3️⃣ 코루틴 상태와 예외 처리**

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

✅ **특징:**
- 예외 처리
- 정리 작업
- 상태 관리

---

## **4️⃣ 코루틴 조합하기**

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

✅ **특징:**
- 병렬 실행
- 순차 실행
- 결과 수집

---

## **5️⃣ 타임아웃과 취소**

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

✅ **특징:**
- 타임아웃 처리
- 작업 취소
- 리소스 관리

---

## **주요 팁**
✅ **모범 사례:**
- async/await 문법 사용
- 적절한 에러 처리 구현
- 코루틴 취소 처리 구현
- 동시성 제어 도구 활용
- 디버깅 로그 추가
- 성능 모니터링 구현
- 메모리 누수 주의
