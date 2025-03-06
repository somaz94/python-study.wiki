# 파이썬 데코레이터

## 1. 데코레이터 기초
데코레이터는 함수나 클래스의 동작을 수정하거나 확장하는 방법입니다.

```python
# 기본 데코레이터
def my_decorator(func):
    def wrapper():
        print("함수 실행 전")
        func()
        print("함수 실행 후")
    return wrapper

# 데코레이터 사용
@my_decorator
def say_hello():
    print("Hello!")

say_hello()
# 출력:
# 함수 실행 전
# Hello!
# 함수 실행 후
```

## 2. 매개변수가 있는 데코레이터

```python
def with_params(func):
    def wrapper(*args, **kwargs):
        print(f"매개변수: {args}, {kwargs}")
        return func(*args, **kwargs)
    return wrapper

@with_params
def add(a, b):
    return a + b

print(add(3, 4))  # 매개변수: (3, 4), {}
                  # 7
```

## 3. 데코레이터에 인자 전달

```python
def repeat(times):
    def decorator(func):
        def wrapper(*args, **kwargs):
            for _ in range(times):
                result = func(*args, **kwargs)
            return result
        return wrapper
    return decorator

@repeat(times=3)
def greet(name):
    print(f"Hello {name}")

greet("Alice")  # "Hello Alice" 3번 출력
```

## 4. 클래스 데코레이터

```python
class Timer:
    def __init__(self, func):
        self.func = func
        
    def __call__(self, *args, **kwargs):
        import time
        start = time.time()
        result = self.func(*args, **kwargs)
        end = time.time()
        print(f"실행 시간: {end - start}초")
        return result

@Timer
def slow_function():
    import time
    time.sleep(1)

slow_function()  # 실행 시간: 1.001초
```

## 5. 여러 데코레이터 사용

```python
def bold(func):
    def wrapper():
        return f"<b>{func()}</b>"
    return wrapper

def italic(func):
    def wrapper():
        return f"<i>{func()}</i>"
    return wrapper

@bold
@italic
def hello():
    return "Hello, World!"

print(hello())  # <b><i>Hello, World!</i></b>
```

## 6. 실용적인 예제

### 로깅 데코레이터
```python
import logging

def log_function_call(func):
    def wrapper(*args, **kwargs):
        logging.info(f"Calling {func.__name__}")
        result = func(*args, **kwargs)
        logging.info(f"Finished {func.__name__}")
        return result
    return wrapper

@log_function_call
def process_data():
    print("Processing...")
```

### 캐싱 데코레이터
```python
def memoize(func):
    cache = {}
    def wrapper(*args):
        if args not in cache:
            cache[args] = func(*args)
        return cache[args]
    return wrapper

@memoize
def fibonacci(n):
    if n < 2:
        return n
    return fibonacci(n-1) + fibonacci(n-2)
```

## 주요 팁
- 함수의 동작을 수정할 때 사용
- 코드 재사용성 향상
- 관심사 분리에 유용
- 과도한 중첩은 피하기
- functools.wraps로 메타데이터 보존
