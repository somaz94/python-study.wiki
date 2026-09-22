# Python 연산자(Operator) 개념 정리

---

## **1️⃣ 산술 연산자**

기본적인 수학 연산을 수행하는 연산자이다.

```python
# 기본 산술 연산자
x = 10
y = 3

print(x + y)    # 13  (덧셈)
print(x - y)    # 7   (뺄셈)
print(x * y)    # 30  (곱셈)
print(x / y)    # 3.333... (나눗셈)
print(x // y)   # 3   (몫)
print(x % y)    # 1   (나머지)
print(x ** y)   # 1000 (거듭제곱)
```

✅ **특징:**
- 기본적인 수학 연산 지원
- 나눗셈 결과는 항상 float
- 정수 나눗셈은 // 연산자 사용

<br/>

---

## **2️⃣ 비교 연산자**

두 값을 비교하여 True/False를 반환한다.

```python
x = 5
y = 3

print(x == y)   # False (같음)
print(x != y)   # True  (다름)
print(x > y)    # True  (크다)
print(x < y)    # False (작다)
print(x >= y)   # True  (크거나 같다)
print(x <= y)   # False (작거나 같다)
```

✅ **특징:**
- 비교 결과는 항상 불리언
- `==`, `!=`는 모든 데이터 타입에 사용 가능하지만, `<`, `>` 등 크기 비교는 비교 가능한 타입끼리만 가능
- 체인 비교 가능 (예: a < b < c)

<br/>

---

## **3️⃣ 논리 연산자**

불리언 값들을 조합하는 연산자이다.

```python
x = True
y = False

print(x and y)  # False (논리곱)
print(x or y)   # True  (논리합)
print(not x)    # False (논리부정)
```

✅ **특징:**
- and, or, not 키워드 사용
- 단락 평가(short-circuit) 지원
- 불리언이 아닌 값도 평가 가능

<br/>

---

## **4️⃣ 할당 연산자**

변수에 값을 할당하는 연산자이다.

```python
x = 10          # 기본 할당
x += 5          # x = x + 5
x -= 3          # x = x - 3
x *= 2          # x = x * 2
x /= 4          # x = x / 4
x //= 2         # x = x // 2
x %= 3          # x = x % 3
x **= 2         # x = x ** 2
```

✅ **특징:**
- 복합 할당 연산자 지원
- 모든 산술 연산자와 결합 가능
- 연산과 할당을 동시에 수행

<br/>

---

## **5️⃣ 비트 연산자**

비트 단위의 연산을 수행한다.

```python
x = 60  # 0011 1100
y = 13  # 0000 1101

print(x & y)    # 12  (AND)
print(x | y)    # 61  (OR)
print(x ^ y)    # 49  (XOR)
print(~x)       # -61 (NOT)
print(x << 2)   # 240 (왼쪽 시프트)
print(x >> 2)   # 15  (오른쪽 시프트)
```

✅ **특징:**
- 정수형에 대해 비트 단위 연산
- 비트 시프트 연산 지원
- 2진수 처리에 유용

<br/>

---

## **6️⃣ 멤버십 연산자**

시퀀스 내의 포함 여부를 확인한다.

```python
lst = [1, 2, 3, 4, 5]

print(3 in lst)     # True
print(6 not in lst) # True
```

✅ **특징:**
- in과 not in 연산자 제공
- 리스트, 튜플, 문자열 등에 사용
- 딕셔너리는 키 검색에 사용

<br/>

---

## **7️⃣ 아이덴티티 연산자**

객체의 동일성을 확인한다.

```python
a = [1, 2, 3]
b = [1, 2, 3]
c = a

print(a is c)     # True (같은 객체)
print(a is b)     # False (다른 객체)
print(a is not b) # True (다른 객체)

# 주의: == vs is
print(a == b)     # True (값이 같음)
print(a is b)     # False (다른 객체)
```

✅ **특징:**
- is와 is not 연산자 제공
- 객체의 ID를 비교
- == 연산자와의 차이 이해 필요
- None 체크에 자주 사용 (x is None)

<br/>

---

## **8️⃣ 연산자 우선순위**

```python
# 우선순위 예시
result = 2 + 3 * 4  # 14 (곱셈 먼저)
```

