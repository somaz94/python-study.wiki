# Python 불리언(Bool) 자료형 개념 정리

---

## **1️⃣ 불리언(Bool) 자료형이란?**

불리언 자료형은 참(True)과 거짓(False) 두 가지 값만 가질 수 있는 자료형이다. 조건문이나 논리 연산에서 주로 사용된다.

```python
# 불 자료형 생성
is_true = True
is_false = False

# type 확인
print(type(is_true))    # <class 'bool'>
print(type(is_false))   # <class 'bool'>

# 비교 연산의 결과
print(1 == 1)          # True
print(2 < 1)           # False
print(1 != 2)          # True
```

<br/>

✅ **주의사항:** 
- True, False는 첫 글자를 반드시 대문자로 작성
- true, false (소문자)는 사용할 수 없음
- 예약어이므로 변수명으로 사용 불가

<br/>

### 불리언 자료형의 내부 구현

Python에서 bool 타입은 int의 하위 클래스로 구현된다. True는 1, False는 0에 대응된다.

```python
# bool은 int의 하위 클래스
print(issubclass(bool, int))  # True

# 산술 연산에서 True는 1, False는 0
print(True + True)      # 2
print(True * 8)         # 8
print(False + 5)        # 5
print(True - False)     # 1

# 정수로 변환
print(int(True))        # 1
print(int(False))       # 0
```

<br/>

---

## **2️⃣ 자료형의 참/거짓**

파이썬의 모든 객체는 참 또는 거짓의 불리언 값을 가진다.

```python
# 참으로 평가되는 값들
print(bool("python"))     # True (비어있지 않은 문자열)
print(bool([1, 2, 3]))    # True (비어있지 않은 리스트)
print(bool({'a': 1}))     # True (비어있지 않은 딕셔너리)
print(bool(1))            # True (0이 아닌 숫자)

# 거짓으로 평가되는 값들
print(bool(""))           # False (빈 문자열)
print(bool([]))           # False (빈 리스트)
print(bool({}))           # False (빈 딕셔너리)
print(bool(0))            # False (0)
print(bool(None))         # False (None)
print(bool(0.0))          # False (0.0)
print(bool(set()))        # False (빈 집합)
```

<br/>

✅ **거짓으로 취급되는 것들:**
- 빈 문자열: `""`
- 빈 리스트: `[]`
- 빈 튜플: `()`
- 빈 딕셔너리: `{}`
- 빈 집합: `set()`
- 숫자 0 (정수, 실수 모두)
- None
- False

<br/>

### 불리언 컨텍스트에서 객체 사용하기

`__bool__` 또는 `__len__` 메서드를 구현하여 커스텀 클래스의 불리언 평가를 정의할 수 있다.

```python
class MyClass:
    def __init__(self, value):
        self.value = value
    
    def __bool__(self):
        return self.value > 0

# 부울 평가
obj_true = MyClass(10)
obj_false = MyClass(-5)

print(bool(obj_true))   # True
print(bool(obj_false))  # False

# 조건문에서 사용
if obj_true:
    print("obj_true는 참으로 평가됩니다")
```

<br/>

---

## **3️⃣ 불리언 연산**

```python
# 논리 연산자
x = True
y = False

print(x and y)          # False
print(x or y)           # True
print(not x)            # False

# bool() 함수 사용
print(bool(1))          # True
print(bool(""))         # False
print(bool([1, 2]))     # True
```

<br/>

✅ **논리 연산자:**
- `and`: 두 조건이 모두 참일 때만 참
- `or`: 두 조건 중 하나라도 참이면 참
- `not`: 조건의 반대

<br/>

### 단락 평가(Short-circuit Evaluation)

Python의 논리 연산자는 단락 평가를 사용하여 필요한 만큼만 평가한다.

```python
# and 연산자: 첫 번째 피연산자가 False면 두 번째는 평가하지 않음
result = False and print("이 부분은 실행되지 않음")  # 아무것도 출력되지 않음

# or 연산자: 첫 번째 피연산자가 True면 두 번째는 평가하지 않음
result = True or print("이 부분은 실행되지 않음")  # 아무것도 출력되지 않음

# 단락 평가 활용
def get_user():
    print("사용자 정보 가져오기")
    return None

# user가 None이면 get_user()는 호출되지 않음
user = {"name": "John"} or get_user()  # get_user()는 실행되지 않음

# 기본값 설정에 활용
config = user_config or default_config

# None 체크에 활용
result = value and value.do_something()  # value가 None이면 do_something() 호출 안함
```

<br/>

### 논리 연산자 우선순위

논리 연산자의 우선순위는 `not` > `and` > `or` 순이다.

```python
# 우선순위 예제
print(True or False and False)  # True (and가 or보다 우선)
print((True or False) and False)  # False (괄호 사용 시 우선순위 변경)
print(not True or False)  # False (not이 가장 높은 우선순위)
print(not (True or False))  # False
```

<br/>

### 비교 연산자

비교 연산자는 두 값을 비교하여 불리언 값을 반환한다.

