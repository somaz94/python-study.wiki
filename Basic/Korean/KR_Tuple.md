# Python 튜플(Tuple) 개념 정리

---

## **1️⃣ 튜플(Tuple)이란?**

튜플은 리스트와 비슷한 자료형이지만, 한 번 생성하면 값을 변경할 수 없다(immutable).

```python
# 튜플 생성 방법
empty = ()                           # 빈 튜플
single = (1,)                        # 요소가 하나인 튜플 (콤마 필수!)
numbers = (1, 2, 3)                  # 일반적인 튜플
mixed = (1, "hello", 3.14, True)     # 다양한 자료형
nested = (1, (2, 3), ('a', 'b'))    # 중첩 튜플
no_parentheses = 1, 2, 3            # 괄호 생략 가능
```

✅ **Tip:** 
- 튜플은 `()` 또는 괄호 없이 콤마로 생성
- 요소가 하나일 때는 반드시 콤마(,) 필요
- 한번 생성된 후에는 수정 불가능

<br/>

---

## **2️⃣ 튜플의 특징**

### 1. 변경 불가능(Immutable)
```python
coordinates = (1, 2, 3)
# coordinates[0] = 5    # TypeError 발생
# del coordinates[0]    # TypeError 발생
```

<br/>

### 2. 리스트와의 차이점
```python
# 튜플
point = (1, 2)         # 소괄호 사용
point = 1, 2          # 괄호 생략 가능

# 리스트
point = [1, 2]         # 대괄호 사용
point[0] = 3          # 수정 가능
```

✅ **Tip:** 
- 튜플은 수정이 불가능하여 안전성 보장
- 리스트보다 메모리 효율적
- 딕셔너리의 키로 사용 가능

<br/>

---

## **3️⃣ 튜플 연산**

```python
# 인덱싱
t = (1, 2, 'a', 'b')
print(t[0])           # 1
print(t[-1])          # 'b'

# 슬라이싱
print(t[1:3])         # (2, 'a')
print(t[:2])          # (1, 2)
print(t[2:])          # ('a', 'b')

# 튜플 연결
t1 = (1, 2)
t2 = (3, 4)
print(t1 + t2)        # (1, 2, 3, 4)

# 튜플 반복
print(t1 * 3)         # (1, 2, 1, 2, 1, 2)

# 길이 구하기
print(len(t1))        # 2
```

<br/>

---

## **4️⃣ 튜플 메서드**

```python
numbers = (1, 2, 2, 3, 4, 2)

# count: 특정 값의 개수 세기
print(numbers.count(2))    # 3

# index: 특정 값의 인덱스 찾기
print(numbers.index(3))    # 3
```

✅ **Tip:** 
- 튜플은 변경이 불가능하므로 메서드가 2개뿐
- `count()`: 특정 값의 개수 반환
- `index()`: 특정 값의 첫 번째 위치 반환

<br/>

---

## **5️⃣ 튜플의 활용**

```python
# 패킹과 언패킹
# 패킹
coordinates = 1, 2, 3      # (1, 2, 3) 튜플로 패킹

# 언패킹
x, y, z = coordinates      # 각 변수에 언패킹

# 값 교환하기
a, b = 1, 2
a, b = b, a               # 간단한 값 교환

# 함수에서 여러 값 반환
def get_coordinates():
    return (1, 2, 3)      # 튜플 반환

x, y, z = get_coordinates()
```

✅ **활용 Tip:** 
- 변경되지 않아야 하는 데이터 저장
- 함수에서 여러 값 반환할 때
- 딕셔너리 키로 사용
- 패킹/언패킹 연산에 활용

<br/>

---

## **6️⃣ 네임드 튜플(Named Tuple)**

일반 튜플에 이름과 속성을 부여한 확장 튜플 구조이다. 인덱스 대신 이름으로 요소에 접근할 수 있어 가독성이 좋아진다.

```python
from collections import namedtuple

# 네임드 튜플 정의
Person = namedtuple('Person', ['name', 'age', 'job'])

# 네임드 튜플 생성
person1 = Person('홍길동', 30, '개발자')
person2 = Person(name='김철수', age=25, job='디자이너')

# 필드 이름으로 접근
print(person1.name)           # 홍길동
print(person1.age)            # 30
print(person1.job)            # 개발자

# 인덱스로도 접근 가능 (일반 튜플처럼)
print(person1[0])             # 홍길동

# 튜플로 변환
print(tuple(person1))         # ('홍길동', 30, '개발자')

# 딕셔너리로 변환
print(person1._asdict())      # {'name': '홍길동', 'age': 30, 'job': '개발자'}

# 필드 값 변경 (새 인스턴스 생성)
person3 = person1._replace(age=35)
print(person3)                # Person(name='홍길동', age=35, job='개발자')
```

✅ **네임드 튜플 특징:**
- 클래스와 비슷하지만 더 가벼움
- 딕셔너리보다 메모리 효율적
- 불변(immutable) 상태를 유지함
- 위치 및 이름 기반 접근 모두 지원
- 일반 튜플보다 자체 문서화 효과가 있음

<br/>

---

## **7️⃣ 고급 튜플 언패킹**

