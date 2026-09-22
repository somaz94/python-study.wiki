# Python 데이터 타입(DataType) 개념 정리

---

## **1️⃣ 기본 데이터 타입**

파이썬의 기본 데이터 타입들을 살펴보겠다.

```python
# 숫자형(Numeric)
x = 10                # 정수(int)
pi = 3.14             # 실수(float)
z = 3 + 4j            # 복소수(complex)

# 문자열(String)
name = "Python"       # 큰따옴표
desc = 'Language'     # 작은따옴표
text = """여러 줄의   # 여러 줄 문자열
문자열을 작성할 수
있습니다."""

# 불리언(Boolean)
is_valid = True
is_active = False

# None 타입
empty_value = None    # 값이 없음을 표현
```

✅ **특징:**
- 숫자형: 정수, 실수, 복소수 지원
- 문자열: 작은따옴표, 큰따옴표, 삼중따옴표 사용 가능
- 불리언: True, False 값만 가짐
- None: 값이 없음을 나타내는 특수 타입

<br/>

---

## **2️⃣ 컬렉션 데이터 타입**

```python
# 리스트(List) - 순서가 있고, 변경 가능한 컬렉션
fruits = ["apple", "banana", "cherry"]
numbers = [1, 2, 3, 4, 5]
mixed = [1, "hello", True, 3.14]

# 튜플(Tuple) - 순서가 있고, 변경 불가능한 컬렉션
coordinates = (10, 20)
person = ("John", 25, "New York")
single_item = (42,)  # 단일 아이템 튜플은 콤마 필요

# 딕셔너리(Dictionary) - 키-값 쌍의 컬렉션
user = {"name": "John", "age": 30, "city": "New York"}
scores = {1: "Gold", 2: "Silver", 3: "Bronze"}

# 집합(Set) - 중복이 없는 컬렉션
unique_numbers = {1, 2, 3, 4, 5}
unique_chars = set("hello")  # {'h', 'e', 'l', 'o'}

# 불변 집합(Frozenset) - 변경 불가능한 집합
immutable_set = frozenset([1, 2, 3, 4, 5])
```

✅ **컬렉션 특징:**
- 리스트: 다양한 타입 저장 가능, 인덱싱과 슬라이싱 지원, 가변적
- 튜플: 리스트와 유사하지만 생성 후 변경 불가능, 불변성 보장
- 딕셔너리: 키-값 쌍으로 데이터 저장, 키로 값 접근, 해시 기반 검색
- 집합: 중복 요소를 자동으로 제거, 수학적 집합 연산 지원
- 불변 집합: 집합과 동일하지만 생성 후 변경 불가능

<br/>

---

## **3️⃣ 형 변환**

```python
# 문자열 -> 숫자
num_str = "123"
num_int = int(num_str)    # 123
num_float = float("3.14") # 3.14

# 숫자 -> 문자열
str_num = str(123)        # "123"

# 불리언 변환
bool(1)      # True
bool("")     # False
bool([])     # False
bool(0)      # False

# 컬렉션 간 변환
list((1, 2, 3))        # [1, 2, 3]
tuple([1, 2, 3])       # (1, 2, 3)
set([1, 2, 2, 3, 3])   # {1, 2, 3}
dict([("a", 1), ("b", 2)])  # {"a": 1, "b": 2}
```

✅ **변환 규칙:**
- 문자열은 적절한 형식이어야 변환 가능
- 숫자는 다른 숫자 타입, 문자열, 불리언으로 변환 가능 (`list(5)`처럼 컬렉션으로는 변환 불가)
- 비어있는 객체나 0은 False로 변환
- 컬렉션 타입 간 변환은 일반적으로 가능하나 호환성 주의 필요

<br/>

---

## **4️⃣ 타입 확인**

```python
# type() 함수 사용
type(123)     # <class 'int'>
type("text")  # <class 'str'>
type(3.14)    # <class 'float'>

# isinstance() 함수 사용
x = 100
isinstance(x, int)    # True
isinstance(x, str)    # False

# 다중 타입 확인
isinstance(x, (int, float))  # True (x가 int나 float 중 하나인지)

# 클래스 계층 확인
issubclass(bool, int)  # True (bool은 int의 하위 클래스)
```

✅ **확인 방법:**
- type(): 객체의 정확한 타입을 반환
- isinstance(): 객체가 특정 타입(또는 타입들)인지 확인
- issubclass(): 클래스 간 상속 관계 확인

<br/>

---