```python
# 기본 비교 연산자
a, b = 10, 5
print(a == b)   # False - 같음
print(a != b)   # True - 같지 않음
print(a > b)    # True - 크다
print(a < b)    # False - 작다
print(a >= b)   # True - 크거나 같다
print(a <= b)   # False - 작거나 같다

# 객체 비교
x = [1, 2, 3]
y = [1, 2, 3]
z = x

print(x == y)   # True - 값이 같음
print(x is y)   # False - 서로 다른 객체
print(x is z)   # True - 같은 객체

# 값 범위 검사
a = 5
print(1 < a < 10)  # True - 연속 비교 가능
print(10 > a > 1)  # True - 양쪽 모두 만족해야 함
```

<br/>

### any() 와 all() 함수

iterable 객체의 요소들에 대해 불리언 평가를 수행하는 내장 함수이다.

```python
# any(): 하나라도 참이면 True 반환
print(any([False, False, True]))  # True
print(any([]))  # False (빈 시퀀스의 경우)
print(any([0, "", None]))  # False (모든 요소가 거짓)

# all(): 모두 참이어야 True 반환
print(all([True, True, True]))  # True
print(all([True, False, True]))  # False
print(all([]))  # True (빈 시퀀스의 경우)

# 실용적 사용 예
numbers = [1, 2, 3, 4, 5]
print(all(num > 0 for num in numbers))  # True - 모두 양수인지 확인
print(any(num % 2 == 0 for num in numbers))  # True - 하나라도 짝수인지 확인
```

<br/>

### 비트 연산자와 불리언

비트 연산자도 불리언 값과 함께 사용할 수 있다.

```python
# 비트 AND(&)
print(True & True)   # 1 (True)
print(True & False)  # 0 (False)

# 비트 OR(|)
print(True | False)  # 1 (True)
print(False | False) # 0 (False)

# 비트 XOR(^)
print(True ^ True)   # 0 (False) - 양쪽이 다를 때만 True
print(True ^ False)  # 1 (True)

# 논리 연산자와 비트 연산자 비교
a, b = True, False
print(a and b)  # False - 논리 AND
print(a & b)    # False - 비트 AND
print(a or b)   # True - 논리 OR
print(a | b)    # True - 비트 OR

# 중요한 차이: 단락 평가
x = 10
print(False and x > 5)  # False (x > 5 평가되지 않음)
print(False & x > 5)    # False (x > 5가 항상 평가됨)
```

<br/>

---

## **4️⃣ 활용 예제**

```python
# 조건문에서의 활용
numbers = [1, 2, 3]
if numbers:    # 리스트가 비어있지 않으면 True
    print("리스트에 요소가 있습니다")

# while 루프에서의 활용
while numbers:    # 리스트가 비어있지 않은 동안 반복
    print(numbers.pop())

# 함수에서의 활용
def is_adult(age):
    return age >= 18    # 비교 연산의 결과를 직접 반환

# 삼항 연산자
age = 20
status = "성인" if age >= 18 else "미성년자"
```

<br/>

✅ **활용 Tip:** 
- 조건문의 조건식으로 사용
- 반복문의 조건식으로 사용
- 함수의 반환값으로 사용
- 객체의 상태 확인에 사용
- 논리적 흐름 제어에 사용

<br/>

### 고급 활용 예제

```python
# 필터링
numbers = [1, 2, 3, 4, 5, 6]
even_numbers = list(filter(lambda x: x % 2 == 0, numbers))
print(even_numbers)  # [2, 4, 6]

# 맵 변환에서 조건 처리
results = ["pass" if score >= 60 else "fail" for score in [75, 45, 90, 55]]
print(results)  # ['pass', 'fail', 'pass', 'fail']

# 안전한 속성 접근(가드 패턴)
def get_user_name(user):
    # user가 None이 아니고 name 속성이 있으면 반환
    return user.name if user and hasattr(user, 'name') else "Unknown"

# 디버깅에 활용
def process_data(data, debug=False):
    if debug:
        print(f"Processing data: {data}")
    # 데이터 처리 코드
    return data

# 플래그 변수
found = False
for item in items:
    if item.matches_criteria():
        found = True
        break

if found:
    print("조건에 맞는 항목을 찾았습니다")
else:
    print("조건에 맞는 항목이 없습니다")

# 여러 조건 조합
is_valid = (
    is_authenticated and
    has_permission and
    not is_banned
)

if is_valid:
    # 작업 수행
    pass
```

<br/>

### assert와 함께 사용

assert 문은 디버깅과 테스트에서 조건을 검증할 때 유용하다.

```python
def divide(a, b):
    # b가 0이 아님을 확인
    assert b != 0, "0으로 나눌 수 없습니다"
    return a / b

# 함수 인자 검증
def process_age(age):
    assert isinstance(age, int), "나이는 정수여야 합니다"
    assert age >= 0, "나이는 음수일 수 없습니다"
    # 처리 로직
    return age * 2

# 데이터 상태 검증
def update_user(user, new_data):
    assert user is not None, "사용자 객체가 없습니다"
    assert hasattr(user, 'update'), "update 메서드가 없습니다"
    # 업데이트 로직
    user.update(new_data)
```

<br/>

---