# Python 메타프로그래밍 개념 정리

---

## **1️⃣ 메타클래스 기초**

메타클래스는 클래스의 생성을 제어하는 "클래스의 클래스"이다.<br/>

```python
from typing import Dict, Any, Tuple, Type

class MyMetaclass(type):
    def __new__(cls, name: str, bases: Tuple[Type, ...], attrs: Dict[str, Any]) -> Type:
        """새로운 클래스를 생성할 때 호출되는 메서드
        
        Args:
            cls: 메타클래스 자신
            name: 생성될 클래스의 이름
            bases: 상속할 기본 클래스들
            attrs: 클래스 속성과 메서드 딕셔너리
            
        Returns:
            Type: 새로 생성된 클래스
        """
        # 클래스 생성 전 속성 수정
        print(f"Creating class: {name}")
        
        # 모든 메서드 이름을 대문자로 변환
        for attr_name, attr_value in list(attrs.items()):
            if callable(attr_value) and not attr_name.startswith('__'):
                attrs[attr_name.upper()] = attr_value
                del attrs[attr_name]
        
        # 새로운 속성 추가
        attrs['custom_attribute'] = f'Added by {cls.__name__}'
        attrs['META_INFO'] = {
            'name': name,
            'bases': bases,
            'created_by': cls.__name__
        }
        
        # 최종 클래스 생성
        return super().__new__(cls, name, bases, attrs)
    
    def __init__(cls, name: str, bases: Tuple[Type, ...], attrs: Dict[str, Any]) -> None:
        """클래스가 생성된 후 초기화 메서드
        
        Args:
            cls: 생성된 클래스
            name: 클래스 이름
            bases: 기본 클래스들
            attrs: 클래스 속성과 메서드
        """
        print(f"Initializing class: {name}")
        super().__init__(name, bases, attrs)
        
        # 클래스 초기화 후 속성 추가
        cls.initialized = True

# 메타클래스 사용
class MyClass(metaclass=MyMetaclass):
    def method(self) -> str:
        return "Original method"

# 결과 확인
print(MyClass.custom_attribute)  # 'Added by MyMetaclass'
print(MyClass.META_INFO)         # 메타 정보 딕셔너리
print(hasattr(MyClass, 'method'))  # False (대문자로 변환됨)
print(hasattr(MyClass, 'METHOD'))  # True

obj = MyClass()
print(obj.METHOD())  # "Original method"
```

<br/>

✅ **특징:**<br/>
- 클래스 생성 제어
- 속성 자동 추가
- 상속 관리
- 메서드 변환
- 메타 정보 부여
- 일관된 클래스 구조 보장

<br/>

### **메타클래스 작동 방식**

파이썬에서 메타클래스가 작동하는 방식과 활용 사례이다.<br/>

1. **클래스 정의 해석**: 파이썬이 `class` 구문을 만나면, 해당 클래스의 네임스페이스를 생성한다.
2. **바디 실행**: 클래스 바디가 실행되어 속성과 메서드가 네임스페이스에 추가된다.
3. **메타클래스 호출**: `metaclass`가 지정되어 있으면 해당 메타클래스를 호출하여 실제 클래스 객체를 생성한다.
4. **클래스 객체 생성**: 메타클래스의 `__new__`와 `__init__` 메서드가 호출되어 최종 클래스 객체가 완성된다.

```python
# 메타클래스 동작 과정 시각화
def trace_metaclass_call(name, bases, attrs):
    print(f"Step 1: 클래스 정의 - {name}")
    
    prepared_attrs = attrs.copy()
    print(f"Step 2: 속성 준비 - {list(prepared_attrs.keys())}")
    
    meta = type(name, bases, prepared_attrs)
    print(f"Step 3: 메타클래스 호출 - type({name}, {bases}, attrs)")
    
    print(f"Step 4: 클래스 객체 생성 완료 - {meta}")
    return meta

class TracedClass(metaclass=trace_metaclass_call):
    x = 1
    
    def method(self):
        return self.x
```

<br/>

---

## **2️⃣ 데코레이터와 메타클래스**

클래스 데코레이터를 사용하여 메타프로그래밍을 구현하는 방법이다.<br/>