## **5️⃣ 데이터 타입 특징**

```python
# 불변(immutable) 타입
str_value = "hello"
num_value = 42
tuple_value = (1, 2, 3)
frozenset_value = frozenset([1, 2, 3])

# 가변(mutable) 타입
list_value = [1, 2, 3]
dict_value = {"key": "value"}
set_value = {1, 2, 3}
```

✅ **주요 특징:**
- 동적 타이핑 지원 (타입 자동 결정)
- 모든 것이 객체
- 불변 타입: 숫자, 문자열, 튜플, frozenset
- 가변 타입: 리스트, 딕셔너리, 집합

<br/>

---

## **6️⃣ 바이트(Bytes) 및 바이트 배열(Byte Arrays)**

```python
# 바이트(불변)
b = b'hello'  # 바이트 리터럴
b2 = bytes([104, 101, 108, 108, 111])  # ASCII 값으로 생성
print(b)  # b'hello'

# 바이트 배열(가변)
ba = bytearray(b'hello')
ba[0] = 72  # 첫 바이트 변경 (ASCII 'H')
print(ba)  # bytearray(b'Hello')

# 인코딩/디코딩
text = "안녕하세요"
encoded = text.encode('utf-8')  # 문자열 -> 바이트
decoded = encoded.decode('utf-8')  # 바이트 -> 문자열
```

✅ **바이트 특징:**
- 바이트: 0-255 사이의 정수를 포함하는 불변 시퀀스
- 바이트 배열: 바이트와 유사하지만 가변적
- 바이너리 데이터 처리나 네트워크 통신에 사용
- 문자열과 변환 시 인코딩/디코딩 필요

<br/>

---

## **7️⃣ 특수 데이터 타입**

```python
# 열거형(Enum)
from enum import Enum

class Color(Enum):
    RED = 1
    GREEN = 2
    BLUE = 3

print(Color.RED)  # Color.RED
print(Color.RED.name)  # 'RED'
print(Color.RED.value)  # 1

# 네임드 튜플(NamedTuple)
from collections import namedtuple

Point = namedtuple('Point', ['x', 'y'])
p = Point(11, 22)
print(p.x, p.y)  # 11 22
print(p[0], p[1])  # 11 22

# 데이터 클래스(Python 3.7+)
from dataclasses import dataclass

@dataclass
class Person:
    name: str
    age: int
    city: str = "Unknown"

person = Person("John", 30)
print(person)  # Person(name='John', age=30, city='Unknown')
```

✅ **특수 타입 특징:**
- 열거형: 상수 집합을 정의할 때 유용
- 네임드 튜플: 필드명으로 접근 가능한 튜플
- 데이터 클래스: 데이터 중심 클래스 정의를 간소화

<br/>

---

## **8️⃣ 타입 힌트(Type Hints)**

```python
# 기본 타입 힌트 (Python 3.5+)
def greeting(name: str) -> str:
    return f"Hello, {name}"

# 복합 타입 힌트
from typing import List, Dict, Tuple, Optional, Union, Any

# 리스트 타입
def process_items(items: List[int]) -> List[str]:
    return [str(item) for item in items]

# 딕셔너리 타입
def get_user_data(user_id: int) -> Dict[str, Any]:
    return {"name": "John", "age": 30}

# 옵셔널 타입
def find_user(name: str) -> Optional[Dict[str, Any]]:
    if name == "John":
        return {"name": "John", "age": 30}
    return None

# 유니온 타입
def process_input(data: Union[str, int, float]) -> str:
    return str(data)
```

✅ **타입 힌트 특징:**
- 코드 가독성 향상 및 문서화 효과
- 정적 타입 검사 도구(mypy 등)와 함께 사용 가능
- 런타임에는 영향을 주지 않음(주석적 역할)
- 복잡한 타입도 표현 가능

<br/>

---

## **9️⃣ 사용자 정의 타입**

```python
# 클래스 정의를 통한 사용자 정의 타입
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age
    
    def greet(self):
        return f"Hello, my name is {self.name}"

# 인스턴스 생성
person = Person("John", 30)
print(type(person))  # <class '__main__.Person'>
print(person.greet())  # "Hello, my name is John"

# 타입 체크
print(isinstance(person, Person))  # True
```

✅ **사용자 정의 타입:**
- 클래스를 통해 새로운 타입 정의 가능
- 데이터와 메서드를 캡슐화
- 상속으로 타입 계층 구조 생성 가능
- 타입 체크 및 인스턴스 확인 가능

<br/>

---