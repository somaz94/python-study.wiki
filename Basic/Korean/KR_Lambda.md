# Python 람다 함수 개념 정리

---

## **1️⃣ 람다 함수 기초**

람다 함수는 이름 없는 익명 함수이다.

```python
# 기본 문법
# lambda 인자: 표현식

# 일반 함수와 비교
def add(x, y):
    return x + y

# 같은 기능의 람다 함수
add_lambda = lambda x, y: x + y

print(add(3, 4))        # 7
print(add_lambda(3, 4)) # 7
```

✅ **특징:**
- 간단한 문법: 한 줄로 함수 정의 가능
- 익명 함수: 이름 없이 생성 가능
- 단일 표현식: 하나의 표현식만 포함 가능

<br/>

---

## **2️⃣ 람다 함수의 활용**

```python
# sorted()와 함께 사용
pairs = [(1, 'one'), (2, 'two'), (3, 'three')]
sorted(pairs, key=lambda pair: pair[1])
# [(1, 'one'), (3, 'three'), (2, 'two')]

# filter()와 함께 사용
numbers = [1, 2, 3, 4, 5, 6]
evens = list(filter(lambda x: x % 2 == 0, numbers))
# [2, 4, 6]

# map()과 함께 사용
numbers = [1, 2, 3, 4]
squares = list(map(lambda x: x**2, numbers))
# [1, 4, 9, 16]
```

✅ **특징:**
- 정렬 키 함수: 복잡한 정렬 기준 간단히 정의
- 필터링: 조건에 맞는 요소 선택
- 데이터 변환: 각 요소를 변환하여 새 컬렉션 생성

<br/>

---

## **3️⃣ 함수형 프로그래밍**

```python
from functools import reduce

# reduce() 함수와 함께 사용
numbers = [1, 2, 3, 4]
product = reduce(lambda x, y: x * y, numbers)
# 24

# 여러 리스트 처리
list1 = [1, 2, 3]
list2 = [10, 20, 30]
sums = list(map(lambda x, y: x + y, list1, list2))
# [11, 22, 33]
```

✅ **특징:**
- 데이터 축소: 시퀀스를 단일 값으로 집약
- 리스트 조합: 여러 리스트의 대응 요소 처리
- 함수형 스타일: 선언적 프로그래밍 지원

<br/>

---

## **4️⃣ 조건부 표현식**

```python
# 조건부 람다
condition = lambda x: "짝수" if x % 2 == 0 else "홀수"
print(condition(4))  # "짝수"

# 여러 조건
grade = lambda score: "A" if score >= 90 else ("B" if score >= 80 else "C")
print(grade(85))  # "B"
```

✅ **특징:**
- 삼항 연산자: 간결한 조건부 결과
- 다중 조건: 중첩 조건문 지원
- 간단한 분기: 복잡한 if문 대체

<br/>

---

## **5️⃣ 실용적인 예제**

```python
# 딕셔너리 정렬
students = [
    {'name': 'Alice', 'grade': 88},
    {'name': 'Bob', 'grade': 92}
]
sorted_students = sorted(students, key=lambda s: s['grade'])

# 데이터 필터링과 변환
data = [1, -2, 3, -4, 5]
processed = list(map(
    lambda x: x**2,
    filter(lambda x: x > 0, data)
))
# [1, 9, 25]
```

✅ **특징:**
- 데이터 처리: 복잡한 자료구조 쉽게 조작
- 체이닝: 여러 함수 연결하여 파이프라인 구성
- 코드 간소화: 임시 함수 없이 직관적 코드 작성

<br/>

---

## **6️⃣ 람다와 클로저**

람다 함수도 클로저를 형성할 수 있어 외부 스코프 변수를 기억한다.

```python
# 람다에서 외부 변수 접근
def multiplier(factor):
    return lambda x: x * factor

double = multiplier(2)
triple = multiplier(3)

print(double(5))  # 10
print(triple(5))  # 15

# 람다 클로저의 내부 동작
def counter_factory():
    count = 0
    return lambda: (count := count + 1)  # Python 3.8+ 왈러스 연산자

counter = counter_factory()
print(counter())  # 1
print(counter())  # 2
print(counter())  # 3
```

