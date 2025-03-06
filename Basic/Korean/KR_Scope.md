# 파이썬 스코프와 네임스페이스

## 1. 스코프의 종류
파이썬의 네 가지 스코프 레벨입니다.

```python
# 1. Local (지역)
# 2. Enclosing (둘러싼 함수)
# 3. Global (전역)
# 4. Built-in (내장)

x = 'global'  # 전역 변수

def outer():
    x = 'outer'  # 둘러싼 함수의 변수
    
    def inner():
        x = 'inner'  # 지역 변수
        print(x)     # 'inner' 출력
    
    inner()
    print(x)        # 'outer' 출력

outer()
print(x)           # 'global' 출력
```

## 2. global과 nonlocal

```python
# global 키워드
x = 0

def modify_global():
    global x
    x = 100

modify_global()
print(x)  # 100

# nonlocal 키워드
def outer():
    x = 1
    
    def inner():
        nonlocal x
        x = 2
    
    inner()
    print(x)  # 2

outer()
```

## 3. 네임스페이스

```python
# 모듈 네임스페이스
import math
print(math.pi)  # 3.141592...

# 클래스 네임스페이스
class MyClass:
    class_var = "I'm a class variable"
    
    def __init__(self):
        self.instance_var = "I'm an instance variable"

# 인스턴스 네임스페이스
obj = MyClass()
print(obj.instance_var)
print(MyClass.class_var)
```

## 4. 변수 검색 순서

```python
# LEGB 규칙
# 1. Local
# 2. Enclosing
# 3. Global
# 4. Built-in

import builtins  # 내장 네임스페이스

x = 'global'

def outer():
    x = 'outer'
    
    def inner():
        # x = 'inner'  # 주석 해제하면 'inner' 출력
        print(x)       # 'outer' 출력
    
    inner()

outer()
```

## 5. 클로저

```python
def make_multiplier(n):
    # n은 클로저에 의해 기억됨
    def multiplier(x):
        return x * n
    return multiplier

# 클로저 생성
times_two = make_multiplier(2)
times_three = make_multiplier(3)

print(times_two(5))    # 10
print(times_three(5))  # 15
```

## 6. 실용적인 예제

### 카운터 함수
```python
def make_counter():
    count = 0
    
    def counter():
        nonlocal count
        count += 1
        return count
    
    return counter

# 사용
counter = make_counter()
print(counter())  # 1
print(counter())  # 2
print(counter())  # 3
```

### 설정 관리
```python
class Config:
    _instance = None
    _config = {}
    
    @classmethod
    def get_instance(cls):
        if cls._instance is None:
            cls._instance = Config()
        return cls._instance
    
    def set(self, key, value):
        self._config[key] = value
    
    def get(self, key):
        return self._config.get(key)

# 전역 설정 관리
config = Config.get_instance()
```

## 주요 팁
- global 사용은 최소화
- 함수는 가능한 순수 함수로 작성
- 클로저는 상태 관리에 유용
- 네임스페이스 충돌 주의
- 변수 이름 중복 피하기
