### 📌 Python 스코프와 네임스페이스 개념 정리

---

## **1️⃣ 스코프의 종류**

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

✅ **특징:**
- 지역 스코프
- 둘러싼 함수 스코프
- 전역 스코프
- 내장 스코프

---

## **2️⃣ global과 nonlocal**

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

✅ **특징:**
- 전역 변수 수정
- 외부 변수 수정
- 스코프 제어

---

## **3️⃣ 네임스페이스**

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

✅ **특징:**
- 모듈 네임스페이스
- 클래스 네임스페이스
- 인스턴스 네임스페이스

---

## **4️⃣ 변수 검색 순서**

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

✅ **특징:**
- LEGB 규칙
- 변수 검색 순서
- 스코프 체인

---

## **주요 팁**
✅ **모범 사례:**
- global 사용은 최소화
- 함수는 가능한 순수 함수로 작성
- 클로저는 상태 관리에 유용
- 네임스페이스 충돌 주의
- 변수 이름 중복 피하기
- 스코프 명확히 이해
- 적절한 변수 접근
- 코드 가독성 유지
