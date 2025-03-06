## **1️⃣ 클래스(Class)란?**

클래스는 객체를 생성하기 위한 템플릿입니다. 데이터와 이를 처리하는 메서드를 하나의 단위로 묶어 관리할 수 있습니다.

```python
# 기본 클래스 구조
class Calculator:
    # 생성자
    def __init__(self):
        self.result = 0
    
    # 메서드
    def add(self, num):
        self.result += num
        return self.result
```

## **2️⃣ 객체와 인스턴스**

```python
# 객체 생성
calc = Calculator()  # calc는 Calculator의 인스턴스

# 객체 사용
calc.add(5)  # 메서드 호출
print(calc.result)  # 속성 접근
```

## **3️⃣ 생성자와 소멸자**

```python
class Person:
    # 생성자
    def __init__(self, name):
        self.name = name
        print(f"{name} 객체가 생성됨")
    
    # 소멸자
    def __del__(self):
        print(f"{self.name} 객체가 제거됨")
```

## **4️⃣ 상속**

```python
# 부모 클래스
class Animal:
    def __init__(self, name):
        self.name = name
    
    def speak(self):
        pass

# 자식 클래스
class Dog(Animal):
    def speak(self):
        return f"{self.name}가 멍멍!"

# 자식 클래스
class Cat(Animal):
    def speak(self):
        return f"{self.name}가 야옹!"
```

## **5️⃣ 캡슐화**

```python
class BankAccount:
    def __init__(self):
        self.__balance = 0  # private 변수
    
    # getter 메서드
    def get_balance(self):
        return self.__balance
    
    # setter 메서드
    def set_balance(self, amount):
        if amount >= 0:
            self.__balance = amount
```

## **6️⃣ 클래스 메서드와 정적 메서드**

```python
class MyClass:
    count = 0  # 클래스 변수
    
    def __init__(self):
        MyClass.count += 1
    
    @classmethod
    def get_count(cls):  # 클래스 메서드
        return cls.count
    
    @staticmethod
    def utility_method():  # 정적 메서드
        return "유틸리티 기능"
```

✅ **클래스 작성 Tip:**
- 클래스명은 파스칼 케이스(PascalCase) 사용
- 인스턴스 메서드의 첫 매개변수는 항상 self
- private 속성은 이름 앞에 __ 추가
- 상속보다 컴포지션 선호
- docstring으로 문서화
