# 파이썬 성능 최적화

## 1. 코드 최적화 기본

```python
from typing import List, Dict
import time
from functools import lru_cache

# 1. 리스트 컴프리헨션 사용
# 비효율적
numbers = []
for i in range(1000):
    if i % 2 == 0:
        numbers.append(i)

# 최적화
numbers = [i for i in range(1000) if i % 2 == 0]

# 2. 제너레이터 사용
def number_generator(n: int):
    for i in range(n):
        yield i

# 3. 캐싱 사용
@lru_cache(maxsize=128)
def fibonacci(n: int) -> int:
    if n < 2:
        return n
    return fibonacci(n-1) + fibonacci(n-2)
```

## 2. 데이터 구조 최적화

```python
from collections import defaultdict, Counter, deque
import array

# 1. 적절한 자료구조 선택
# 리스트 대신 세트 사용 (검색 최적화)
numbers_list = [1, 2, 3, 4, 5]
numbers_set = set(numbers_list)  # O(1) 검색

# 2. defaultdict 사용
# 비효율적
word_count = {}
words = ["apple", "banana", "apple", "cherry"]
for word in words:
    if word not in word_count:
        word_count[word] = 0
    word_count[word] += 1

# 최적화
word_count = defaultdict(int)
for word in words:
    word_count[word] += 1

# 3. array 모듈 사용 (메모리 최적화)
numbers = array.array('i', [1, 2, 3, 4, 5])
```

## 3. 알고리즘 최적화

```python
from typing import List, Set
import heapq

# 1. 이진 검색 구현
def binary_search(arr: List[int], target: int) -> int:
    left, right = 0, len(arr) - 1
    
    while left <= right:
        mid = (left + right) // 2
        if arr[mid] == target:
            return mid
        elif arr[mid] < target:
            left = mid + 1
        else:
            right = mid - 1
    
    return -1

# 2. 동적 프로그래밍
def knapsack(values: List[int], weights: List[int], capacity: int) -> int:
    n = len(values)
    dp = [[0] * (capacity + 1) for _ in range(n + 1)]
    
    for i in range(1, n + 1):
        for w in range(capacity + 1):
            if weights[i-1] <= w:
                dp[i][w] = max(
                    dp[i-1][w],
                    dp[i-1][w-weights[i-1]] + values[i-1]
                )
            else:
                dp[i][w] = dp[i-1][w]
    
    return dp[n][capacity]
```

## 4. 병렬 처리와 비동기 처리

```python
import asyncio
from concurrent.futures import ProcessPoolExecutor, ThreadPoolExecutor
from typing import List, Callable
import multiprocessing

# 1. 멀티프로세싱
def process_chunk(chunk: List[int]) -> int:
    return sum(x * x for x in chunk)

def parallel_processing(data: List[int], num_processes: int = None) -> int:
    if num_processes is None:
        num_processes = multiprocessing.cpu_count()
    
    chunk_size = len(data) // num_processes
    chunks = [data[i:i + chunk_size] for i in range(0, len(data), chunk_size)]
    
    with ProcessPoolExecutor(max_workers=num_processes) as executor:
        results = executor.map(process_chunk, chunks)
    
    return sum(results)

# 2. 비동기 처리
async def async_task(data: int) -> int:
    await asyncio.sleep(0.1)  # I/O 작업 시뮬레이션
    return data * 2

async def process_data_async(data: List[int]) -> List[int]:
    tasks = [async_task(x) for x in data]
    return await asyncio.gather(*tasks)
```

## 5. 메모리 최적화

```python
from typing import Iterator, Generator
import gc

# 1. 제너레이터를 사용한 메모리 최적화
def read_large_file(file_path: str) -> Generator[str, None, None]:
    with open(file_path, 'r') as f:
        for line in f:
            yield line.strip()

# 2. 슬라이싱 대신 이터레이터 사용
def process_data_iterator(data: Iterator) -> Iterator:
    return (x * 2 for x in data)

# 3. 메모리 누수 방지
class ResourceManager:
    def __init__(self):
        self.resources = []
    
    def add_resource(self, resource):
        self.resources.append(resource)
    
    def cleanup(self):
        for resource in self.resources:
            resource.close()
        self.resources.clear()
        gc.collect()  # 가비지 컬렉션 강제 실행
```

## 6. 실용적인 예제

### 데이터베이스 최적화
```python
from sqlalchemy import create_engine, text
from typing import List, Dict

class DatabaseOptimizer:
    def __init__(self, connection_string: str):
        self.engine = create_engine(connection_string)
    
    def bulk_insert(self, table: str, data: List[Dict]):
        # 배치 처리로 최적화
        batch_size = 1000
        for i in range(0, len(data), batch_size):
            batch = data[i:i + batch_size]
            with self.engine.begin() as conn:
                conn.execute(
                    text(f"INSERT INTO {table} (col1, col2) VALUES (:col1, :col2)"),
                    batch
                )
    
    def optimize_query(self, query: str) -> str:
        # 쿼리 최적화 로직
        # 예: EXPLAIN ANALYZE 사용
        with self.engine.connect() as conn:
            result = conn.execute(text(f"EXPLAIN ANALYZE {query}"))
            return result.fetchall()
```

### 캐시 최적화
```python
from functools import lru_cache
import time
from typing import Any, Callable

class CacheManager:
    def __init__(self):
        self.cache = {}
        self.ttl = {}
    
    def get(self, key: str) -> Any:
        if key in self.cache:
            if time.time() < self.ttl.get(key, 0):
                return self.cache[key]
            else:
                del self.cache[key]
                del self.ttl[key]
        return None
    
    def set(self, key: str, value: Any, ttl_seconds: int = 300):
        self.cache[key] = value
        self.ttl[key] = time.time() + ttl_seconds
    
    def clear_expired(self):
        current_time = time.time()
        expired_keys = [
            k for k, v in self.ttl.items() 
            if current_time > v
        ]
        for k in expired_keys:
            del self.cache[k]
            del self.ttl[k]

def cached_function(ttl_seconds: int = 300) -> Callable:
    def decorator(func: Callable) -> Callable:
        cache = CacheManager()
        
        def wrapper(*args, **kwargs):
            key = str(args) + str(kwargs)
            result = cache.get(key)
            if result is None:
                result = func(*args, **kwargs)
                cache.set(key, result, ttl_seconds)
            return result
        
        return wrapper
    return decorator
```

## 7. 주요 팁
- 프로파일링 도구 활용
- 병목 지점 식별
- 적절한 자료구조 선택
- 알고리즘 복잡도 고려
- 캐시 전략 수립
- 메모리 사용량 모니터링
- 비동기 처리 활용
- 데이터베이스 최적화
- 코드 리팩토링
- 성능 테스트 자동화
