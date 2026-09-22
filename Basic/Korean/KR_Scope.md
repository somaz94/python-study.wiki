# Python 스코프와 네임스페이스 개념 정리

---

## **1️⃣ 스코프의 종류**

파이썬의 네 가지 스코프 레벨이다.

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
- 지역 스코프: 함수 내에서만 접근 가능한 변수
- 둘러싼 함수 스코프: 중첩 함수에서 외부 함수의 변수
- 전역 스코프: 모듈 레벨에서 정의된 변수
- 내장 스코프: 파이썬이 기본적으로 제공하는 이름들

<br/>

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
- `global`: 함수 내에서 전역 변수 참조 및 수정
- `nonlocal`: 중첩 함수에서 외부 함수의 변수 수정
- 스코프 제어: 변수의 접근 범위 명시적 지정

<br/>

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
- 모듈 네임스페이스: 모듈 내 정의된 변수와 함수
- 클래스 네임스페이스: 클래스 내 정의된 속성과 메서드
- 인스턴스 네임스페이스: 객체에 속하는 인스턴스 변수

<br/>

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
- LEGB 규칙: 변수 검색 순서 정의
- 변수 검색 순서: 지역 → 둘러싼 함수 → 전역 → 내장
- 스코프 체인: 중첩된 스코프들의 연결

<br/>

---

## **5️⃣ 클로저와 스코프**

클로저는 자신을 둘러싼 스코프의 변수를 기억하는 함수이다.

```python
def make_counter():
    count = 0  # 외부 함수의 변수
    
    def counter():
        nonlocal count
        count += 1
        return count
    
    return counter  # 함수 객체 반환

# 클로저 생성
counter1 = make_counter()
counter2 = make_counter()

print(counter1())  # 1
print(counter1())  # 2
print(counter2())  # 1 (별도의 스코프)

# 클로저의 내부 상태 확인
print(counter1.__closure__[0].cell_contents)  # 2
```

✅ **특징:**
- 상태 유지: 함수가 자신의 스코프 외부 변수를 기억
- 데이터 은닉: 직접 접근할 수 없는 내부 상태 생성
- 함수 팩토리: 동일 로직, 다른 환경의 함수 생성
- 메모리 관리: 클로저는 필요한 변수만 유지

<br/>

---

## **6️⃣ 스코프와 데코레이터**

데코레이터는 스코프를 활용한 고급 패턴이다.

```python
import functools
import time

def timer(func):
    """함수 실행 시간을 측정하는 데코레이터"""
    @functools.wraps(func)  # 원본 함수의 메타데이터 보존
    def wrapper(*args, **kwargs):
        start_time = time.time()
        result = func(*args, **kwargs)  # 원본 함수 호출
        end_time = time.time()
        print(f"{func.__name__} 실행 시간: {end_time - start_time:.4f}초")
        return result
    return wrapper

@timer
def slow_function(delay=1):
    time.sleep(delay)
    return "작업 완료"

print(slow_function(0.5))

# 중첩된 데코레이터와 스코프
def debug(func):
    @functools.wraps(func)
    def wrapper(*args, **kwargs):
        args_repr = [repr(a) for a in args]
        kwargs_repr = [f"{k}={v!r}" for k, v in kwargs.items()]
        signature = ", ".join(args_repr + kwargs_repr)
        print(f"함수 {func.__name__}({signature}) 호출")
        result = func(*args, **kwargs)
        print(f"{func.__name__}의 결과: {result!r}")
        return result
    return wrapper

@debug
@timer
def complex_function(x, y=1):
    time.sleep(0.1)
    return x * y
```

✅ **데코레이터와 스코프 특징:**
- 다중 스코프: 데코레이터는 여러 레벨의 스코프 생성
- 스코프 체인: 래퍼 함수는 원본 함수의 스코프에 접근
- 메타데이터: `functools.wraps`로 메타데이터 보존
- 스코프 격리: 각 데코레이터는 자체 스코프 생성

<br/>

---

## **7️⃣ 모듈과 패키지 네임스페이스**

모듈과 패키지는 코드를 구조화하고 네임스페이스를 관리하는 방법이다.

```python
# 모듈 임포트 방식에 따른 네임스페이스 차이
import math  # math 모듈의 네임스페이스 유지
print(math.sin(1.0))

from math import sin  # sin 함수를 현재 네임스페이스로 가져옴
print(sin(1.0))

# 별칭으로 임포트
import numpy as np
print(np.array([1, 2, 3]))

# 패키지와 네임스페이스
# 디렉터리 구조:
# mypackage/
#   __init__.py
#   module1.py
#   module2.py
#   subpackage/
#     __init__.py
#     module3.py

# 임포트 방법
import mypackage.module1
from mypackage import module2
from mypackage.subpackage import module3

# __init__.py를 활용한 네임스페이스 관리
# mypackage/__init__.py 내용:
# from .module1 import useful_function
# from .module2 import another_function
# __all__ = ['useful_function', 'another_function']

import mypackage  # __init__.py에서 정의된 것만 가져옴
mypackage.useful_function()
```

