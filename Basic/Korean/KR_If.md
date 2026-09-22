# Python 조건문(If) 개념 정리

---

## **1️⃣ if문이란?**

if문은 특정 조건에 따라 다른 코드를 실행하게 하는 제어문이다. 조건이 참(True)일 때와 거짓(False)일 때 서로 다른 코드를 실행할 수 있다.

```python
# 기본 if문 구조
if 조건:
    # 조건이 참일 때 실행할 코드
    수행할_문장1
    수행할_문장2
else:
    # 조건이 거짓일 때 실행할 코드
    수행할_문장A
    수행할_문장B
```

✅ **주의사항:** 
- 콜론(:) 필수
- 들여쓰기 필수 (보통 4칸 공백 사용)
- 들여쓰기는 일관성 있게 사용

<br/>

---

## **2️⃣ 조건문 작성하기**

```python
# 비교 연산자 사용
x = 10
if x > 0:
    print("양수입니다")

# 논리 연산자 사용
age = 25
money = 5000
if age >= 20 and money >= 10000:
    print("입장 가능")

# in, not in 연산자
fruits = ['apple', 'banana', 'orange']
if 'apple' in fruits:
    print("사과가 있습니다")
```

✅ **주요 연산자:**
- 비교: `<`, `>`, `==`, `!=`, `>=`, `<=`
- 논리: `and`, `or`, `not`
- 멤버십: `in`, `not in`

<br/>

---

## **3️⃣ elif 사용하기**

```python
# 여러 조건 처리
score = 85
if score >= 90:
    grade = 'A'
elif score >= 80:
    grade = 'B'
elif score >= 70:
    grade = 'C'
else:
    grade = 'D'

# 중첩 조건문
if score >= 60:
    if score >= 90:
        grade = 'A'
    else:
        grade = 'B'
else:
    grade = 'F'
```

✅ **elif 특징:**
- 여러 개의 조건 처리 가능
- if문 다음에만 사용 가능
- else문 이전에 위치

<br/>

---

## **4️⃣ 조건부 표현식**

```python
# 일반적인 if-else문
if score >= 60:
    message = "합격"
else:
    message = "불합격"

# 조건부 표현식
message = "합격" if score >= 60 else "불합격"

# 중첩 조건부 표현식
grade = 'A' if score >= 90 else 'B' if score >= 80 else 'C'
```

✅ **장점:**
- 코드 간결성
- 가독성 향상
- 한 줄로 표현 가능

<br/>

---

## **5️⃣ pass 문**

```python
# 아무것도 하지 않을 때
if condition:
    pass
else:
    print("조건이 거짓일 때 실행")

# 함수나 클래스 정의시 임시 코드
def my_function():
    pass

class MyClass:
    pass
```

✅ **pass 사용:**
- 임시 코드 작성 시
- 조건문에서 실행할 코드가 없을 때
- 구문적으로 문장이 필요하지만 프로그램 실행에는 영향을 주지 않을 때

<br/>

---

## **6️⃣ 조건식을 값으로 활용하기**

파이썬에서는 조건식 자체를 값으로 활용할 수 있다.

```python
# 불리언 값을 정수로 활용
is_valid = True
count = 10 + is_valid  # 11 (True는 1로 계산됨)

# 조건식을 계산식에 활용
value = 100
is_greater_than_50 = value > 50  # True
factor = 2 if is_greater_than_50 else 0.5
result = value * factor  # 200

# 조건식과 리스트 컴프리헨션
numbers = [1, 2, 3, 4, 5]
evens = [n for n in numbers if n % 2 == 0]  # [2, 4]
odds = [n for n in numbers if n % 2 != 0]   # [1, 3, 5]
```

✅ **특징:**
- True는 정수 1, False는 정수 0으로 평가됨
- 함수형 프로그래밍 패턴에 유용
- 리스트, 딕셔너리 컴프리헨션과 조합 가능

<br/>

---

## **7️⃣ match-case 문 (Python 3.10+)**

Python 3.10부터 도입된 `match-case` 문은 다른 언어의 switch-case와 유사하지만 훨씬 강력하다.

