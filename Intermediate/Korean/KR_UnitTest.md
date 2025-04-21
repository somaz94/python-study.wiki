# Python 단위 테스트 개념 정리

---

## **1️⃣ unittest 기초**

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
```

✅ **특징:**
- 테스트 케이스 작성
- setUp과 tearDown
- assertion 메서드

<br/>

---

## **2️⃣ pytest 사용하기**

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

✅ **특징:**
- 간단한 assert 문
- fixture 사용
- 매개변수화된 테스트

<br/>

---

## **3️⃣ 모의 객체(Mock) 사용**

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

✅ **특징:**
- Mock 객체 생성
- 메서드 패치
- 호출 검증

<br/>

---

## **4️⃣ 테스트 실행과 디버깅**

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
    
    def tearDown(self):
        print("각 테스트 메서드 종료 후 실행")
    
    @classmethod
    def tearDownClass(cls):
        print("전체 테스트 종료 후 1회 실행")
```

✅ **특징:**
- 테스트 설정
- 테스트 정리
- 디버깅 지원

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 테스트 격리 유지
- 명확한 테스트 이름 사용
- 하나의 테스트는 하나의 동작만 검증
- 테스트 데이터 관리
- 적절한 assertion 사용
- 테스트 커버리지 관리
- CI/CD 파이프라인 통합
- 정기적인 테스트 실행

<br/>

---