✅ **패키지 네임스페이스 특징:**
- 계층적 구조: 도트(.)로 구분된 네임스페이스 계층
- 임포트 제어: `__init__.py`로 공개 인터페이스 정의
- 이름 충돌 방지: 모듈별 네임스페이스로 구분
- 가시성 제어: `__all__` 리스트로 공개 심볼 지정

<br/>

---

## **8️⃣ 스코프와 메모리 관리**

파이썬의 스코프는 메모리 관리와 밀접한 관계가 있다.

```python
# 1. 지역 변수의 생명주기
def function_with_locals():
    x = [1, 2, 3]  # 함수 호출 시 생성, 종료 시 제거
    print(x)
    
function_with_locals()
# print(x)  # NameError: 'x'가 정의되지 않음

# 2. 클로저와 메모리 유지
def make_adder(n):
    # n은 함수 종료 후에도 반환된 함수에서 참조
    def adder(x):
        return x + n
    return adder

add5 = make_adder(5)
print(add5(10))  # 15

# 3. 순환 참조 문제
def create_cycle():
    x = {}
    x['self'] = x  # 자기 자신을 참조
    return x

# 약한 참조를 사용한 순환 참조 방지
import weakref

class Node:
    def __init__(self, value):
        self.value = value
        self.parent = None
        self.children = []
    
    def add_child(self, child):
        self.children.append(child)
        child.parent = weakref.ref(self)  # 약한 참조

# 4. del 문과 스코프
x = 10
del x  # 이름 바인딩 제거
# print(x)  # NameError
```

✅ **스코프와 메모리 관련 특징:**
- 자동 메모리 관리: 스코프 종료 시 변수 정리
- 참조 카운팅: 객체에 대한 참조 수로 메모리 관리
- 가비지 컬렉션: 순환 참조 처리
- 약한 참조: 메모리 누수 방지에 유용
- 명시적 제거: `del` 문으로 이름 바인딩 제거

<br/>

---

## **9️⃣ 스코프 관련 권장 사항과 안티패턴**

효과적인 스코프 사용 방법과 피해야 할 패턴이다.

```python
# 안티패턴 1: 많은 전역 변수 사용
global_state = {'count': 0, 'total': 0}

def increment():
    global global_state
    global_state['count'] += 1

def compute_total(value):
    global global_state
    global_state['total'] += value
    
# 개선: 클래스나 함수 인자로 상태 전달
class Counter:
    def __init__(self):
        self.count = 0
        self.total = 0
    
    def increment(self):
        self.count += 1
    
    def compute_total(self, value):
        self.total += value

# 안티패턴 2: 외부 스코프 변수 직접 수정
def outer_bad():
    x = 1
    
    def inner():
        x = 2  # 새로운 지역 변수 생성, 외부 x는 수정되지 않음
    
    inner()
    print(x)  # 1 출력

# 개선: nonlocal 사용
def outer_good():
    x = 1
    
    def inner():
        nonlocal x
        x = 2  # 외부 스코프의 x 수정
    
    inner()
    print(x)  # 2 출력

# 안티패턴 3: 과도한 스코프 중첩
def deeply_nested():
    x = 1
    
    def level1():
        y = 2
        
        def level2():
            z = 3
            
            def level3():
                w = 4
                print(x, y, z, w)
            
            level3()
        
        level2()
    
    level1()

# 개선: 클래스 계층이나 함수로 분리
class Level1:
    def __init__(self, x):
        self.x = x
        
    def process(self):
        y = 2
        level2 = Level2(self.x, y)
        level2.process()

class Level2:
    def __init__(self, x, y):
        self.x = x
        self.y = y
    
    def process(self):
        z = 3
        print(self.x, self.y, z)
```

✅ **권장 사항:**
- 전역 변수 최소화: 상태는 클래스나 함수 인자로 전달
- 명시적 스코프: `global`/`nonlocal` 키워드 사용 시 명확하게
- 함수 크기 제한: 작고 집중된 함수 작성
- 얕은 중첩: 중첩 레벨 최소화 (2-3 레벨 이내)
- 순수 함수 지향: 외부 상태에 의존하지 않는 함수 선호
- 불변성 활용: 가변 상태보다 불변 데이터 구조 사용

<br/>

---

## **🔟 스코프와 성능 최적화**

스코프 접근 방식이 성능에 미치는 영향과 최적화 방법이다.