```python
from typing import Callable, Type, Dict, Any, TypeVar, cast
import functools
import inspect

T = TypeVar('T')

def add_methods(cls: Type[T]) -> Type[T]:
    """클래스에 새로운 메서드를 추가하는 데코레이터
    
    Args:
        cls: 수정할 클래스
        
    Returns:
        Type[T]: 수정된 클래스
    """
    def new_method(self) -> str:
        """데코레이터에 의해 추가된 새로운 메서드"""
        return f"This is a new method added to {cls.__name__}"
    
    def get_info(self) -> Dict[str, Any]:
        """클래스 정보를 반환하는 메서드"""
        return {
            'class_name': cls.__name__,
            'methods': [name for name, member in inspect.getmembers(cls, inspect.isfunction)],
            'attributes': {name: value for name, value in cls.__dict__.items() 
                           if not name.startswith('__') and not callable(value)}
        }
    
    # 메서드 추가
    cls.new_method = new_method
    cls.get_info = get_info
    
    # 모든 메서드에 로깅 기능 추가
    for name, method in inspect.getmembers(cls, inspect.isfunction):
        if not name.startswith('__'):
            @functools.wraps(method)
            def wrapped_method(self, *args, _method=method, **kwargs):
                print(f"Calling {_method.__name__} on {cls.__name__}")
                result = _method(self, *args, **kwargs)
                print(f"Finished {_method.__name__}")
                return result
            
            setattr(cls, name, wrapped_method)
    
    # 클래스 정보 추가
    cls.DECORATED = True
    cls.__decorated_with__ = add_methods.__name__
    
    return cls

# 데코레이터 사용
@add_methods
class MyClass:
    def __init__(self, name: str) -> None:
        self.name = name
    
    def greet(self) -> str:
        return f"Hello, {self.name}"

# 사용 예시
obj = MyClass("John")
print(obj.greet())         # 로깅이 추가된 greet 메서드 호출
print(obj.new_method())    # 데코레이터에 의해 추가된 메서드
print(obj.get_info())      # 클래스 정보 조회
print(MyClass.DECORATED)   # True
```

<br/>

### **클래스 팩토리 패턴**

동적으로 클래스를 생성하는 팩토리 패턴이다.<br/>

```python
def create_class_with_validators(**validators):
    """검증 함수가 추가된 클래스를 생성하는 팩토리 함수
    
    Args:
        **validators: 필드명과 검증 함수 쌍
        
    Returns:
        Type: 생성된 클래스
    """
    class ValidatedClass:
        def __init__(self, **kwargs):
            for key, value in kwargs.items():
                if key in validators:
                    # 검증 함수 실행
                    if not validators[key](value):
                        raise ValueError(f"Invalid value for {key}: {value}")
                setattr(self, key, value)
    
        def __repr__(self):
            attributes = ', '.join(f"{k}={v!r}" for k, v in self.__dict__.items())
            return f"{self.__class__.__name__}({attributes})"
    
    ValidatedClass.__validators__ = validators
    return ValidatedClass

# 사용 예시
UserClass = create_class_with_validators(
    name=lambda x: isinstance(x, str) and len(x) >= 2,
    age=lambda x: isinstance(x, int) and 0 <= x <= 150,
    email=lambda x: isinstance(x, str) and '@' in x
)

# 유효한 값으로 객체 생성
user = UserClass(name="John", age=30, email="john@example.com")
print(user)

try:
    # 유효하지 않은 값으로 객체 생성
    invalid_user = UserClass(name="J", age=200, email="not-an-email")
except ValueError as e:
    print(f"Validation error: {e}")
```

<br/>

✅ **특징:**<br/>
- 메서드 동적 추가
- 클래스 수정
- 기능 확장
- 검증 로직 추가
- 로깅 자동화
- 메타데이터 관리

<br/>

---

## **3️⃣ 속성 접근 제어**

메타클래스와 디스크립터를 사용한 속성 접근 제어 방법이다.<br/>