✅ **특징:**
- 상태 유지: 외부 스코프 변수 기억
- 함수 팩토리: 같은 로직, 다른 환경의 함수 생성
- 지연 바인딩: 변수는 함수 호출 시점에 평가

<br/>

---

## **7️⃣ 부분 적용과 커링**

```python
from functools import partial

# 부분 적용 함수
def power(base, exponent):
    return base ** exponent

# 일반 람다로 구현
square = lambda x: power(x, 2)
cube = lambda x: power(x, 3)

# partial로 구현
square_partial = partial(power, exponent=2)
cube_partial = partial(power, exponent=3)

print(square(4))        # 16
print(square_partial(4))  # 16

# 람다와 partial 조합
format_str = lambda template, *args: template.format(*args)
greet = partial(format_str, "Hello, {}!")
print(greet("World"))  # "Hello, World!"

# 커링 직접 구현
def curry(func):
    """다인수 함수를 커링된 함수로 변환"""
    def curried(*args, **kwargs):
        if len(args) + len(kwargs) >= func.__code__.co_argcount:
            return func(*args, **kwargs)
        return lambda *more_args, **more_kwargs: curried(
            *(args + more_args), **{**kwargs, **more_kwargs}
        )
    return curried

@curry
def add3(a, b, c):
    return a + b + c

# 다양한 방식으로 호출 가능
print(add3(1)(2)(3))    # 6
print(add3(1, 2)(3))    # 6
print(add3(1)(2, 3))    # 6
```

✅ **특징:**
- 부분 적용: 함수의 일부 인자를 미리 고정
- 커링: 다중 인자 함수를 단일 인자 함수 체인으로 변환
- 유연한 호출: 다양한 방식으로 함수 호출 가능
- 코드 재사용: 특수 목적 함수 쉽게 생성

<br/>

---

## **8️⃣ 람다와 고차 함수**

고차 함수는 함수를 인자로 받거나 함수를 반환하는 함수이다.

```python
# 함수를 인자로 받는 고차 함수
def apply_operation(x, y, operation):
    return operation(x, y)

add = lambda x, y: x + y
subtract = lambda x, y: x - y

print(apply_operation(5, 3, add))      # 8
print(apply_operation(5, 3, subtract)) # 2
print(apply_operation(5, 3, lambda x, y: x * y))  # 15

# 함수를 반환하는 고차 함수
def create_power_function(exponent):
    return lambda base: base ** exponent

square = create_power_function(2)
cube = create_power_function(3)
print(square(4))  # 16
print(cube(3))    # 27

# 함수 컴포지션(합성)
def compose(f, g):
    return lambda x: f(g(x))

# 예시 함수들
double = lambda x: x * 2
increment = lambda x: x + 1

# 함수 합성: 먼저 increment 적용 후 double 적용
double_then_increment = compose(increment, double)
increment_then_double = compose(double, increment)

print(double_then_increment(5))  # 11 (5*2 + 1)
print(increment_then_double(5))  # 12 ((5+1) * 2)
```

✅ **특징:**
- 함수 인자: 함수를 다른 함수에 전달하여 동작 사용자화
- 함수 반환: 런타임에 함수 생성
- 함수 합성: 여러 함수를 조합하여 새 함수 생성
- 선언적 스타일: 명령형 코드 대신 연산 선언적 표현

<br/>

---

## **9️⃣ 람다의 성능과 최적화**

