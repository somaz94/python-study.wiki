# Python 변수(Variable) 개념 정리

---

## **1️⃣ 변수(Variable)란?**

변수는 데이터(값)를 저장하기 위한 메모리 공간의 이름이다. 파이썬에서는 변수를 선언할 때 자료형을 명시하지 않아도 된다.

```python
# 변수 생성과 할당
name = "John"           # 문자열
age = 25               # 정수
height = 175.5         # 실수
numbers = [1, 2, 3]    # 리스트

# 변수의 메모리 주소 확인
print(id(name))        # 변수가 가리키는 메모리 주소 출력
print(type(name))      # 변수의 자료형 확인
```

✅ **특징:** 
- 자료형을 명시적으로 선언하지 않음
- 값이 저장된 메모리 주소를 가리킴
- 동적 타이핑 지원 (타입이 자동으로 결정)

<br/>

---

## **2️⃣ 변수 할당 방법**

```python
# 기본 할당
x = 10

# 다중 할당
a, b = 1, 2
x = y = z = 0

# 튜플 할당
coord = (3, 4)
x, y = coord

# 리스트 할당
[a, b] = [1, 2]

# 값 교환
a, b = b, a           # 두 변수의 값을 교환

# 별 연산자를 사용한 할당
first, *rest = [1, 2, 3, 4, 5]  # first = 1, rest = [2, 3, 4, 5]
*beginning, last = [1, 2, 3, 4] # beginning = [1, 2, 3], last = 4
```

✅ **할당 방법:**
- 단일 값 할당
- 다중 값 동시 할당
- 튜플/리스트 언패킹
- 같은 값 동시 할당
- 별 연산자(*)를 이용한 일부 요소 할당

<br/>

---

## **3️⃣ 객체 참조와 복사**

```python
# 참조
list1 = [1, 2, 3]
list2 = list1         # list2는 list1과 같은 객체를 참조

# 얕은 복사 (Shallow Copy)
list2 = list1[:]      # 슬라이싱을 통한 복사
list2 = list1.copy()  # copy() 메서드 사용
list2 = list(list1)   # list() 함수 사용

# 깊은 복사 (Deep Copy)
import copy
list2 = copy.deepcopy(list1)
```

✅ **복사 방법:**
- 참조: 같은 객체를 가리킴
- 얕은 복사: 새로운 객체 생성 (중첩 객체는 참조)
- 깊은 복사: 모든 객체를 새로 생성

<br/>

---

## **4️⃣ 변수의 범위(Scope)**

```python
# 전역 변수
global_var = 100

def my_function():
    # 지역 변수
    local_var = 200
    print(local_var)
    
    # 전역 변수 사용
    global global_var
    global_var = 300

# 함수 내에서 전역 변수 수정
x = 1
def change_global():
    global x
    x = 2
    
# 내장 스코프
# 함수 내 함수에서 외부 함수의 변수 접근
def outer():
    outer_var = "외부 변수"
    
    def inner():
        nonlocal outer_var  # outer 함수의 변수 사용
        outer_var = "변경된 외부 변수"
        
    inner()
    print(outer_var)  # "변경된 외부 변수" 출력
```

✅ **변수 범위:**
- 전역 변수: 프로그램 전체에서 접근 가능
- 지역 변수: 함수 내에서만 접근 가능
- global 키워드: 함수 내에서 전역 변수 사용
- nonlocal 키워드: 중첩 함수에서 외부 함수의 변수 사용

<br/>

---

## **5️⃣ 변수 이름 규칙**

```python
# 올바른 변수명
name = "John"
user_age = 25
_private = "hidden"
camelCase = "style"
snake_case = "style"

# 잘못된 변수명
# 2name = "John"     # 숫자로 시작 불가
# my-name = "John"   # 하이픈 사용 불가
# class = "Python"   # 예약어 사용 불가
```

✅ **작명 규칙:**
- 문자, 숫자, 언더스코어(_) 사용 가능
- 숫자로 시작할 수 없음
- 대소문자 구분
- 예약어 사용 불가
- 스네이크 케이스 권장 (PEP 8)

✅ **예약어 목록:**
```python
# Python 예약어 확인
import keyword
print(keyword.kwlist)
['False', 'None', 'True', 'and', 'as', 'assert', 'async', 'await', 'break', 
'class', 'continue', 'def', 'del', 'elif', 'else', 'except', 'finally', 
'for', 'from', 'global', 'if', 'import', 'in', 'is', 'lambda', 'nonlocal', 
'not', 'or', 'pass', 'raise', 'return', 'try', 'while', 'with', 'yield']
```

