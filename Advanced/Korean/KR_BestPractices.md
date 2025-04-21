# Python Best Pratices 사례

---

## **1️⃣ 코드 스타일과 구조**

명확하고 일관된 코드 작성 방법을 설명합니다.

```python
# 1. 명확한 변수명과 함수명 사용
# 나쁜 예
def f(x):
    return x * 2

# 좋은 예
def double_number(number: int) -> int:
    return number * 2

# 2. 클래스 구조화
class User:
    """사용자 정보를 관리하는 클래스"""
    
    def __init__(self, name: str, email: str):
        self.name = name
        self.email = email
    
    @property
    def display_name(self) -> str:
        return f"{self.name} <{self.email}>"
```

✅ **특징:**
- 명확한 이름 사용
- 타입 힌트 활용
- 문서화 주석 추가

<br/>

---

## **2️⃣ 에러 처리**

```python
from typing import Any, Dict, Optional
import logging

class CustomError(Exception):
    """사용자 정의 예외"""
    def __init__(self, message: str, error_code: int):
        self.message = message
        self.error_code = error_code
        super().__init__(self.message)

def safe_operation(func):
    """에러 처리 데코레이터"""
    def wrapper(*args, **kwargs) -> Dict[str, Any]:
        try:
            result = func(*args, **kwargs)
            return {'success': True, 'data': result}
        except CustomError as e:
            logging.error(f"Custom error: {e.message}")
            return {
                'success': False,
                'error': e.message,
                'error_code': e.error_code
            }
        except Exception as e:
            logging.exception("Unexpected error occurred")
            return {
                'success': False,
                'error': str(e),
                'error_code': 500
            }
    return wrapper
```

✅ **특징:**
- 커스텀 예외 정의
- 로깅 활용
- 데코레이터 패턴 사용

<br/>

---

## **3️⃣ 설정 관리**

```python
from dataclasses import dataclass
from typing import Optional
import yaml
import os

@dataclass
class DatabaseConfig:
    host: str
    port: int
    username: str
    password: str
    database: str

@dataclass
class AppConfig:
    debug: bool
    secret_key: str
    db: DatabaseConfig

class ConfigManager:
    _instance = None
    
    def __new__(cls):
        if cls._instance is None:
            cls._instance = super().__new__(cls)
        return cls._instance
    
    def __init__(self):
        self.config = self.load_config()
    
    def load_config(self) -> AppConfig:
        env = os.getenv('APP_ENV', 'development')
        config_path = f'config/{env}.yml'
        
        with open(config_path) as f:
            config_data = yaml.safe_load(f)
        
        return AppConfig(
            debug=config_data['debug'],
            secret_key=config_data['secret_key'],
            db=DatabaseConfig(**config_data['database'])
        )
```

✅ **특징:**
- 데이터클래스 활용
- 싱글톤 패턴 구현
- 환경별 설정 분리

<br/>

---

## **4️⃣ 테스트 작성**

```python
import pytest
from typing import List, Dict

class Calculator:
    def add(self, x: int, y: int) -> int:
        return x + y
    
    def divide(self, x: int, y: int) -> float:
        if y == 0:
            raise ValueError("Cannot divide by zero")
        return x / y

class TestCalculator:
    @pytest.fixture
    def calculator(self):
        return Calculator()
    
    def test_add(self, calculator):
        assert calculator.add(2, 3) == 5
    
    def test_divide(self, calculator):
        assert calculator.divide(6, 2) == 3.0
    
    def test_divide_by_zero(self, calculator):
        with pytest.raises(ValueError):
            calculator.divide(1, 0)
```

✅ **특징:**
- pytest 활용
- 픽스처 사용
- 예외 테스트 포함

<br/>

---

## **5️⃣ 문서화**

```python
from typing import List, Optional

class DocumentationExample:
    """
    문서화 예시 클래스
    
    이 클래스는 파이썬 문서화의 모범 사례를 보여준다.
    
    Attributes:
        name (str): 객체의 이름
        value (int): 객체의 값
    """
    
    def __init__(self, name: str, value: int):
        self.name = name
        self.value = value
    
    def process_data(self, data: List[int]) -> Optional[float]:
        """
        데이터를 처리하고 결과를 반환합니다.
        
        Args:
            data (List[int]): 처리할 정수 리스트
        
        Returns:
            Optional[float]: 처리된 결과값, 실패시 None
        
        Raises:
            ValueError: 빈 리스트가 입력된 경우
        """
        if not data:
            raise ValueError("Empty data list")
        
        try:
            return sum(data) / len(data)
        except Exception:
            return None
```

✅ **특징:**
- 도큐멘트 스트링 활용
- 타입 힌트 포함
- 예외 명세 기록

<br/>

---

## **6️⃣ 실용적인 예제**

### API 설계
```python
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
from typing import List, Optional

class UserBase(BaseModel):
    name: str
    email: str

class UserCreate(UserBase):
    password: str

class User(UserBase):
    id: int
    is_active: bool

class UserAPI:
    def __init__(self):
        self.app = FastAPI()
        self.setup_routes()
    
    def setup_routes(self):
        @self.app.post("/users/", response_model=User)
        async def create_user(user: UserCreate):
            return await self.create_user_handler(user)
    
    async def create_user_handler(self, user: UserCreate) -> User:
        # 사용자 생성 로직
        pass
```

✅ **특징:**
- FastAPI 활용
- Pydantic 모델 사용
- 컨텍스트 매니저 활용

<br/>

### 데이터베이스 접근
```python
from contextlib import contextmanager
from typing import Generator
from sqlalchemy.orm import Session

class DatabaseManager:
    def __init__(self, connection_string: str):
        self.engine = create_engine(connection_string)
        self.SessionLocal = sessionmaker(bind=self.engine)
    
    @contextmanager
    def get_session(self) -> Generator[Session, None, None]:
        session = self.SessionLocal()
        try:
            yield session
            session.commit()
        except Exception:
            session.rollback()
            raise
        finally:
            session.close()
    
    def execute_transaction(self, operations):
        with self.get_session() as session:
            return operations(session)
```

✅ **특징:**
- 데이터베이스 접근 패턴 보여줌

<br/>

## **주요 팁**
✅ **모범 사례:**
- 일관된 코드 스타일
- 명확한 명명 규칙
- 적절한 주석 사용
- 타입 힌트 활용
- 에러 처리 철저
- 테스트 코드 작성
- 문서화 습관화
- 코드 리뷰 활성화
- 성능 고려
- 보안 고려
- 유지보수성 향상
- 재사용성 고려

<br/>

---