```python
from typing import Dict, Any, Tuple, Type, Optional, Callable, Union, cast
import re

class ValidString(type):
    def __new__(cls, name: str, bases: Tuple[Type, ...], attrs: Dict[str, Any]) -> Type:
        """문자열 속성을 자동으로 검증하는 메타클래스
        
        Args:
            cls: 메타클래스 자신
            name: 생성될 클래스의 이름
            bases: 상속할 기본 클래스들
            attrs: 클래스 속성과 메서드 딕셔너리
            
        Returns:
            Type: 새로 생성된 클래스
        """
        # 문자열 속성 처리
        for key, value in list(attrs.items()):
            if isinstance(value, str) and not key.startswith('__'):
                # 공백 제거
                attrs[key] = value.strip()
                
                # 원본 값 보존
                attrs[f"_original_{key}"] = value
        
        # 속성 접근을 위한 특수 메서드 추가
        def __getattribute__(self, name):
            attr = super(cast(type, self).__class__, self).__getattribute__(name)
            if isinstance(attr, str) and not name.startswith('__'):
                print(f"Accessing string attribute: {name}")
            return attr
        
        attrs['__getattribute__'] = __getattribute__
        
        return super().__new__(cls, name, bases, attrs)

class MyClass(metaclass=ValidString):
    name = "  John Doe  "
    title = "  Developer  "
    description = """
        This is a
        multi-line description
        with extra whitespace.
    """

# 결과 확인
print(f"이름: '{MyClass.name}'")       # 'John Doe'
print(f"직함: '{MyClass.title}'")      # 'Developer'
print(f"설명: '{MyClass.description}'")  # 공백이 제거된 설명

# 원본 값 확인
print(f"원본 이름: '{MyClass._original_name}'")  # '  John Doe  '
```

<br/>

### **고급 속성 제어**

디스크립터와 프로퍼티를 사용한 고급 속성 제어 예시이다.<br/>

```python
class TypedProperty:
    """타입이 강제되는 속성 디스크립터"""
    
    def __init__(self, name: str, property_type: Type, default=None):
        self.name = f"_{name}"
        self.property_type = property_type
        self.default = default
    
    def __get__(self, instance, owner):
        if instance is None:
            return self
        return getattr(instance, self.name, self.default)
    
    def __set__(self, instance, value):
        if value is not None and not isinstance(value, self.property_type):
            raise TypeError(f"Expected {self.property_type.__name__}, got {type(value).__name__}")
        setattr(instance, self.name, value)

class ValidatedProperty:
    """검증 로직이 포함된 속성 디스크립터"""
    
    def __init__(self, name: str, validator: Callable[[Any], bool], error_msg: str = None):
        self.name = f"_{name}"
        self.validator = validator
        self.error_msg = error_msg or f"Invalid value for {name}"
    
    def __get__(self, instance, owner):
        if instance is None:
            return self
        return getattr(instance, self.name, None)
    
    def __set__(self, instance, value):
        if not self.validator(value):
            raise ValueError(self.error_msg)
        setattr(instance, self.name, value)

class User:
    # 타입이 강제되는 속성
    name = TypedProperty("name", str)
    age = TypedProperty("age", int, 0)
    
    # 검증 로직이 있는 속성
    email = ValidatedProperty("email", 
                             lambda x: isinstance(x, str) and "@" in x,
                             "유효한 이메일 주소가 아닙니다")
    
    level = ValidatedProperty("level",
                            lambda x: isinstance(x, int) and 1 <= x <= 10,
                            "레벨은 1-10 사이의 정수여야 합니다")

# 사용 예시
user = User()
user.name = "John"
user.age = 30
user.email = "john@example.com"
user.level = 5

print(f"사용자: {user.name}, {user.age}세")
print(f"이메일: {user.email}, 레벨: {user.level}")

try:
    user.email = "invalid-email"  # 오류 발생
except ValueError as e:
    print(f"오류: {e}")

try:
    user.age = "30"  # 오류 발생 (문자열은 int가 아님)
except TypeError as e:
    print(f"오류: {e}")
```

<br/>

✅ **특징:**<br/>
- 속성 자동 검증
- 데이터 정제
- 일관성 유지
- 타입 확인
- 접근 제한
- 변경 추적

<br/>

---

## **4️⃣ 동적 클래스 생성**

런타임에 필요에 따라 클래스를 동적으로 생성하는 방법이다.<br/>

