# 파이썬 단위 테스트

## 1. unittest 기초
unittest는 파이썬의 기본 테스트 프레임워크입니다.

```python
import unittest

class Calculator:
    def add(self, x, y):
        return x + y
    
    def subtract(self, x, y):
        return x - y

class TestCalculator(unittest.TestCase):
    def setUp(self):
        self.calc = Calculator()
    
    def test_add(self):
        result = self.calc.add(3, 5)
        self.assertEqual(result, 8)
    
    def test_subtract(self):
        result = self.calc.subtract(10, 5)
        self.assertEqual(result, 5)
    
    def tearDown(self):
        pass

if __name__ == '__main__':
    unittest.main()
```

## 2. pytest 사용하기

```python
import pytest

def test_string():
    assert 'hello' == 'hello'

def test_list_comparison():
    assert [1, 2, 3] == [1, 2, 3]

class TestExample:
    @pytest.fixture
    def sample_data(self):
        return {'name': 'Test', 'value': 42}
    
    def test_data(self, sample_data):
        assert sample_data['name'] == 'Test'
        assert sample_data['value'] == 42

@pytest.mark.parametrize('input,expected', [
    (2, 4),
    (3, 6),
    (4, 8),
])
def test_multiply_by_two(input, expected):
    assert input * 2 == expected
```

## 3. 모의 객체(Mock) 사용

```python
from unittest.mock import Mock, patch

class UserService:
    def __init__(self, db):
        self.db = db
    
    def get_user(self, user_id):
        return self.db.find_user(user_id)

def test_get_user():
    # Mock 객체 생성
    mock_db = Mock()
    mock_db.find_user.return_value = {
        'id': 1,
        'name': 'Test User'
    }
    
    service = UserService(mock_db)
    user = service.get_user(1)
    
    assert user['name'] == 'Test User'
    mock_db.find_user.assert_called_once_with(1)

@patch('requests.get')
def test_api_call(mock_get):
    mock_get.return_value.status_code = 200
    mock_get.return_value.json.return_value = {'data': 'test'}
    
    # API 호출 테스트
    response = requests.get('http://api.example.com')
    assert response.status_code == 200
    assert response.json()['data'] == 'test'
```

## 4. 테스트 커버리지

```python
# coverage 설치: pip install coverage
# pytest-cov 설치: pip install pytest-cov

# coverage 실행
"""
coverage run -m pytest
coverage report
coverage html  # HTML 리포트 생성
"""

# pytest-cov 사용
"""
pytest --cov=myproject tests/
pytest --cov=myproject --cov-report=html tests/
"""

# .coveragerc 설정 파일
"""
[run]
source = myproject
omit = tests/*

[report]
exclude_lines =
    pragma: no cover
    def __repr__
    raise NotImplementedError
"""
```

## 5. 테스트 실행과 디버깅

```python
class TestWithSetup(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        print("전체 테스트 시작 전 1회 실행")
    
    def setUp(self):
        print("각 테스트 메서드 시작 전 실행")
        self.test_data = [1, 2, 3]
    
    def test_list_operations(self):
        self.test_data.append(4)
        self.assertEqual(len(self.test_data), 4)
        self.assertIn(4, self.test_data)
    
    def test_exceptions(self):
        with self.assertRaises(IndexError):
            value = self.test_data[10]
    
    def tearDown(self):
        print("각 테스트 메서드 종료 후 실행")
    
    @classmethod
    def tearDownClass(cls):
        print("전체 테스트 종료 후 1회 실행")
```

## 6. 실용적인 예제

### 웹 API 테스트
```python
import requests
import pytest

class TestAPI:
    @pytest.fixture
    def api_client(self):
        return requests.Session()
    
    def test_get_users(self, api_client):
        response = api_client.get('http://api.example.com/users')
        assert response.status_code == 200
        data = response.json()
        assert isinstance(data, list)
        
    def test_create_user(self, api_client):
        user_data = {
            'name': 'Test User',
            'email': 'test@example.com'
        }
        response = api_client.post(
            'http://api.example.com/users',
            json=user_data
        )
        assert response.status_code == 201
        data = response.json()
        assert data['name'] == user_data['name']
```

### 데이터베이스 테스트
```python
import pytest
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

class TestDatabase:
    @pytest.fixture(scope='session')
    def engine(self):
        return create_engine('sqlite:///:memory:')
    
    @pytest.fixture
    def session(self, engine):
        Session = sessionmaker(bind=engine)
        session = Session()
        yield session
        session.rollback()
        session.close()
    
    def test_create_user(self, session):
        user = User(name='Test', email='test@example.com')
        session.add(user)
        session.commit()
        
        saved_user = session.query(User).first()
        assert saved_user.name == 'Test'
```

### 비동기 코드 테스트
```python
import pytest
import asyncio

@pytest.mark.asyncio
async def test_async_function():
    async def fetch_data():
        await asyncio.sleep(0.1)
        return {'data': 'test'}
    
    result = await fetch_data()
    assert result['data'] == 'test'

class TestAsyncAPI:
    @pytest.mark.asyncio
    async def test_async_request(self):
        async with aiohttp.ClientSession() as session:
            async with session.get('http://api.example.com') as response:
                assert response.status == 200
                data = await response.json()
                assert 'result' in data
```

## 7. 주요 팁
- 테스트 격리 유지
- 명확한 테스트 이름 사용
- 하나의 테스트는 하나의 동작만 검증
- 테스트 데이터 관리
- 적절한 assertion 사용
- 테스트 커버리지 관리
- CI/CD 파이프라인 통합
- 정기적인 테스트 실행
