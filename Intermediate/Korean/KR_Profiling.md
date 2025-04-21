# Python 성능 프로파일링

---

## **1️⃣ cProfile 사용하기**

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

✅ **특징:**
- 함수 호출 추적
- 실행 시간 측정
- 결과 저장

<br/>

---

## **2️⃣ line_profiler 사용하기**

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

✅ **특징:**
- 라인별 분석
- 시간 측정
- 상세 정보

<br/>

---

## **3️⃣ memory_profiler 사용하기**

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
```

✅ **특징:**
- 메모리 사용량 추적
- 라인별 분석
- 메모리 누수 탐지

<br/>

---

## **4️⃣ timeit을 사용한 코드 실행 시간 측정**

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

✅ **특징:**
- 코드 실행 시간 측정
- 반복 실행
- 통계 정보

<br/>

---

## **5️⃣ 프로파일링 데코레이터**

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
```

✅ **특징:**
- 데코레이터 패턴
- 자동화된 프로파일링
- 유연한 적용

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 적절한 도구 선택
- 병목 지점 식별
- 메모리 누수 감지
- 성능 최적화
- 프로파일링 자동화
- 결과 분석 방법
- 정기적인 모니터링
- 최적화 전략 수립

<br/>

---