```python
from typing import Dict, Any, List, Type, Callable, Optional, Union
import inspect
import functools

def create_model_class(name: str, fields: List[str], **methods) -> Type:
    """필드와 메서드를 갖는 모델 클래스를 동적으로 생성
    
    Args:
        name: 생성할 클래스 이름
        fields: 모델 필드 이름 목록
        **methods: 추가할 메서드 사전
        
    Returns:
        Type: 생성된 모델 클래스
    """
    # 초기화 메서드 정의
    def __init__(self, **kwargs):
        for field in fields:
            # 기본값은 None으로 설정
            setattr(self, field, kwargs.get(field))
        
        # 추가 필드 검증
        self._validate_fields()
    
    # 문자열 표현 메서드
    def __repr__(self):
        attrs = ', '.join(f"{f}={getattr(self, f)!r}" for f in fields)
        return f"{name}({attrs})"
    
    # 필드 검증 메서드
    def _validate_fields(self):
        for field in fields:
            validator_name = f"validate_{field}"
            if hasattr(self, validator_name):
                value = getattr(self, field)
                validator = getattr(self, validator_name)
                validator(value)
    
    # 속성 사전 생성
    attrs = {
        '__init__': __init__,
        '__repr__': __repr__,
        '_validate_fields': _validate_fields,
        'fields': fields,
        '__module__': __name__,
    }
    
    # 추가 메서드 적용
    attrs.update(methods)
    
    # 클래스 생성 및 반환
    return type(name, (), attrs)

# 사용 예시 1: 기본 사용자 모델
UserModel = create_model_class('User', ['name', 'email', 'age'])
user = UserModel(name='John', email='john@example.com', age=30)
print(user)  # User(name='John', email='john@example.com', age=30)

# 사용 예시 2: 검증 메서드가 있는 제품 모델
def validate_price(self, price):
    if price is not None and price < 0:
        raise ValueError("가격은 음수일 수 없습니다")

def get_display_price(self):
    if self.price is None:
        return "가격 미정"
    return f"${self.price:.2f}"

ProductModel = create_model_class(
    'Product', 
    ['name', 'price', 'category'],
    validate_price=validate_price,
    get_display_price=get_display_price
)

# 유효한 제품 생성
product = ProductModel(name="노트북", price=1299.99, category="전자제품")
print(product)
print(f"표시 가격: {product.get_display_price()}")

# 유효하지 않은 제품 생성 시도
try:
    invalid_product = ProductModel(name="오류 제품", price=-10)
except ValueError as e:
    print(f"유효성 검사 오류: {e}")
```

<br/>

### **ORM 모델 생성기**

ORM(Object-Relational Mapping) 스타일의 모델 클래스를 동적으로 생성하는 예시이다.<br/>

```python
def create_orm_model(table_name: str, **field_types) -> Type:
    """ORM 스타일 모델 클래스 생성
    
    Args:
        table_name: 테이블 이름
        **field_types: 필드명과 타입 사전
        
    Returns:
        Type: 생성된 ORM 모델 클래스
    """
    class Meta:
        db_table = table_name
    
    # 초기화 메서드
    def __init__(self, **kwargs):
        for field, _ in field_types.items():
            setattr(self, field, kwargs.get(field))
    
    # 데이터베이스 저장 메서드 (시뮬레이션)
    def save(self):
        print(f"INSERT INTO {table_name} ({', '.join(field_types.keys())}) VALUES (...)")
        return self
    
    # 조회 메서드 (시뮬레이션)
    @classmethod
    def get(cls, **conditions):
        condition_str = " AND ".join(f"{k}={v!r}" for k, v in conditions.items())
        print(f"SELECT * FROM {table_name} WHERE {condition_str}")
        # 실제로는 여기서 데이터베이스 조회 후 인스턴스 반환
        return cls(**conditions)
    
    # SQL 표현 생성
    def to_sql_values(self):
        values = []
        for field in field_types:
            value = getattr(self, field)
            if value is None:
                values.append("NULL")
            elif isinstance(value, (int, float)):
                values.append(str(value))
            else:
                values.append(f"'{value}'")
        
        return f"({', '.join(values)})"
    
    # 속성 사전 생성
    attrs = {
        '__init__': __init__,
        'save': save,
        'get': get,
        'to_sql_values': to_sql_values,
        'Meta': Meta,
        '__module__': __name__,
        '__field_types__': field_types,
    }
    
    # 클래스 생성
    return type(table_name, (), attrs)

# 사용 예시
User = create_orm_model(
    "users",
    id=int,
    username=str,
    email=str,
    age=int
)

# 인스턴스 생성 및 저장
user = User(username="john_doe", email="john@example.com", age=30)
user.save()

# 조회 시뮬레이션
found_user = User.get(username="john_doe")

# SQL 값 표현 출력
print(f"SQL 값: {user.to_sql_values()}")
```

<br/>

