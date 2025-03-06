# 파이썬 상속과 다형성

## 1. 상속 기초
클래스 간의 코드 재사용을 위한 메커니즘입니다.

```python
# 기본 상속
class Animal:
    def __init__(self, name):
        self.name = name
    
    def speak(self):
        pass

class Dog(Animal):
    def speak(self):
        return f"{self.name}가 멍멍!"

class Cat(Animal):
    def speak(self):
        return f"{self.name}가 야옹!"

dog = Dog("멍멍이")
print(dog.speak())  # 멍멍이가 멍멍!
```

## 2. 다중 상속

```python
class Flying:
    def fly(self):
        return "날 수 있음"

class Swimming:
    def swim(self):
        return "수영할 수 있음"

class Duck(Flying, Swimming):
    def __init__(self, name):
        self.name = name

duck = Duck("도널드")
print(duck.fly())   # 날 수 있음
print(duck.swim())  # 수영할 수 있음
```

## 3. super() 사용

```python
class Parent:
    def __init__(self, name):
        self.name = name
    
    def greet(self):
        return f"안녕, 나는 {self.name}"

class Child(Parent):
    def __init__(self, name, age):
        super().__init__(name)
        self.age = age
    
    def greet(self):
        return super().greet() + f", {self.age}살이야"

child = Child("영희", 10)
print(child.greet())  # 안녕, 나는 영희, 10살이야
```

## 4. 추상 클래스

```python
from abc import ABC, abstractmethod

class Shape(ABC):
    @abstractmethod
    def area(self):
        pass
    
    @abstractmethod
    def perimeter(self):
        pass

class Rectangle(Shape):
    def __init__(self, width, height):
        self.width = width
        self.height = height
    
    def area(self):
        return self.width * self.height
    
    def perimeter(self):
        return 2 * (self.width + self.height)
```

## 5. 메서드 오버라이딩

```python
class Vehicle:
    def start_engine(self):
        return "엔진 시동"

class ElectricCar(Vehicle):
    def start_engine(self):  # 메서드 오버라이딩
        return "전기 모터 작동"

car = ElectricCar()
print(car.start_engine())  # 전기 모터 작동
```

## 6. isinstance와 issubclass

```python
# 인스턴스 타입 확인
dog = Dog("멍멍이")
print(isinstance(dog, Dog))      # True
print(isinstance(dog, Animal))   # True

# 클래스 관계 확인
print(issubclass(Dog, Animal))   # True
print(issubclass(Dog, Cat))      # False
```

## 7. 믹스인(Mixin) 패턴

```python
class JSONMixin:
    def to_json(self):
        import json
        return json.dumps(self.__dict__)

class User(JSONMixin):
    def __init__(self, name, age):
        self.name = name
        self.age = age

user = User("홍길동", 30)
print(user.to_json())  # {"name": "홍길동", "age": 30}
```

## 주요 팁
- 단일 상속 우선 사용
- 다중 상속 시 MRO(Method Resolution Order) 고려
- 추상 클래스로 인터페이스 정의
- super() 활용하여 부모 클래스 메서드 호출
- 적절한 메서드 오버라이딩으로 다형성 구현