✅ **우선순위 순서:**
1. ** (거듭제곱)
2. +x, -x (단항 연산자)
3. *, /, //, % (곱셈, 나눗셈)
4. +, - (덧셈, 뺄셈)
5. <<, >> (비트 시프트)
6. & (비트 AND)
7. ^ (비트 XOR)
8. | (비트 OR)
9. 비교 연산자 (<, >, <=, >=, ==, !=)
10. is, is not, in, not in (아이덴티티, 멤버십 — 9번 비교 연산자와 같은 우선순위)
11. not (논리 NOT)
12. and (논리 AND)
13. or (논리 OR)

<br/>

---

## **9️⃣ 단락 평가(Short-circuit Evaluation)**

논리 연산자의 중요한 특성인 단락 평가에 대해 자세히 알아보자.

```python
# and 연산자의 단락 평가
x = False
y = print("y가 평가됨") or True  # y가 평가됨

result = x and y  # y는 평가되지 않음
print(result)     # False

# or 연산자의 단락 평가
x = True
y = print("y가 평가됨") or True  # y가 평가되지 않음

result = x or y   # y는 평가되지 않음
print(result)     # True

# 실용적인 활용
def get_user():
    print("사용자 정보 가져오기")
    return {"name": "홍길동"}

# 기존 사용자가 있으면 가져오고, 없으면 새로 생성
user = existing_user or get_user()

# 안전한 속성 접근
name = user and user.get('name')

# 기본값 설정
default_config = {"timeout": 30, "retries": 3}
config = user_config or default_config
```

✅ **단락 평가의 특징:**
- `and` 연산자: 첫 번째 값이 거짓이면 두 번째 값은 평가하지 않음
- `or` 연산자: 첫 번째 값이 참이면 두 번째 값은 평가하지 않음
- 효율성 향상 및 오류 방지에 유용
- 조건부 실행, 기본값 설정 등에 활용

<br/>

---

## **🔟 연산자 오버로딩**

파이썬은 클래스에서 연산자의 동작을 재정의할 수 있다.

```python
class Vector:
    def __init__(self, x, y):
        self.x = x
        self.y = y
    
    # + 연산자 오버로딩
    def __add__(self, other):
        return Vector(self.x + other.x, self.y + other.y)
    
    # - 연산자 오버로딩
    def __sub__(self, other):
        return Vector(self.x - other.x, self.y - other.y)
    
    # * 연산자 오버로딩 (스칼라 곱)
    def __mul__(self, scalar):
        return Vector(self.x * scalar, self.y * scalar)
    
    # == 연산자 오버로딩
    def __eq__(self, other):
        return self.x == other.x and self.y == other.y
    
    # 문자열 표현
    def __str__(self):
        return f"Vector({self.x}, {self.y})"

# 사용 예시
v1 = Vector(1, 2)
v2 = Vector(3, 4)

v3 = v1 + v2       # Vector(4, 6)
v4 = v1 - v2       # Vector(-2, -2)
v5 = v1 * 3        # Vector(3, 6)

print(v3)
print(v4)
print(v5)
print(v1 == Vector(1, 2))  # True
```

✅ **주요 특수 메서드:**
- `__add__`: + 연산자
- `__sub__`: - 연산자
- `__mul__`: * 연산자
- `__truediv__`: / 연산자
- `__floordiv__`: // 연산자
- `__mod__`: % 연산자
- `__pow__`: ** 연산자
- `__eq__`: == 연산자
- `__lt__`: < 연산자
- `__le__`: <= 연산자
- `__gt__`: > 연산자
- `__ge__`: >= 연산자

<br/>

---

## **1️⃣1️⃣ 특수 연산자와 표현식**

### 1. 삼항 연산자(Ternary Operator)

```python
# 조건에 따라 다른 값 할당
x = 10
result = "짝수" if x % 2 == 0 else "홀수"
print(result)  # 짝수

# 중첩 삼항 연산자
score = 85
grade = "A" if score >= 90 else "B" if score >= 80 else "C" if score >= 70 else "D"
print(grade)  # B
```

<br/>

### 2. 연산자를 활용한 언패킹(Unpacking)