✅ **특징:**<br/>
- 동적 클래스 생성
- 필드 자동 설정
- 유연한 모델 정의
- 코드 생성 자동화
- 반복 작업 최소화
- 런타임 클래스 조작

<br/>

---

## **5️⃣ 속성 디스크립터**

속성의 접근과 수정을 제어하는 디스크립터 프로토콜이다.<br/>

```python
from typing import Any, Callable, Optional, Type, Dict, List, Union
import functools

class ValidatedField:
    """값 검증을 수행하는 디스크립터 클래스"""
    
    def __init__(self, validation_func: Callable[[Any], bool], error_message: Optional[str] = None):
        """디스크립터 초기화
        
        Args:
            validation_func: 유효성 검사 함수
            error_message: 오류 메시지
        """
        self.validation_func = validation_func
        self.error_message = error_message
        self.name = None  # 나중에 설정됨
        self._private_name = None
    
    def __set_name__(self, owner: Type, name: str) -> None:
        """클래스에 속성이 할당될 때 호출되는 메서드
        
        Args:
            owner: 소유 클래스
            name: 속성 이름
        """
        self.name = name
        self._private_name = f"_{name}"
    
    def __get__(self, instance: Any, owner: Type) -> Any:
        """속성 값을 가져올 때 호출
        
        Args:
            instance: 인스턴스 객체 (None이면 클래스에서 접근)
            owner: 소유 클래스
            
        Returns:
            Any: 속성 값
        """
        if instance is None:
            return self
        
        # 실제 값 반환 (저장된 값이 없으면 None)
        return getattr(instance, self._private_name, None)
    
    def __set__(self, instance: Any, value: Any) -> None:
        """속성 값을 설정할 때 호출
        
        Args:
            instance: 인스턴스 객체
            value: 설정할 값
            
        Raises:
            ValueError: 유효성 검사 실패 시
        """
        # 값 검증
        if not self.validation_func(value):
            message = self.error_message or f"Invalid value for {self.name}: {value}"
            raise ValueError(message)
        
        # 검증 통과 시 값 설정
        setattr(instance, self._private_name, value)

class LoggedAccess:
    """접근 로그를 남기는 디스크립터"""
    
    def __init__(self, name: Optional[str] = None):
        self.name = name
        self._private_name = None
        self.access_log: List[Dict[str, Any]] = []
    
    def __set_name__(self, owner: Type, name: str) -> None:
        self.name = self.name or name
        self._private_name = f"_{name}"
    
    def __get__(self, instance: Any, owner: Type) -> Any:
        if instance is None:
            return self
        
        import time
        
        value = getattr(instance, self._private_name, None)
        self.access_log.append({
            'operation': 'get',
            'timestamp': time.time(),
            'instance': instance,
            'value': value
        })
        
        print(f"Getting {self.name}: {value}")
        return value
    
    def __set__(self, instance: Any, value: Any) -> None:
        import time
        
        old_value = getattr(instance, self._private_name, None)
        setattr(instance, self._private_name, value)
        
        self.access_log.append({
            'operation': 'set',
            'timestamp': time.time(),
            'instance': instance,
            'old_value': old_value,
            'new_value': value
        })
        
        print(f"Setting {self.name}: {old_value} -> {value}")

class User:
    # 검증 디스크립터 사용
    name = ValidatedField(
        lambda x: isinstance(x, str) and len(x) >= 2,
        "이름은 2글자 이상이어야 합니다"
    )
    
    age = ValidatedField(
        lambda x: isinstance(x, int) and 0 <= x <= 150,
        "나이는 0-150 사이의 정수여야 합니다"
    )
    
    # 로깅 디스크립터 사용
    email = LoggedAccess()
    
    def __init__(self, name: str, age: int, email: str):
        self.name = name
        self.age = age
        self.email = email
    
    def __repr__(self) -> str:
        return f"User(name={self.name!r}, age={self.age}, email={self.email!r})"

# 사용 예시
try:
    user = User("John", 30, "john@example.com")
    print(user)
    
    # 로깅 디스크립터 테스트
    old_email = user.email  # 값 읽기 로그
    user.email = "new.john@example.com"  # 값 설정 로그
    
    # 유효성 검사 실패 테스트
    user.age = 200  # ValueError 발생
except ValueError as e:
    print(f"유효성 검사 오류: {e}")
```

<br/>

