# Python 데코레이터 개념 정리

---

## **1️⃣ 데코레이터 기초**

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

✅ **특징:**
- 함수 수정
- 코드 재사용
- 가독성 향상

<br/>

---

## **2️⃣ 매개변수가 있는 데코레이터**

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

✅ **특징:**
- 유연한 매개변수 처리
- 함수 반환값 처리
- 디버깅 용이

<br/>

---

## **3️⃣ 데코레이터에 인자 전달**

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

✅ **특징:**
- 데코레이터 설정
- 반복 실행
- 커스터마이징

<br/>

---

## **4️⃣ 클래스 데코레이터**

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

✅ **특징:**
- 객체지향적 접근
- 상태 유지
- 메서드 재사용

<br/>

---

## **5️⃣ 여러 데코레이터 사용**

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

✅ **특징:**
- 데코레이터 체이닝
- 순서 중요성
- HTML 태그 예시

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- functools.wraps 사용
- 문서화 유지
- 에러 처리 구현
- 성능 고려
- 가독성 유지
- 테스트 작성
- 재사용성 고려
