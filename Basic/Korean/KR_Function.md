### 📌 Python 함수(Function) 개념 정리

---

## **1️⃣ 함수(Function)란?**

함수는 특정 작업을 수행하는 코드의 블록으로, 코드의 재사용성과 모듈화를 위해 사용된다.

```python
# 기본 함수 구조
def 함수이름(매개변수):
    실행할_코드
    return 반환값

# 예제
def greet(name):
    return f"Hello, {name}!"
```

## **2️⃣ 함수의 종류**

### 1. 매개변수와 반환값에 따른 분류

```python
# 1. 매개변수와 반환값이 모두 있는 함수
def add(a, b):
    return a + b

# 2. 매개변수만 있는 함수
def print_info(name, age):
    print(f"이름: {name}, 나이: {age}")

# 3. 반환값만 있는 함수
def get_pi():
    return 3.14

# 4. 매개변수와 반환값이 모두 없는 함수
def say_hello():
    print("Hello!")
```

### 2. 가변 인자 함수

```python
# *args: 여러 개의 위치 인자를 튜플로 받음
def sum_all(*args):
    return sum(args)

# **kwargs: 키워드 인자를 딕셔너리로 받음
def print_kwargs(**kwargs):
    for key, value in kwargs.items():
        print(f"{key}: {value}")
```

## **3️⃣ 함수의 고급 기능**

### 1. 기본값 매개변수

```python
def greet(name, greeting="Hello"):
    return f"{greeting}, {name}!"

print(greet("Alice"))          # Hello, Alice!
print(greet("Bob", "Hi"))      # Hi, Bob!
```

### 2. Lambda 함수

```python
# 일반 함수
def add(a, b):
    return a + b

# 람다 함수
add = lambda a, b: a + b

# 활용 예제
numbers = [1, 2, 3, 4, 5]
squares = list(map(lambda x: x**2, numbers))
```

## **4️⃣ 스코프(Scope)**

```python
# 전역 변수
global_var = 10

def function():
    # 지역 변수
    local_var = 20
    print(global_var)  # 전역 변수 접근 가능
    
    # 전역 변수 수정
    global global_var
    global_var = 30
```

✅ **함수 작성 Tip:**
- 함수는 한 가지 작업만 수행하도록 설계
- 함수 이름은 기능을 명확히 표현
- 문서화 문자열(docstring) 사용
- 적절한 매개변수와 반환값 설계
