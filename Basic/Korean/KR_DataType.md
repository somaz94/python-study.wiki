### 📌 Python 데이터 타입(DataType) 개념 정리

---

## **1️⃣ 기본 데이터 타입**

파이썬의 기본 데이터 타입들을 살펴보겠다.

```python
# 숫자형(Numeric)
x = 10                # 정수(int)
pi = 3.14            # 실수(float)
z = 3 + 4j           # 복소수(complex)

# 문자열(String)
name = "Python"       # 큰따옴표
desc = 'Language'     # 작은따옴표
text = """여러 줄의   # 여러 줄 문자열
문자열을 작성할 수
있습니다."""

# 불리언(Boolean)
is_valid = True
is_active = False
```

✅ **특징:**
- 숫자형: 정수, 실수, 복소수 지원
- 문자열: 작은따옴표, 큰따옴표, 삼중따옴표 사용 가능
- 불리언: True, False 값만 가짐

---

## **2️⃣ 형 변환**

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
```

✅ **변환 규칙:**
- 문자열은 적절한 형식이어야 변환 가능
- 숫자는 모든 타입으로 변환 가능
- 비어있는 객체나 0은 False로 변환

---

## **3️⃣ 타입 확인**

```python
# type() 함수 사용
type(123)     # <class 'int'>
type("text")  # <class 'str'>
type(3.14)    # <class 'float'>

# isinstance() 함수 사용
x = 100
isinstance(x, int)    # True
isinstance(x, str)    # False
```

✅ **확인 방법:**
- type(): 객체의 타입을 반환
- isinstance(): 객체가 특정 타입인지 확인
- 상속 관계도 확인 가능

---

## **4️⃣ 데이터 타입 특징**

```python
# 불변(immutable) 타입
str_value = "hello"
num_value = 42
tuple_value = (1, 2, 3)

# 가변(mutable) 타입
list_value = [1, 2, 3]
dict_value = {"key": "value"}
set_value = {1, 2, 3}
```

✅ **주요 특징:**
- 동적 타이핑 지원 (타입 자동 결정)
- 모든 것이 객체
- 불변 타입: 숫자, 문자열, 튜플
- 가변 타입: 리스트, 딕셔너리, 셋
