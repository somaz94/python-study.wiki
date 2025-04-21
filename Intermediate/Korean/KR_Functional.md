# Python 함수형 프로그래밍 개념 정리

## **1️⃣ 함수형 프로그래밍 기초**

함수형 프로그래밍은 순수 함수를 사용하여 프로그램을 작성하는 패러다임입니다.

```python
# 순수 함수의 예
def add(x, y):
    return x + y

# 순수하지 않은 함수의 예
total = 0
def add_to_total(x):
    global total
    total += x
    return total
```

✅ **특징:**
- 순수 함수
- 부작용 없음
- 참조 투명성

<br/>

---

## **2️⃣ map, filter, reduce**

```python
from functools import reduce

# map: 모든 요소에 함수 적용
numbers = [1, 2, 3, 4, 5]
squares = list(map(lambda x: x**2, numbers))
print(squares)  # [1, 4, 9, 16, 25]

# filter: 조건에 맞는 요소만 선택
evens = list(filter(lambda x: x % 2 == 0, numbers))
print(evens)  # [2, 4]

# reduce: 요소들을 하나로 줄임
product = reduce(lambda x, y: x * y, numbers)
print(product)  # 120
```

✅ **특징:**
- 데이터 변환
- 요소 필터링
- 집계 연산

<br/>

---

## **3️⃣ 고차 함수**

```python
def multiply_by(n):
    def multiplier(x):
        return x * n
    return multiplier

times_two = multiply_by(2)
times_three = multiply_by(3)

print(times_two(5))    # 10
print(times_three(5))  # 15
```

✅ **특징:**
- 함수를 인자로 전달
- 함수를 반환
- 클로저 활용

<br/>

---

## **4️⃣ 불변성**

```python
from typing import NamedTuple

class Point(NamedTuple):
    x: int
    y: int

def move_point(point, dx, dy):
    return Point(point.x + dx, point.y + dy)

p1 = Point(1, 2)
p2 = move_point(p1, 3, 4)  # 새로운 객체 생성
```

✅ **특징:**
- 불변 데이터 구조
- 상태 변경 방지
- 안전한 병렬 처리

<br/>

---

## **5️⃣ 함수 합성**

```python
def compose(f, g):
    return lambda x: f(g(x))

def double(x):
    return x * 2

def increment(x):
    return x + 1

# 함수 합성
double_then_increment = compose(increment, double)
increment_then_double = compose(double, increment)

print(double_then_increment(3))  # 7
print(increment_then_double(3))  # 8
```

✅ **특징:**
- 함수 조합
- 코드 재사용
- 모듈화

<br/>

---

## **6️⃣ 실용적인 예제**

```python
def pipeline(*funcs):
    def wrapper(x):
        result = x
        for f in funcs:
            result = f(result)
        return result
    return wrapper

# 데이터 처리 함수들
clean = lambda x: x.strip().lower()
split_words = lambda x: x.split()
count_words = lambda x: len(x)

# 파이프라인 생성
word_counter = pipeline(clean, split_words, count_words)

text = "  Hello World  "
print(word_counter(text))  # 2
```

✅ **특징:**
- 파이프라인 패턴
- 함수 체이닝
- 데이터 처리 자동화

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 순수 함수 사용하기
- 상태 변경 피하기
- 함수를 일급 객체로 다루기
- 고차 함수 활용하기
- 불변성 유지하기
- 부작용 최소화하기
- 재귀 활용하기
- 합성 함수 활용하기
