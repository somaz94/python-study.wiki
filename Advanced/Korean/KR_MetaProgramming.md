# Python 메타프로그래밍 개념 정리

## **1️⃣ 메타클래스 기초**

메타클래스는 클래스의 생성을 제어하는 "클래스의 클래스"입니다.

```python
class MyMetaclass(type):
    def __new__(cls, name, bases, attrs):
        # 클래스 속성 수정
        attrs['custom_attribute'] = 'Added by metaclass'
        return super().__new__(cls, name, bases, attrs)

class MyClass(metaclass=MyMetaclass):
    pass

print(MyClass.custom_attribute)  # 'Added by metaclass'
```

✅ **특징:**
- 클래스 생성 제어
- 속성 자동 추가
- 상속 관리

<br/>

---

## **2️⃣ 데코레이터와 메타클래스**

```python
def add_methods(cls):
    def new_method(self):
        return "This is a new method"
    
    cls.new_method = new_method
    return cls

@add_methods
class MyClass:
    pass

obj = MyClass()
print(obj.new_method())  # "This is a new method"
```

✅ **특징:**
- 메서드 동적 추가
- 클래스 수정
- 기능 확장

<br/>

---

## **3️⃣ 속성 접근 제어**

```python
class ValidString(type):
    def __new__(cls, name, bases, attrs):
        # 문자열 속성 검증
        for key, value in attrs.items():
            if isinstance(value, str):
                attrs[key] = value.strip()
        return super().__new__(cls, name, bases, attrs)

class MyClass(metaclass=ValidString):
    name = "  John Doe  "
    title = "  Developer  "

print(MyClass.name)   # "John Doe"
print(MyClass.title)  # "Developer"
```

✅ **특징:**
- 속성 자동 검증
- 데이터 정제
- 일관성 유지

<br/>

---

## **4️⃣ 동적 클래스 생성**

```python
def create_model_class(name, fields):
    def __init__(self, **kwargs):
        for field in fields:
            setattr(self, field, kwargs.get(field))
    
    return type(name, (), {
        '__init__': __init__,
        'fields': fields
    })

# 사용 예시
UserModel = create_model_class('User', ['name', 'email', 'age'])
user = UserModel(name='John', email='john@example.com', age=30)
```

✅ **특징:**
- 동적 클래스 생성
- 필드 자동 설정
- 유연한 모델 정의

<br/>

---

## **5️⃣ 속성 디스크립터**

```python
class ValidatedField:
    def __init__(self, validation_func):
        self.validation_func = validation_func
        self.name = None

    def __get__(self, instance, owner):
        if instance is None:
            return self
        return instance.__dict__.get(self.name)

    def __set__(self, instance, value):
        if not self.validation_func(value):
            raise ValueError(f"Invalid value for {self.name}")
        instance.__dict__[self.name] = value

class User:
    name = ValidatedField(lambda x: isinstance(x, str) and len(x) >= 2)
    age = ValidatedField(lambda x: isinstance(x, int) and 0 <= x <= 150)
```

✅ **특징:**
- 속성 검증
- 접근 제어
- 데이터 보호

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 메타클래스는 신중하게 사용
- 가독성을 고려한 설계
- 문서화 철저히 하기
- 디버깅 고려
- 표준 라이브러리 패턴 참고
- 성능 영향 고려
- 유지보수성 확보
- 테스트 코드 작성

<br/>

---