### **계산된 속성**

계산된 값을 속성처럼 사용할 수 있는 디스크립터 예시이다.<br/>

```python
class CalculatedProperty:
    """값을 동적으로 계산하는 속성 디스크립터"""
    
    def __init__(self, fget: Callable[[Any], Any], dependencies: Optional[List[str]] = None):
        """계산 속성 초기화
        
        Args:
            fget: 값을 계산하는 함수
            dependencies: 이 속성이 의존하는 다른 속성 목록
        """
        self.fget = fget
        self.dependencies = dependencies or []
        functools.update_wrapper(self, fget)
    
    def __get__(self, instance: Any, owner: Type) -> Any:
        if instance is None:
            return self
        
        # 계산 함수 호출하여 값 반환
        return self.fget(instance)

class Rectangle:
    def __init__(self, width: float, height: float):
        self.width = width
        self.height = height
    
    @CalculatedProperty
    def area(self) -> float:
        """사각형의 넓이"""
        return self.width * self.height
    
    @CalculatedProperty
    def perimeter(self) -> float:
        """사각형의 둘레"""
        return 2 * (self.width + self.height)
    
    @CalculatedProperty
    def diagonal(self) -> float:
        """사각형의 대각선 길이"""
        return (self.width ** 2 + self.height ** 2) ** 0.5
    
    def __repr__(self) -> str:
        return (f"Rectangle(width={self.width}, height={self.height}, "
                f"area={self.area}, perimeter={self.perimeter})")

# 사용 예시
rect = Rectangle(10, 5)
print(f"사각형: {rect}")
print(f"넓이: {rect.area}")
print(f"둘레: {rect.perimeter}")
print(f"대각선: {rect.diagonal}")

# 값 변경 후 계산된 속성 업데이트 확인
rect.width = 7
print(f"변경 후 넓이: {rect.area}")
```

<br/>

✅ **특징:**<br/>
- 속성 검증
- 접근 제어
- 데이터 보호
- 로깅 자동화
- 계산된 속성 지원
- 프로퍼티 패턴 확장

<br/>

---

## **주요 팁**
✅ **모범 사례:**<br/>
- 메타클래스는 신중하게 사용: 복잡한 메타프로그래밍은 코드 이해를 어렵게 만들 수 있으므로 필요한 경우에만 사용한다.
- 가독성을 고려한 설계: 메타프로그래밍을 적용해도 코드가 직관적으로 이해될 수 있도록 설계한다.
- 철저한 문서화: 메타프로그래밍 기법을 사용할 때는 동작 방식과 목적을 명확하게 문서화한다.
- 디버깅 고려: 복잡한 메타프로그래밍은 디버깅이 어려울 수 있으므로, 오류 메시지와 로깅을 충분히 제공한다.
- 표준 라이브러리 패턴 참고: 가능한 한 파이썬 표준 라이브러리의 패턴을 따라 일관성을 유지한다.
- 성능 영향 고려: 메타프로그래밍은 런타임 성능에 영향을 줄 수 있으므로 핫 코드 경로에서는 신중히 사용한다.
- 유지보수성 확보: 추후 유지보수가 용이하도록 복잡한 메타프로그래밍 로직은 분리하고 모듈화한다.
- 테스트 코드 작성: 메타프로그래밍으로 생성된 클래스와 속성에 대한 단위 테스트를 반드시 작성한다.
- 목적 명확화: 단순히 "멋져 보여서"가 아닌 실제 문제 해결을 위해 메타프로그래밍을 사용한다.
- 대안 고려: 데코레이터나 상속 같은 더 단순한 대안으로 목표를 달성할 수 있는지 검토한다.
- 버전 호환성 확인: 사용하는 메타프로그래밍 기법이 대상 파이썬 버전과 호환되는지 확인한다.
- 캡슐화 유지: 메타프로그래밍으로 인해 캡슐화가 깨지지 않도록 주의한다.

<br/>

---

## **6️⃣ 실용적인 활용 사례**

메타프로그래밍의 실용적인 활용 사례들이다.<br/>

