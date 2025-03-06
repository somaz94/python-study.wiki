# 파이썬 성능 프로파일링

## 1. cProfile 사용하기
내장된 cProfile을 사용한 기본적인 프로파일링입니다.

```python
import cProfile
import pstats

def fibonacci(n):
    if n < 2:
        return n
    return fibonacci(n-1) + fibonacci(n-2)

# 프로파일링 실행
profiler = cProfile.Profile()
profiler.enable()

# 테스트할 코드
result = fibonacci(30)

profiler.disable()
stats = pstats.Stats(profiler).sort_stats('cumulative')
stats.print_stats()

# 결과를 파일로 저장
stats.dump_stats('profile.stats')
```

## 2. line_profiler 사용하기

```python
from line_profiler import LineProfiler

@profile
def process_data(data):
    result = []
    for item in data:
        # 데이터 처리
        processed = item * 2
        result.append(processed)
    
    # 결과 정렬
    result.sort()
    return result

# 프로파일러 설정
profiler = LineProfiler()
profiler.add_function(process_data)

# 프로파일링 실행
data = list(range(10000))
profiler.run('process_data(data)')

# 결과 출력
profiler.print_stats()
```

## 3. memory_profiler 사용하기

```python
from memory_profiler import profile

@profile
def memory_heavy_function():
    # 큰 리스트 생성
    big_list = [i for i in range(1000000)]
    
    # 딕셔너리 생성
    big_dict = {i: str(i) for i in range(100000)}
    
    # 문자열 조작
    text = "hello" * 100000
    
    return len(big_list), len(big_dict), len(text)

# 실행
if __name__ == '__main__':
    memory_heavy_function()

"""
실행 방법:
python -m memory_profiler script.py
"""
```

## 4. timeit을 사용한 코드 실행 시간 측정

```python
import timeit

# 단순한 코드 조각 측정
code_snippet = """
def test_function():
    return sum(range(1000))
test_function()
"""

result = timeit.timeit(code_snippet, number=10000)
print(f"실행 시간: {result} 초")

# 함수 실행 시간 측정
def complex_calculation():
    return sum(i * i for i in range(1000))

timer = timeit.Timer(complex_calculation)
result = timer.repeat(repeat=3, number=1000)
print(f"평균 실행 시간: {sum(result)/len(result)} 초")
```

## 5. 프로파일링 데코레이터

```python
import time
import functools
from typing import Callable
import cProfile
import io
import pstats

def profile_decorator(func: Callable) -> Callable:
    @functools.wraps(func)
    def wrapper(*args, **kwargs):
        profile = cProfile.Profile()
        profile.enable()
        
        result = func(*args, **kwargs)
        
        profile.disable()
        s = io.StringIO()
        stats = pstats.Stats(profile, stream=s).sort_stats('cumulative')
        stats.print_stats()
        
        print(s.getvalue())
        return result
    
    return wrapper

def time_decorator(func: Callable) -> Callable:
    @functools.wraps(func)
    def wrapper(*args, **kwargs):
        start_time = time.time()
        result = func(*args, **kwargs)
        end_time = time.time()
        
        print(f"{func.__name__} 실행 시간: {end_time - start_time:.4f} 초")
        return result
    
    return wrapper
```

## 6. 실용적인 예제

### 웹 애플리케이션 프로파일링
```python
from flask import Flask, request
import cProfile
import pstats
import io

app = Flask(__name__)

def profile_request(func):
    def wrapper(*args, **kwargs):
        profile = cProfile.Profile()
        profile.enable()
        
        result = func(*args, **kwargs)
        
        profile.disable()
        s = io.StringIO()
        stats = pstats.Stats(profile, stream=s).sort_stats('cumulative')
        stats.print_stats()
        
        # 프로파일링 결과 로깅
        app.logger.debug(f"Profile for {func.__name__}:\n{s.getvalue()}")
        return result
    
    return wrapper

@app.route('/api/process')
@profile_request
def process_request():
    # 복잡한 처리 로직
    result = complex_processing()
    return {'result': result}
```

### 데이터베이스 쿼리 프로파일링
```python
import time
from functools import wraps
from sqlalchemy import event
from sqlalchemy.engine import Engine

class QueryProfiler:
    def __init__(self):
        self.queries = []
    
    def start_query(self, conn, cursor, statement, parameters, context, executemany):
        conn.info.setdefault('query_start_time', []).append(time.time())
    
    def stop_query(self, conn, cursor, statement, parameters, context, executemany):
        total = time.time() - conn.info['query_start_time'].pop()
        self.queries.append({
            'statement': statement,
            'parameters': parameters,
            'total_time': total
        })
    
    def print_stats(self):
        for idx, query in enumerate(self.queries, 1):
            print(f"\nQuery #{idx}")
            print(f"Time: {query['total_time']:.4f} seconds")
            print(f"Statement: {query['statement']}")
            print(f"Parameters: {query['parameters']}")

# 사용 예제
profiler = QueryProfiler()
event.listen(Engine, 'before_cursor_execute', profiler.start_query)
event.listen(Engine, 'after_cursor_execute', profiler.stop_query)
```

### 알고리즘 성능 분석
```python
import cProfile
import pstats
from typing import List
import random

class AlgorithmProfiler:
    def __init__(self, func):
        self.func = func
        self.profiler = cProfile.Profile()
    
    def profile_with_input(self, input_data):
        self.profiler.enable()
        result = self.func(input_data)
        self.profiler.disable()
        
        stats = pstats.Stats(self.profiler)
        stats.sort_stats('cumulative')
        stats.print_stats()
        
        return result
    
    def compare_implementations(self, implementations: List[callable], input_data):
        results = []
        for impl in implementations:
            profiler = cProfile.Profile()
            profiler.enable()
            result = impl(input_data)
            profiler.disable()
            
            stats = pstats.Stats(profiler)
            total_time = stats.total_tt
            results.append((impl.__name__, total_time, result))
        
        return results

# 사용 예제
def bubble_sort(arr):
    n = len(arr)
    for i in range(n):
        for j in range(0, n-i-1):
            if arr[j] > arr[j+1]:
                arr[j], arr[j+1] = arr[j+1], arr[j]
    return arr

def quick_sort(arr):
    if len(arr) <= 1:
        return arr
    pivot = arr[len(arr) // 2]
    left = [x for x in arr if x < pivot]
    middle = [x for x in arr if x == pivot]
    right = [x for x in arr if x > pivot]
    return quick_sort(left) + middle + quick_sort(right)

# 성능 비교
profiler = AlgorithmProfiler(None)
data = [random.randint(0, 1000) for _ in range(1000)]
results = profiler.compare_implementations(
    [bubble_sort, quick_sort],
    data.copy()
)

for name, time, _ in results:
    print(f"{name}: {time:.4f} seconds")
```

## 7. 주요 팁
- 병목 지점 식별
- 메모리 사용량 모니터링
- 적절한 프로파일링 도구 선택
- 프로파일링 오버헤드 고려
- 실제 환경과 유사한 조건에서 테스트
- 정기적인 프로파일링 수행
- 결과 분석 및 최적화
- 성능 지표 설정
