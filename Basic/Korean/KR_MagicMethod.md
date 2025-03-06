# 파이썬 매직 메서드

## 1. 기본 매직 메서드
객체의 기본 동작을 정의하는 특별한 메서드들입니다.

```python
class Number:
    def __init__(self, value):  # 초기화
        self.value = value
    
    def __str__(self):         # 문자열 표현
        return f"Number({self.value})"
    
    def __repr__(self):        # 개발자를 위한 문자열 표현
        return f"Number({self.value})"

num = Number(42)
print(str(num))    # Number(42)
print(repr(num))   # Number(42)
```

## 2. 연산자 오버로딩

```python
class Vector:
    def __init__(self, x, y):
        self.x = x
        self.y = y
    
    def __add__(self, other):      # + 연산자
        return Vector(self.x + other.x, self.y + other.y)
    
    def __sub__(self, other):      # - 연산자
        return Vector(self.x - other.x, self.y - other.y)
    
    def __mul__(self, scalar):     # * 연산자
        return Vector(self.x * scalar, self.y * scalar)
    
    def __eq__(self, other):       # == 연산자
        return self.x == other.x and self.y == other.y

v1 = Vector(1, 2)
v2 = Vector(3, 4)
v3 = v1 + v2      # Vector(4, 6)
```

## 3. 컨테이너 동작 정의

```python
class MyList:
    def __init__(self, items):
        self.items = items
    
    def __len__(self):            # len() 함수
        return len(self.items)
    
    def __getitem__(self, index): # 인덱싱
        return self.items[index]
    
    def __setitem__(self, index, value): # 항목 설정
        self.items[index] = value
    
    def __contains__(self, item): # in 연산자
        return item in self.items

lst = MyList([1, 2, 3])
print(len(lst))    # 3
print(lst[0])      # 1
print(2 in lst)    # True
```

## 4. 객체 생명주기 관련

```python
class Resource:
    def __init__(self):
        print("리소스 초기화")
    
    def __del__(self):           # 소멸자
        print("리소스 정리")
    
    def __enter__(self):         # with 문 시작
        print("컨텍스트 시작")
        return self
    
    def __exit__(self, type, value, traceback): # with 문 종료
        print("컨텍스트 종료")

with Resource() as r:
    print("리소스 사용 중")
```

## 5. 속성 접근 제어

```python
class Person:
    def __init__(self, name):
        self._name = name
    
    def __getattr__(self, name):  # 존재하지 않는 속성 접근
        return f"{name}은 존재하지 않는 속성입니다."
    
    def __setattr__(self, name, value):  # 속성 설정
        print(f"{name} 속성을 {value}로 설정")
        super().__setattr__(name, value)
    
    def __delattr__(self, name):  # 속성 삭제
        print(f"{name} 속성 삭제")
        super().__delattr__(name)

p = Person("홍길동")
print(p.age)       # age은 존재하지 않는 속성입니다.
```

## 6. 호출 가능 객체

```python
class Multiplier:
    def __init__(self, factor):
        self.factor = factor
    
    def __call__(self, x):      # 객체를 함수처럼 호출
        return x * self.factor

double = Multiplier(2)
print(double(5))   # 10
```

## 7. 비교 연산자

```python
class Grade:
    def __init__(self, score):
        self.score = score
    
    def __lt__(self, other):    # <
        return self.score < other.score
    
    def __le__(self, other):    # <=
        return self.score <= other.score
    
    def __gt__(self, other):    # >
        return self.score > other.score
    
    def __ge__(self, other):    # >=
        return self.score >= other.score

g1 = Grade(90)
g2 = Grade(85)
print(g1 > g2)    # True
```

## 주요 팁
- `__init__`과 `__str__`은 가장 기본적으로 구현
- 연산자 오버로딩은 직관적으로 사용
- 컨테이너 타입은 `__len__`과 `__getitem__` 구현
- 리소스 관리는 `__enter__`와 `__exit__` 사용
- 속성 접근 제어는 신중하게 사용