```python
from typing import Dict, Any, List, Type, Callable, Optional, Set, TypeVar
import functools
import inspect
import json
import time

# 1. 싱글톤 패턴 구현
class Singleton(type):
    """싱글톤 클래스를 생성하는 메타클래스"""
    
    _instances: Dict[Type, Any] = {}
    
    def __call__(cls, *args, **kwargs):
        if cls not in cls._instances:
            cls._instances[cls] = super().__call__(*args, **kwargs)
        return cls._instances[cls]

class ConfigManager(metaclass=Singleton):
    """설정 관리자 (싱글톤)"""
    
    def __init__(self):
        self.config: Dict[str, Any] = {}
    
    def load(self, filename: str) -> None:
        """설정 파일 로드"""
        print(f"설정 로드: {filename}")
        with open(filename, 'r') as f:
            self.config = json.load(f)
    
    def get(self, key: str, default: Any = None) -> Any:
        """설정 값 조회"""
        return self.config.get(key, default)

# 2. 자동 등록 패턴
class Registry(type):
    """클래스를 자동으로 등록하는 메타클래스"""
    
    _registry: Dict[str, Type] = {}
    
    def __new__(cls, name, bases, attrs):
        new_cls = super().__new__(cls, name, bases, attrs)
        if name != 'PluginBase':  # 기본 클래스는 등록하지 않음
            cls._registry[name] = new_cls
        return new_cls
    
    @classmethod
    def get_registered_plugins(cls) -> Dict[str, Type]:
        """등록된 모든 플러그인 조회"""
        return cls._registry.copy()

class PluginBase(metaclass=Registry):
    """플러그인 기본 클래스"""
    
    def process(self, data: Any) -> Any:
        """데이터 처리 메서드"""
        raise NotImplementedError("플러그인에서 구현해야 합니다")

# 플러그인 구현
class TextPlugin(PluginBase):
    def process(self, data: str) -> str:
        return data.upper()

class NumberPlugin(PluginBase):
    def process(self, data: int) -> int:
        return data * 2

# 3. 메서드 인터셉터
def log_calls(cls):
    """클래스의 모든 메서드 호출을 로깅하는 데코레이터"""
    
    # 원본 메서드 추적
    original_methods = {}
    
    # 모든 메서드를 로깅으로 감싸기
    for name, method in inspect.getmembers(cls, inspect.isfunction):
        if not name.startswith('__'):
            original_methods[name] = method
            
            @functools.wraps(method)
            def wrapped(self, *args, _name=name, _method=method, **kwargs):
                print(f"[{time.strftime('%H:%M:%S')}] 호출: {cls.__name__}.{_name}(args={args}, kwargs={kwargs})")
                start = time.time()
                result = _method(self, *args, **kwargs)
                end = time.time()
                print(f"[{time.strftime('%H:%M:%S')}] 완료: {cls.__name__}.{_name} (소요시간: {end-start:.4f}초)")
                return result
                
            setattr(cls, name, wrapped)
    
    # 원본 메서드 저장
    cls._original_methods = original_methods
    return cls

@log_calls
class Database:
    def connect(self, uri: str) -> bool:
        print(f"데이터베이스 연결 중: {uri}")
        time.sleep(0.5)  # 연결 시간 시뮬레이션
        return True
    
    def query(self, sql: str) -> List[Dict[str, Any]]:
        print(f"쿼리 실행: {sql}")
        time.sleep(0.3)  # 쿼리 실행 시간 시뮬레이션
        return [{"id": 1, "name": "샘플 데이터"}]

# 사용 예시
if __name__ == "__main__":
    # 1. 싱글톤 패턴
    config1 = ConfigManager()
    config2 = ConfigManager()
    print(f"싱글톤 확인: {config1 is config2}")
    
    # 2. 자동 등록 패턴
    plugins = Registry.get_registered_plugins()
    print(f"등록된 플러그인: {list(plugins.keys())}")
    
    # 플러그인 사용
    for name, plugin_cls in plugins.items():
        plugin = plugin_cls()
        if name == "TextPlugin":
            result = plugin.process("hello world")
        elif name == "NumberPlugin":
            result = plugin.process(10)
        print(f"플러그인 {name} 결과: {result}")
    
    # 3. 메서드 인터셉터
    db = Database()
    db.connect("mysql://localhost:3306/mydb")
    results = db.query("SELECT * FROM users")
```

<br/>

✅ **메타프로그래밍 응용:**<br/>
- 설정 관리
- 플러그인 시스템
- ORM 구현
- API 자동화
- 코드 생성
- 검증 자동화
- 관점 지향 프로그래밍
- 도메인 특화 언어 구현

<br/>

---