```python
# 리스트 풀기
a, b, c = [1, 2, 3]
print(a, b, c)  # 1 2 3

# 나머지 요소 모으기 (Python 3.x)
first, *middle, last = [1, 2, 3, 4, 5]
print(first)   # 1
print(middle)  # [2, 3, 4]
print(last)    # 5

# 딕셔너리 풀기
person = {'name': '홍길동', 'age': 30}
print("{name}님은 {age}세입니다.".format(**person))  # 홍길동님은 30세입니다.
```

<br/>

### 3. 왈러스 연산자(Walrus Operator) - Python 3.8+

```python
# 기존 방식
numbers = [1, 2, 3, 4, 5]
filtered = []
for num in numbers:
    squared = num ** 2
    if squared > 10:
        filtered.append(squared)
print(filtered)  # [16, 25]

# 월즈 연산자 사용 (Python 3.8+)
numbers = [1, 2, 3, 4, 5]
filtered = [squared for num in numbers if (squared := num ** 2) > 10]
print(filtered)  # [16, 25]

# while 루프에서 활용
while (line := input("입력하세요 (종료하려면 'q'): ")) != 'q':
    print(f"입력값: {line}")
```

<br/>

---

## **1️⃣2️⃣ 연산자 활용 고급 예제**

### 1. 비트 연산자 활용

```python
# 비트 플래그 사용
READ = 1      # 0001
WRITE = 2     # 0010
EXECUTE = 4   # 0100
DELETE = 8    # 1000

# 권한 부여
permission = READ | WRITE  # 0011 (3)

# 권한 확인
has_read = permission & READ  # 0001 (1) - 있음
has_execute = permission & EXECUTE  # 0000 (0) - 없음

print(f"Read 권한: {bool(has_read)}")  # True
print(f"Execute 권한: {bool(has_execute)}")  # False

# 권한 추가
permission |= EXECUTE  # 0111 (7)
print(f"Execute 권한 추가 후: {bin(permission)}")  # 0b111

# 권한 제거
permission &= ~DELETE  # 0111 & ~1000 = 0111 (7)
print(f"Delete 권한 제거 확인: {bin(permission)}")  # 0b111

# 특정 비트만 토글(변경)
permission ^= WRITE  # 0111 ^ 0010 = 0101 (5)
print(f"Write 권한 토글 후: {bin(permission)}")  # 0b101
```

<br/>

### 2. 함수형 프로그래밍 스타일 연산자

```python
from functools import reduce
from operator import add, mul, itemgetter, attrgetter

# 리스트 합계 계산
numbers = [1, 2, 3, 4, 5]
sum_result = reduce(add, numbers)
print(f"합계: {sum_result}")  # 15

# 리스트 곱 계산
product_result = reduce(mul, numbers, 1)
print(f"곱: {product_result}")  # 120

# 객체 리스트 정렬
people = [
    {'name': '홍길동', 'age': 20},
    {'name': '김철수', 'age': 35},
    {'name': '이영희', 'age': 25}
]

# 나이순 정렬
age_sorted = sorted(people, key=itemgetter('age'))
print("나이순 정렬:", [p['name'] for p in age_sorted])  # ['홍길동', '이영희', '김철수']

# 이름순 정렬
name_sorted = sorted(people, key=itemgetter('name'))
print("이름순 정렬:", [p['name'] for p in name_sorted])  # ['김철수', '이영희', '홍길동']

# 클래스 속성으로 정렬
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age
    
    def __repr__(self):
        return f"Person('{self.name}', {self.age})"

people_objs = [
    Person('홍길동', 20),
    Person('김철수', 35),
    Person('이영희', 25)
]

age_sorted_objs = sorted(people_objs, key=attrgetter('age'))
print("나이순 정렬(객체):", age_sorted_objs)
```

<br/>

### 3. 컨텍스트 관리자와 연산자

```python
# with 문은 내부적으로 __enter__와 __exit__ 연산자를 사용

class Timer:
    def __enter__(self):
        import time
        self.start = time.time()
        return self
    
    def __exit__(self, exc_type, exc_val, exc_tb):
        import time
        self.end = time.time()
        self.interval = self.end - self.start
        print(f"실행 시간: {self.interval:.6f}초")
        return False  # 예외 전파
    
# 사용 예시
with Timer() as timer:
    # 시간 측정할 코드
    total = sum(range(1000000))
```

<br/>

---