<br/>

---

## **6️⃣ 불변 객체와 가변 객체**

파이썬의 모든 변수는 객체를 참조하며, 객체는 불변(immutable) 또는 가변(mutable)으로 분류됩니다.

```python
# 불변 객체 (Immutable)
a = 10
print(id(a))
a = a + 1   # 새로운 객체가 생성됨
print(id(a))  # 다른 ID 출력

# 가변 객체 (Mutable)
my_list = [1, 2, 3]
print(id(my_list))
my_list.append(4)  # 같은 객체가 수정됨
print(id(my_list))  # 같은 ID 출력
```

✅ **객체 불변성:**
- 불변 객체: 생성 후 변경 불가능 (int, float, str, tuple, frozenset 등)
- 가변 객체: 생성 후 변경 가능 (list, dict, set 등)
- 불변 객체는 값이 변경되면 새 객체가 생성됨
- 가변 객체는 값이 변경되어도 같은 객체를 유지

<br/>

---

## **7️⃣ 변수 삭제하기**

파이썬에서는 `del` 키워드를 사용하여 변수를 삭제할 수 있습니다.

```python
x = 10
print(x)  # 10 출력

del x
# print(x)  # NameError: name 'x' is not defined

# 리스트 요소 삭제
my_list = [1, 2, 3, 4]
del my_list[1]  # 인덱스 1의 요소 삭제
print(my_list)  # [1, 3, 4] 출력

# 딕셔너리 요소 삭제
my_dict = {'a': 1, 'b': 2}
del my_dict['a']  # 키 'a'와 값 삭제
print(my_dict)  # {'b': 2} 출력
```

<br/>

---

## **8️⃣ 타입 힌트(Type Hints)**

Python 3.5 이상에서는 타입 힌트를 통해 변수의 타입을 명시할 수 있습니다.

```python
# 변수 타입 힌트
name: str = "John"
age: int = 25
height: float = 175.5
is_active: bool = True

# 함수 파라미터와 반환 타입 힌트
def greeting(name: str) -> str:
    return f"Hello, {name}!"

# 복합 타입 힌트
from typing import List, Dict, Tuple, Optional, Union

# 리스트 타입 힌트
numbers: List[int] = [1, 2, 3]

# 딕셔너리 타입 힌트
user: Dict[str, Union[str, int]] = {
    "name": "John",
    "age": 25
}

# 튜플 타입 힌트
point: Tuple[int, int] = (10, 20)

# Optional 타입 힌트(None이 될 수 있음)
maybe_name: Optional[str] = "John"
maybe_name = None  # 유효함
```

✅ **타입 힌트 사용 이점:**
- 코드 가독성 향상
- IDE 자동 완성 및 타입 체크 지원
- mypy 같은 도구로 정적 타입 검사 가능
- 런타임에는 영향을 주지 않음 (주석과 유사)

<br/>

---

## **9️⃣ 메모리 관리**

파이썬은 참조 카운팅과 가비지 컬렉션을 통해 메모리를 관리합니다.

```python
import sys

# 객체의 참조 카운트 확인
x = "Hello"
print(sys.getrefcount(x) - 1)  # 함수 호출도 참조를 생성하므로 1을 빼줌

# 작은 정수 객체 풀(interning)
a = 10
b = 10
print(a is b)  # True, 같은 객체 참조

# 큰 정수는 별도 객체로 생성
c = 1000000
d = 1000000
print(c is d)  # False, 다른 객체 참조(Python 구현에 따라 다를 수 있음)

# 문자열 인터닝
s1 = "hello"
s2 = "hello"
print(s1 is s2)  # True, 같은 객체 참조

# 가비지 컬렉션 직접 호출(일반적으로는 자동으로 실행됨)
import gc
gc.collect()  # 도달할 수 없는 객체 메모리 해제
```

✅ **메모리 관리 특징:**
- 참조 카운팅: 객체를 가리키는 참조 수를 추적하여 참조가 0이 되면 메모리 해제
- 가비지 컬렉션: 순환 참조 등 참조 카운팅으로 해결되지 않는 경우 처리
- 객체 풀링: 작은 정수와 짧은 문자열은 메모리 효율을 위해 재사용
- 메모리 최적화: 파이썬은 자동으로 메모리를 관리하지만, 큰 데이터셋을 다룰 때는 메모리 사용에 주의해야 함

<br/>

---