```python
# 기본 언패킹
a, b, c = (1, 2, 3)
print(a, b, c)            # 1 2 3

# 일부만 언패킹하고 나머지는 모으기 (Python 3.x)
first, *rest = (1, 2, 3, 4, 5)
print(first)              # 1
print(rest)               # [2, 3, 4, 5] (리스트로 변환됨)

*beginning, last = (1, 2, 3, 4, 5)
print(beginning)          # [1, 2, 3, 4]
print(last)               # 5

first, *middle, last = (1, 2, 3, 4, 5)
print(first)              # 1
print(middle)             # [2, 3, 4]
print(last)               # 5

# 사용하지 않는 값 무시하기
a, _, c = (1, 2, 3)       # 2는 무시
print(a, c)               # 1 3

# 중첩 언패킹
(a, b), (c, d) = ((1, 2), (3, 4))
print(a, b, c, d)         # 1 2 3 4

# 함수 호출에 언패킹
def add(x, y, z):
    return x + y + z

values = (1, 2, 3)
print(add(*values))       # 6

# 딕셔너리 언패킹 (키워드 인자로)
person = {'name': '홍길동', 'age': 30, 'job': '개발자'}

def print_person(name, age, job):
    print(f"{name}님은 {age}세 {job}입니다.")

print_person(**person)    # 홍길동님은 30세 개발자입니다.
```

✅ **고급 언패킹 Tip:**
- `*` 연산자로 나머지 값들을 리스트로 모을 수 있음
- 중첩 튜플도 패턴 매칭으로 언패킹 가능
- 함수 호출 시 튜플과 딕셔너리 언패킹 활용 가능
- 순회 중에도 언패킹 활용 가능: `for a, b in pairs:`

<br/>

---

## **8️⃣ 튜플의 성능과 효율성**

튜플은 불변(immutable)이라 메모리와 성능 측면에서 리스트보다 효율적인 경우가 많다.

```python
import sys
import timeit

# 메모리 사용량 비교
list_ex = [1, 2, 3, 4, 5]
tuple_ex = (1, 2, 3, 4, 5)

print(f"리스트 메모리: {sys.getsizeof(list_ex)} 바이트")
print(f"튜플 메모리: {sys.getsizeof(tuple_ex)} 바이트")

# 생성 속도 비교
list_time = timeit.timeit("list(range(1000))", number=10000)
tuple_time = timeit.timeit("tuple(range(1000))", number=10000)

print(f"리스트 생성 시간: {list_time:.6f}초")
print(f"튜플 생성 시간: {tuple_time:.6f}초")

# 요소 접근 시간 비교
list_access = timeit.timeit("l[500]", setup="l=list(range(1000))", number=10000)
tuple_access = timeit.timeit("t[500]", setup="t=tuple(range(1000))", number=10000)

print(f"리스트 접근 시간: {list_access:.6f}초")
print(f"튜플 접근 시간: {tuple_access:.6f}초")

# 해시 테이블 키로 사용
# 튜플은 불변이므로 딕셔너리 키로 사용 가능
point_dict = {(0, 0): "원점", (1, 1): "대각선 위"}
# list_dict = {[0, 0]: "원점"}  # TypeError: unhashable type: 'list'
```

✅ **튜플과 리스트 선택 기준:**
- 데이터가 변경되지 않아야 할 때 → 튜플
- 데이터가 자주 변경될 때 → 리스트
- 딕셔너리 키로 사용해야 할 때 → 튜플
- 함수 인자나 반환 값으로 사용할 때 → 튜플
- 데이터 세트가 동질적(homogeneous)일 때 → 리스트
- 데이터 세트가 이질적(heterogeneous)일 때 → 튜플

<br/>

---

## **9️⃣ 튜플의 내부 동작**

파이썬 튜플은 불변(immutable) 시퀀스 자료형으로 내부적으로 다음과 같은 특성을 가진다.

```python
# 튜플의 ID 확인
t1 = (1, 2, 3)
print(id(t1))          # 메모리 주소 출력

# 불변성 증명
try:
    t1[0] = 99
except TypeError as e:
    print(e)           # 'tuple' object does not support item assignment

# 주의: 튜플 내부 가변 객체는 수정 가능
t2 = ([1, 2], 3)
t2[0].append(3)
print(t2)              # ([1, 2, 3], 3)

# 싱글턴 튜플 최적화
empty1 = ()
empty2 = ()
print(empty1 is empty2)  # True (같은 객체 참조)

t3 = (1, 2, 3)
t4 = (1, 2, 3)
print(t3 is t4)        # 구현에 따라 다름

# 튜플의 해시 값
print(hash((1, 2)))    # 해시 값 출력
# print(hash([1, 2]))  # TypeError: unhashable type: 'list'
```

✅ **내부 동작의 특징:**
- 튜플은 한 번 생성되면 메모리 주소가 변경되지 않음
- 작은 튜플은 메모리에 캐싱되어 재사용될 수 있음
- 모든 요소가 해시 가능하면 튜플도 해시 가능(hashable)하여 딕셔너리 키나 집합의 요소로 사용 가능
- 내부에 가변 객체가 있는 경우, 가변 객체 자체는 변경 가능
- 튜플은 리스트보다 메모리 오버헤드가 적음

<br/>

**참고**

언어 | 고정된 크기 (변경 불가능) | 크기 가변 (변경 가능)
--- | --- | ---
Go | Array `[3]int` (고정 크기) | Slice `[]int` (가변 크기)
Python | Tuple `(1,2,3)` (변경 불가능) | List `[1,2,3]` (변경 가능)

<br/>

---