```python
import time
import timeit

# 1. 지역 변수 vs 전역 변수 접근 속도
x = 100  # 전역 변수

def access_global():
    total = 0
    for _ in range(1000000):
        total += x
    return total

def access_local():
    local_x = x  # 지역 변수로 복사
    total = 0
    for _ in range(1000000):
        total += local_x
    return total

start = time.time()
access_global()
print(f"전역 변수 접근: {time.time() - start:.4f}초")

start = time.time()
access_local()
print(f"지역 변수 접근: {time.time() - start:.4f}초")

# 2. 내장 함수 직접 접근
def use_built_in():
    total = 0
    for i in range(1000000):
        total += len(str(i))
    return total

def use_local_reference():
    _len = len  # 지역 참조
    _str = str
    total = 0
    for i in range(1000000):
        total += _len(_str(i))
    return total

start = time.time()
use_built_in()
print(f"내장 함수 직접 접근: {time.time() - start:.4f}초")

start = time.time()
use_local_reference()
print(f"지역 참조 사용: {time.time() - start:.4f}초")

# 3. 클로저 vs 클래스
def make_counter_closure():
    count = 0
    def counter():
        nonlocal count
        count += 1
        return count
    return counter

class CounterClass:
    def __init__(self):
        self.count = 0
    
    def __call__(self):
        self.count += 1
        return self.count

closure_counter = make_counter_closure()
class_counter = CounterClass()

closure_time = timeit.timeit(closure_counter, number=1000000)
class_time = timeit.timeit(class_counter, number=1000000)

print(f"클로저 호출: {closure_time:.4f}초")
print(f"클래스 호출: {class_time:.4f}초")
```

✅ **성능 최적화 팁:**
- 지역 변수 활용: 루프 내에서 자주 접근하는 변수는 지역 변수로 복사
- 내장 함수 바인딩: 자주 사용하는 내장 함수는 지역 변수에 바인딩
- 적절한 자료구조: 목적에 맞는 자료구조 선택 (딕셔너리 활용)
- 스코프 레벨 최소화: 중첩 레벨이 낮을수록 접근 속도 향상
- 네임스페이스 접근 최적화: 긴 점 표기법 체인 최소화
- 컴파일 시간 바인딩: 함수 내 `global` 선언은 성능에 영향

<br/>

---

## **1️⃣1️⃣ 동적 스코프와 코드 생성**

파이썬에서 동적으로 스코프를 생성하고 조작하는 고급 기법이다.

```python
# 1. eval과 exec의 스코프
local_scope = {'x': 10, 'y': 20}
global_scope = {'print': print}

# 특정 스코프에서 코드 실행
result = eval('x + y', global_scope, local_scope)
print(result)  # 30

# 동적 코드 생성과 실행
code = compile('z = x + y', '<string>', 'exec')
exec(code, global_scope, local_scope)
print(local_scope['z'])  # 30

# 2. 동적 함수 생성
def create_function(parameter_name, body_code):
    """런타임에 함수 생성"""
    code = f"def dynamic_func({parameter_name}):\n    {body_code}"
    scope = {}
    exec(code, globals(), scope)
    return scope['dynamic_func']

# 동적 함수 생성 및 사용
multiply = create_function('x', 'return x * 10')
print(multiply(5))  # 50

# 3. 속성 접근과 동적 스코프
class DynamicScope:
    def __init__(self, **kwargs):
        for key, value in kwargs.items():
            setattr(self, key, value)
    
    def __getattr__(self, name):
        # 존재하지 않는 속성에 접근 시 동적 처리
        return f"동적 속성 {name} 생성됨"

scope = DynamicScope(x=1, y=2)
print(scope.x)    # 1
print(scope.z)    # "동적 속성 z 생성됨"

# 4. 메타프로그래밍과 스코프
def trace_calls(func):
    """함수 호출을 추적하는 데코레이터"""
    scope = {'original_func': func, 'calls': []}
    
    # 동적으로 래퍼 함수 생성
    code = """
def wrapper(*args, **kwargs):
    call_info = (args, kwargs)
    calls.append(call_info)
    return original_func(*args, **kwargs)
"""
    exec(code, {}, scope)
    scope['wrapper'].__name__ = func.__name__
    scope['wrapper'].__doc__ = func.__doc__
    
    return scope['wrapper']

@trace_calls
def greet(name):
    """인사말 반환"""
    return f"Hello, {name}!"

print(greet("Alice"))
print(greet("Bob"))
# 호출 정보 확인 (추적된 호출들)
print(greet.__closure__[1].cell_contents)
```