```python
# 기본 match-case 사용법
status = 404

match status:
    case 200:
        print("OK")
    case 404:
        print("Not Found")
    case 500:
        print("Server Error")
    case _:  # 기본값(default)
        print("Unknown status")

# 패턴 매칭 활용
def process_command(command):
    match command.split():
        case ["quit"]:
            print("종료합니다")
            return True
        case ["help"]:
            print("도움말을 표시합니다")
        case ["add", *items]:
            print(f"추가 항목: {items}")
        case ["delete", item]:
            print(f"삭제 항목: {item}")
        case _:
            print("알 수 없는 명령어입니다")
    return False

# 데이터 구조 매칭
def process_point(point):
    match point:
        case (0, 0):
            print("원점")
        case (0, y):
            print(f"Y축 지점: {y}")
        case (x, 0):
            print(f"X축 지점: {x}")
        case (x, y) if x == y:
            print(f"대각선 지점: {x}")
        case (x, y):
            print(f"일반 지점: ({x}, {y})")

# 클래스 매칭
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y

def classify_point(obj):
    match obj:
        case Point(x=0, y=0):
            print("원점")
        case Point(x=0, y=y):
            print(f"Y축 지점: {y}")
        case Point(x=x, y=0):
            print(f"X축 지점: {x}")
        case Point(x=x, y=y) if x == y:
            print(f"대각선 지점: {x}")
        case Point():
            print(f"일반 Point: ({obj.x}, {obj.y})")
        case _:
            print("Point 객체 아님")
```

✅ **match-case의 장점:**
- 다양한 패턴 매칭 지원
- 구조 분해 할당 내장
- 리스트, 튜플, 객체 매칭 가능
- 가드 절(guard clause) 지원
- 코드의 가독성 향상

<br/>

---

## **8️⃣ 효율적인 조건문 작성 패턴**

조건문을 효율적으로 작성하는 방법들이다.

### 1. 조기 반환 패턴

```python
# 중첩 if문 사용
def process_data(data):
    if data:
        if isinstance(data, list):
            if len(data) > 0:
                return sum(data)
            else:
                return 0
        else:
            return None
    else:
        return None

# 조기 반환을 사용한 개선
def process_data_improved(data):
    if not data:
        return None
    if not isinstance(data, list):
        return None
    if len(data) == 0:
        return 0
    return sum(data)
```

### 2. 디스패치 테이블 패턴

```python
# if-elif 체인 사용
def perform_operation(operation, a, b):
    if operation == 'add':
        return a + b
    elif operation == 'subtract':
        return a - b
    elif operation == 'multiply':
        return a * b
    elif operation == 'divide':
        return a / b if b != 0 else None
    else:
        return None

# 디스패치 테이블을 사용한 개선
def add(a, b): return a + b
def subtract(a, b): return a - b
def multiply(a, b): return a * b
def divide(a, b): return a / b if b != 0 else None

operations = {
    'add': add,
    'subtract': subtract,
    'multiply': multiply,
    'divide': divide
}

def perform_operation_improved(operation, a, b):
    if operation not in operations:
        return None
    return operations[operation](a, b)
```

### 3. 가드 절(Guard Clause) 패턴

```python
def calculate_discount(order_total, user_status):
    # 복잡한 중첩 조건문
    if user_status == 'premium':
        if order_total >= 100:
            discount = 0.2
        else:
            discount = 0.1
    elif user_status == 'regular':
        if order_total >= 200:
            discount = 0.15
        else:
            discount = 0.05
    else:
        discount = 0
    
    return order_total * (1 - discount)

# 가드 절을 사용한 개선
def calculate_discount_improved(order_total, user_status):
    # 기본값 설정
    discount = 0
    
    # 프리미엄 회원 처리
    if user_status == 'premium':
        discount = 0.1
        if order_total >= 100:
            discount = 0.2
        return order_total * (1 - discount)
    
    # 일반 회원 처리
    if user_status == 'regular':
        discount = 0.05
        if order_total >= 200:
            discount = 0.15
        return order_total * (1 - discount)
    
    # 비회원 처리
    return order_total
```

✅ **효율적인 조건문 패턴 특징:**
- 중첩 깊이를 줄여 가독성 향상
- 유지보수 용이성 증가
- 성능 향상 (불필요한 조건 검사 방지)
- 코드 중복 감소
- 확장성 증가

<br/>

---

## **9️⃣ 조건문과 성능 최적화**

### 1. 단락 평가(Short-circuit Evaluation) 활용

```python
# 효율적인 단락 평가
def is_valid_user(user):
    # user가 None이면 user_id 접근 전에 False 반환
    return user is not None and user.get('id') is not None

# 데이터베이스 조회는 비용이 높은 작업이므로 마지막에 배치
def can_access_resource(user, resource_id):
    if not user:
        return False
    if not resource_id:
        return False
    if not user.is_active:
        return False
    # 비용이 높은 DB 조회는 다른 조건을 만족한 후에 마지막으로 수행
    return database.has_permission(user.id, resource_id)
```

### 2. 조건 순서 최적화