```python
import timeit
import functools

# 일반 함수와 람다 함수의 성능 비교
def regular_square(x):
    return x ** 2

lambda_square = lambda x: x ** 2

# 성능 측정
reg_time = timeit.timeit('regular_square(10)', globals=locals(), number=1000000)
lambda_time = timeit.timeit('lambda_square(10)', globals=locals(), number=1000000)

print(f"일반 함수: {reg_time:.6f}초")
print(f"람다 함수: {lambda_time:.6f}초")

# 람다 캐싱 최적화
factorial = lambda n: 1 if n <= 1 else n * factorial(n-1)
# 위 람다는 재귀 시 비효율적

# 대안 1: functools.lru_cache 데코레이터
@functools.lru_cache(maxsize=None)
def cached_factorial(n):
    return 1 if n <= 1 else n * cached_factorial(n-1)

# 대안 2: 람다에 캐싱 적용
factorial_cached = lambda n, cache={}: (
    cache[n] if n in cache else
    (cache.update({n: 1}) or 1) if n <= 1 else
    (cache.update({n: n * factorial_cached(n-1, cache)}) or cache[n])
)

# 성능 비교
no_cache_time = timeit.timeit('factorial(10)', globals=locals(), number=10000)
cached_time = timeit.timeit('factorial_cached(10)', globals=locals(), number=10000)
lru_cache_time = timeit.timeit('cached_factorial(10)', globals=locals(), number=10000)

print(f"캐시 없는 람다: {no_cache_time:.6f}초")
print(f"캐시 있는 람다: {cached_time:.6f}초")
print(f"lru_cache 함수: {lru_cache_time:.6f}초")
```

✅ **성능 고려사항:**
- 함수 호출 오버헤드: 람다와 일반 함수 간 차이 미미
- 재사용성: 반복 사용 시 변수에 저장하여 재정의 방지
- 메모이제이션: 반복 계산 시 결과 캐싱
- 컴파일 최적화: CPython에서 람다도 일반 함수와 동일하게 최적화

<br/>

---

## **🔟 함수형 프로그래밍 패턴**

```python
# 데이터 변환 파이프라인
def pipeline(*funcs):
    def pipe(data):
        result = data
        for func in funcs:
            result = func(result)
        return result
    return pipe

# 파이프라인 구성 함수들
sanitize = lambda s: s.strip().lower()
tokenize = lambda s: s.split()
remove_stopwords = lambda words: [w for w in words if w not in ['the', 'a', 'an']]
count_words = lambda words: len(words)

# 파이프라인 생성
process_text = pipeline(
    sanitize,
    tokenize,
    remove_stopwords,
    count_words
)

text = "  The quick brown fox jumps over a lazy dog  "
print(process_text(text))  # 7

# 함수형 에러 처리 - Maybe 모나드 패턴
class Maybe:
    def __init__(self, value):
        self.value = value
    
    def bind(self, func):
        if self.value is None:
            return Maybe(None)
        try:
            return Maybe(func(self.value))
        except Exception:
            return Maybe(None)
    
    def get_or_else(self, default):
        return self.value if self.value is not None else default

# Maybe 모나드 활용
def safe_divide(x, y):
    return x / y if y != 0 else None

# 람다와 함께 사용
result = (Maybe(10)
          .bind(lambda x: safe_divide(x, 2))
          .bind(lambda x: safe_divide(x, 0))  # 에러 발생 지점
          .bind(lambda x: x + 5)
          .get_or_else("나눗셈 에러"))

print(result)  # "나눗셈 에러"

# 불변성과 순수 함수
def update_dict_imperative(d, key, value):
    """명령형 방식 - 원본 변경"""
    d[key] = value
    return d

def update_dict_functional(d, key, value):
    """함수형 방식 - 원본 유지, 새 사본 반환"""
    return {**d, key: value}

original = {'a': 1, 'b': 2}

# 람다로 표현
update_immutable = lambda d, k, v: {**d, k: v}
```

✅ **함수형 패턴 특징:**
- 파이프라인: 함수를 조합하여 데이터 처리 흐름 구성
- 모나드: 연산 체이닝 과정에서 안전한 에러 처리
- 불변성: 원본 데이터 변경 없이 새 데이터 반환
- 선언적 코드: 문제를 '무엇을' 중심으로 기술

<br/>

---

## **1️⃣1️⃣ 람다와 데코레이터**