✅ **동적 스코프와 코드 생성 특징:**
- 런타임 평가: `eval`과 `exec`로 문자열 코드 실행
- 스코프 제어: 실행 환경의 스코프 명시적 제공
- 코드 컴파일: `compile` 함수로 코드 미리 컴파일
- 동적 함수 생성: 런타임에 함수 정의 생성
- 메타프로그래밍: 코드가 코드를 생성/조작
- 주의사항: 보안 위험성 (신뢰할 수 없는 코드 실행 금지)

<br/>

---

## **1️⃣2️⃣ 스코프와 컨텍스트 관리자**

컨텍스트 관리자를 사용한 스코프 관리와 리소스 제어이다.

```python
import contextlib

# 1. 기본 컨텍스트 관리자
class TempContext:
    def __init__(self, name):
        self.name = name
    
    def __enter__(self):
        print(f"{self.name} 컨텍스트 시작")
        return self  # 컨텍스트 관리자 객체 반환
    
    def __exit__(self, exc_type, exc_val, exc_tb):
        print(f"{self.name} 컨텍스트 종료")
        # 예외 정보가 있으면 처리
        if exc_type:
            print(f"예외 발생: {exc_val}")
            return True  # 예외 처리했음을 표시

# 사용
with TempContext("테스트") as ctx:
    print("컨텍스트 내부 코드 실행")
    # 예외 발생해도 __exit__에서 처리
    # raise ValueError("테스트 예외")

# 2. contextlib.contextmanager 데코레이터
@contextlib.contextmanager
def temp_scope(name):
    """임시 스코프를 생성하는 컨텍스트 관리자"""
    print(f"{name} 스코프 시작")
    scope_vars = {}  # 임시 스코프 변수
    
    try:
        yield scope_vars  # 컨텍스트 블록에 scope_vars 제공
        print(f"{name} 스코프 정상 종료")
    except Exception as e:
        print(f"{name} 스코프 예외 발생: {e}")
        raise
    finally:
        # 스코프 정리 작업
        print(f"{name} 스코프 정리")
        scope_vars.clear()

# 사용
with temp_scope("임시") as vars:
    vars['x'] = 100
    vars['y'] = 200
    print(f"스코프 내부 변수: {vars}")

# 3. 중첩 컨텍스트와 스코프
@contextlib.contextmanager
def outer_scope():
    print("외부 스코프 시작")
    outer_var = "외부"
    
    try:
        yield outer_var
    finally:
        print("외부 스코프 종료")

@contextlib.contextmanager
def inner_scope(outer_value):
    print("내부 스코프 시작")
    inner_var = f"{outer_value}-내부"
    
    try:
        yield inner_var
    finally:
        print("내부 스코프 종료")

# 중첩 사용
with outer_scope() as outer:
    print(f"외부 값: {outer}")
    
    with inner_scope(outer) as inner:
        print(f"내부 값: {inner}")

# 4. ExitStack으로 동적 컨텍스트 관리
def dynamic_contexts(contexts):
    with contextlib.ExitStack() as stack:
        results = []
        for ctx in contexts:
            # 각 컨텍스트 관리자 등록
            results.append(stack.enter_context(ctx))
        
        # 모든 컨텍스트가 활성화된 상태
        print(f"모든 컨텍스트 활성화: {results}")
        
        # 함수 종료 시 자동으로 모든 컨텍스트 종료
        # (역순으로 __exit__ 메서드 호출)

# 사용
contexts = [
    TempContext("컨텍스트1"),
    TempContext("컨텍스트2"),
    temp_scope("동적스코프")
]
dynamic_contexts(contexts)
```

✅ **컨텍스트 관리자와 스코프 특징:**
- 리소스 관리: 안전한 리소스 할당 및 해제
- 자동 정리: `finally` 블록과 유사한 확실한 정리
- 임시 스코프: 코드 블록에 한정된 임시 환경 제공
- 중첩 지원: 여러 컨텍스트 관리자 조합 가능
- 동적 관리: `ExitStack`으로 가변적인 컨텍스트 관리
- 예외 처리: 컨텍스트 내 예외 캡처 및 처리 가능

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- global 사용은 최소화: 함수 인자와 반환값 활용
- 함수는 가능한 순수 함수로 작성: 외부 상태 의존성 줄이기
- 클로저는 상태 관리에 유용: 적절히 활용하여 코드 추상화
- 네임스페이스 충돌 주의: 모듈과 패키지 활용
- 변수 이름 중복 피하기: 명확한 변수명 사용
- 스코프 명확히 이해: LEGB 규칙 숙지
- 적절한 변수 접근: 필요한 경우에만 nonlocal/global 사용
- 코드 가독성 유지: 복잡한 스코프 중첩 피하기
- 메모리 관리 고려: 순환 참조 주의
- 동적 스코프 생성 신중히: eval/exec 사용 시 보안 주의

<br/>

---
