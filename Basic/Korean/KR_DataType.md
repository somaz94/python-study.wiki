# 파이썬 데이터 타입

## 1. 기본 데이터 타입
파이썬의 기본 데이터 타입들을 살펴보겠습니다.

### 숫자형(Numeric)
```python
# 정수(int)
x = 10
y = -5

# 실수(float)
pi = 3.14
e = 2.71828

# 복소수(complex)
z = 3 + 4j
```

### 문자열(String)
```python
# 문자열 생성
name = "Python"
desc = 'Programming Language'

# 여러 줄 문자열
text = """여러 줄의
문자열을 작성할 수
있습니다."""
```

### 불리언(Boolean)
```python
is_valid = True
is_active = False
```

## 2. 형변환
데이터 타입 간의 변환 방법입니다.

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

## 3. 타입 확인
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

## 4. 주요 특징
- 파이썬은 동적 타이핑 언어입니다 (변수의 타입을 명시적으로 선언할 필요가 없음)
- 모든 것이 객체입니다 (숫자, 문자열, 함수 등 모두 객체)
- 불변(immutable) 타입: 숫자, 문자열, 튜플
- 가변(mutable) 타입: 리스트, 딕셔너리, 셋