```python
# 람다를 활용한 간단한 데코레이터
def simple_decorator(func):
    return lambda *args, **kwargs: func(*args, **kwargs)

@simple_decorator
def greet(name):
    return f"Hello, {name}!"

# 람다와 클로저를 활용한 인자 있는 데코레이터
def repeat(times):
    return lambda func: (
        lambda *args, **kwargs: [func(*args, **kwargs) for _ in range(times)]
    )

@repeat(3)
def say_hi(name):
    return f"Hi, {name}!"

print(say_hi("Alice"))  # ["Hi, Alice!", "Hi, Alice!", "Hi, Alice!"]

# 람다로 함수 변환
def transform_function(func, transformer):
    """함수를 변환하는 함수"""
    return lambda *args, **kwargs: transformer(func(*args, **kwargs))

# 예시 변환기
uppercase = lambda s: s.upper()
duplicate = lambda s: s + s

# 함수 변환 적용
greet_upper = transform_function(greet, uppercase)
greet_twice = transform_function(greet, duplicate)

print(greet_upper("World"))  # "HELLO, WORLD!"
print(greet_twice("Python"))  # "Hello, Python!Hello, Python!"
```

✅ **람다와 데코레이터:**
- 간결한 래퍼: 짧은 람다로 함수 래핑
- 함수 변환: 기존 함수의 입출력 변형
- 함수 합성: 여러 동작을 체이닝
- 메타프로그래밍: 런타임에 함수 동작 수정

<br/>

---

## **1️⃣2️⃣ 람다 함수의 제한사항과 대안**

```python
# 제한사항 1: 문서화 부족
documented_add = lambda x, y: x + y  # 문서화 불가능

# 대안: 일반 함수 사용
def add(x, y):
    """두 수를 더합니다."""
    return x + y

# 제한사항 2: 복잡한 로직 표현 어려움
# 람다로 구현하면 가독성 저하
complex_lambda = lambda x: (
    x ** 2 if x > 0
    else -x if x < 0
    else 0
)

# 대안: 일반 함수
def process_value(x):
    """값을 조건에 따라 처리합니다."""
    if x > 0:
        return x ** 2
    elif x < 0:
        return -x
    else:
        return 0

# 제한사항 3: 디버깅 어려움
debug_lambda = lambda x, y: x / y  # 오류 발생 시 추적 어려움

# 대안: 명명된 내부 함수
def create_divider():
    def divide(x, y):
        return x / y
    return divide

divider = create_divider()

# 제한사항 4: 재귀 한계
factorial_lambda = lambda n: 1 if n <= 1 else n * factorial_lambda(n-1)
# 깊은 재귀에서 스택 오버플로우 위험

# 대안: Y-콤비네이터 패턴
Y = lambda f: (lambda x: x(x))(lambda y: f(lambda *args: y(y)(*args)))
factorial_y = Y(lambda f: lambda n: 1 if n <= 1 else n * f(n-1))
```

✅ **제한사항과 대안:**
- 문서화: 복잡한 람다는 별도 문서화하거나 일반 함수 사용
- 디버깅: 오류 추적이 필요한 경우 명명된 함수 사용
- 가독성: 복잡한 로직은 일반 함수로 분리
- 재귀: Python은 꼬리 재귀 최적화를 하지 않으므로 깊은 재귀는 반복문으로 대체
- 유지보수: 재사용되는 복잡한 람다는 일반 함수로 리팩토링

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 간단한 연산에만 사용: 한 줄로 표현 가능한 로직에 적합
- 복잡한 로직은 일반 함수 사용: 가독성과 유지보수성 향상
- 가독성을 고려하여 적절히 사용: 너무 긴 람다는 피하기
- 함수형 프로그래밍 스타일에 유용: map, filter, reduce와 결합
- 과도한 중첩 피하기: 여러 람다의 중첩은 가독성 저하
- 디버깅 고려: 오류 추적이 어려울 수 있음
- 문서화 필요성 검토: 복잡한 람다는 주석 추가
- 성능 영향 고려: 반복 사용되는 람다는 변수에 저장

<br/>

---
