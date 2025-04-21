# Python 비동기 프로그래밍(AsyncIO) 개념 정리

---

## **1️⃣ AsyncIO 기초**

AsyncIO는 파이썬의 비동기 프로그래밍을 위한 라이브러리입니다.

```python
import asyncio

async def hello():
    print('Hello')
    await asyncio.sleep(1)
    print('World')

# 실행
asyncio.run(hello())
```

✅ **특징:**
- 비동기 프로그래밍 지원
- 코루틴 기반 동작
- 단일 스레드에서 동시성 구현

<br/>

---

## **2️⃣ 코루틴과 태스크**

```python
async def task1():
    print('Task 1 시작')
    await asyncio.sleep(2)
    print('Task 1 종료')
    return 'Task 1 결과'

async def task2():
    print('Task 2 시작')
    await asyncio.sleep(1)
    print('Task 2 종료')
    return 'Task 2 결과'

async def main():
    # 동시에 여러 태스크 실행
    results = await asyncio.gather(
        task1(),
        task2()
    )
    print(f'결과: {results}')

asyncio.run(main())
```

✅ **특징:**
- 여러 태스크 동시 실행
- 결과 수집 가능
- 비동기 작업 조율

<br/>

---

## **3️⃣ 이벤트 루프**

```python
async def long_operation():
    print('시작')
    await asyncio.sleep(3)
    print('종료')
    return '완료'

async def main():
    # 이벤트 루프 가져오기
    loop = asyncio.get_running_loop()
    
    # 태스크 생성
    task = loop.create_task(long_operation())
    
    # 다른 작업 수행
    print('다른 작업 수행 중...')
    
    # 태스크 완료 대기
    result = await task
    print(f'결과: {result}')
```

✅ **특징:**
- 이벤트 루프 직접 제어
- 태스크 생성 및 관리
- 비동기 작업 스케줄링

<br/>

---

## **4️⃣ 비동기 컨텍스트 매니저**

```python
class AsyncResource:
    async def __aenter__(self):
        print('리소스 획득')
        await asyncio.sleep(1)
        return self

    async def __aexit__(self, exc_type, exc_val, exc_tb):
        print('리소스 해제')
        await asyncio.sleep(1)

async def use_resource():
    async with AsyncResource() as resource:
        print('리소스 사용 중')
        await asyncio.sleep(1)
```

✅ **특징:**
- 비동기 리소스 관리
- 자동 정리 보장
- 컨텍스트 기반 작업

---

## **5️⃣ 비동기 반복자**

```python
class AsyncCounter:
    def __init__(self, limit):
        self.limit = limit
        self.counter = 0

    def __aiter__(self):
        return self

    async def __anext__(self):
        if self.counter < self.limit:
            self.counter += 1
            await asyncio.sleep(0.1)
            return self.counter
        raise StopAsyncIteration

async def use_counter():
    async for i in AsyncCounter(5):
        print(f'카운트: {i}')
```

✅ **특징:**
- 비동기 반복 지원
- 지연 실행 가능
- 메모리 효율적 처리

<br/>

---

## **6️⃣ 실용적인 예제**

### 비동기 웹 요청
```python
import aiohttp
import asyncio

async def fetch_url(session, url):
    async with session.get(url) as response:
        return await response.text()

async def main():
    urls = [
        'http://example.com',
        'http://example.org',
        'http://example.net'
    ]
    
    async with aiohttp.ClientSession() as session:
        tasks = [fetch_url(session, url) for url in urls]
        results = await asyncio.gather(*tasks)
        
        for url, html in zip(urls, results):
            print(f'{url}: {len(html)} bytes')

asyncio.run(main())
```

### 비동기 데이터베이스 작업
```python
import asyncpg

async def create_table(pool):
    async with pool.acquire() as conn:
        await conn.execute('''
            CREATE TABLE IF NOT EXISTS users (
                id SERIAL PRIMARY KEY,
                name TEXT,
                email TEXT
            )
        ''')

async def insert_user(pool, name, email):
    async with pool.acquire() as conn:
        return await conn.fetchval(
            'INSERT INTO users(name, email) VALUES($1, $2) RETURNING id',
            name, email
        )

async def main():
    # 데이터베이스 연결 풀 생성
    pool = await asyncpg.create_pool(
        user='user',
        password='password',
        database='dbname',
        host='localhost'
    )
    
    await create_table(pool)
    
    # 비동기로 여러 사용자 추가
    users = [
        ('User1', 'user1@example.com'),
        ('User2', 'user2@example.com'),
        ('User3', 'user3@example.com')
    ]
    
    tasks = [insert_user(pool, name, email) for name, email in users]
    user_ids = await asyncio.gather(*tasks)
    print(f'추가된 사용자 ID: {user_ids}')
    
    await pool.close()
```

✅ **주요 팁:**
- I/O 바운드 작업에 적합
- 동기 코드와 혼합 시 주의
- 이벤트 루프 블로킹 피하기
- 적절한 에러 처리 구현
- 비동기 컨텍스트 매니저 활용
- 태스크 취소 처리 구현
- 디버깅 도구 활용

<br/>

---