```python
# 조건 검사 순서가 중요한 상황
def process_event(event):
    # 1. 가장 자주 발생하는 조건을 먼저 검사 (빈도 기반 최적화)
    if event.type == 'COMMON_EVENT':
        return handle_common_event(event)
    
    # 2. 계산 비용이 적은 조건을 먼저 검사 (비용 기반 최적화)
    if not is_valid_format(event):  # 간단한 형식 검사
        return {'error': 'Invalid format'}
    
    # 3. 복잡한 검증 로직은 나중에 실행
    if not is_authorized(event):  # 복잡한 권한 검사
        return {'error': 'Unauthorized'}
    
    # 4. 데이터베이스 조회 같은 비용이 높은 작업은 마지막에
    return process_in_database(event)
```

### 3. 목적에 맞는 자료구조 선택

```python
# 리스트를 사용한 멤버십 검사 (O(n) 시간 복잡도)
valid_statuses = ['active', 'pending', 'suspended']
if user_status in valid_statuses:
    process_user()

# 세트를 사용한 멤버십 검사 (O(1) 시간 복잡도)
valid_statuses = {'active', 'pending', 'suspended'}
if user_status in valid_statuses:
    process_user()

# 딕셔너리를 사용한 조건 분기 (O(1) 접근)
handlers = {
    'active': handle_active_user,
    'pending': handle_pending_user,
    'suspended': handle_suspended_user
}

if user_status in handlers:
    handlers[user_status](user)
```

✅ **성능 최적화 원칙:**
- 계산 비용이 낮은 조건을 먼저 검사
- 발생 빈도가 높은 조건을 먼저 검사
- 적절한 자료구조 선택 (리스트 vs 집합 vs 딕셔너리)
- 단락 평가를 활용하여 불필요한 연산 방지
- 조건문보다 디스패치 테이블이 효율적인 경우 고려

<br/>

---

## **🔟 실전 응용 패턴**

### 1. 설정 값 폴백 체인

```python
# 설정 값을 읽는 예시 (환경변수 → 설정 파일 → 기본값)
def get_config(key, default=None):
    # 환경 변수에서 먼저 확인
    env_var = os.environ.get(f'APP_{key.upper()}')
    if env_var is not None:
        return env_var
    
    # 설정 파일에서 확인
    if config and key in config:
        return config[key]
    
    # 기본값 사용
    return default
```

### 2. 유효성 검사와 예외 처리

```python
def calculate_investment_return(principal, rate, years):
    # 입력값 유효성 검사
    if not isinstance(principal, (int, float)) or principal <= 0:
        raise ValueError("원금은 양수여야 합니다")
    
    if not isinstance(rate, (int, float)) or rate < 0:
        raise ValueError("이율은 0 이상이어야 합니다")
    
    if not isinstance(years, (int, float)) or years <= 0:
        raise ValueError("기간은 양수여야 합니다")
    
    # 계산 로직
    return principal * ((1 + rate/100) ** years)
```

### 3. 상태 기계(State Machine) 구현

```python
class OrderState:
    CREATED = 'created'
    PAID = 'paid'
    SHIPPED = 'shipped'
    DELIVERED = 'delivered'
    CANCELED = 'canceled'

class Order:
    def __init__(self):
        self.state = OrderState.CREATED
    
    def pay(self):
        if self.state == OrderState.CREATED:
            self.state = OrderState.PAID
            return True
        return False
    
    def ship(self):
        if self.state == OrderState.PAID:
            self.state = OrderState.SHIPPED
            return True
        return False
    
    def deliver(self):
        if self.state == OrderState.SHIPPED:
            self.state = OrderState.DELIVERED
            return True
        return False
    
    def cancel(self):
        if self.state in (OrderState.CREATED, OrderState.PAID):
            self.state = OrderState.CANCELED
            return True
        return False
```

### 4. 컨텍스트 관리자와 조건부 실행

```python
from contextlib import contextmanager

@contextmanager
def conditionally_log(condition, logger):
    """조건부 로깅을 위한 컨텍스트 관리자"""
    if condition:
        logger.info("작업 시작")
        try:
            yield
            logger.info("작업 성공 완료")
        except Exception as e:
            logger.error(f"작업 실패: {e}")
            raise
    else:
        yield  # 로깅 없이 실행

# 사용 예시
import logging
logger = logging.getLogger('app')

debug_mode = True
with conditionally_log(debug_mode, logger):
    # 작업 수행
    result = process_data()
```

✅ **실전 패턴 장점:**
- 코드 재사용성 증가
- 오류 처리 개선
- 유지보수 용이성 향상
- 가독성 및 확장성 증가
- 상황별 적절한 대응 가능

<br/>

---
