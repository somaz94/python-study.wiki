# Python JSON 처리 개념 정리

---

## **1️⃣ JSON 기초**

JSON(JavaScript Object Notation)은 데이터를 교환하는 데 사용되는 경량 데이터 형식입니다.

```python
import json

# 기본 데이터 타입 변환
python_dict = {
    "name": "John",
    "age": 30,
    "city": "Seoul"
}

# Python -> JSON
json_str = json.dumps(python_dict)
print(json_str)  # {"name": "John", "age": 30, "city": "Seoul"}

# JSON -> Python
python_data = json.loads(json_str)
print(python_data["name"])  # John
```

✅ **특징:**
- 간단한 데이터 변환
- 문자열 직렬화
- 기본 데이터 타입 지원

<br/>

---

## **2️⃣ 파일 입출력**

```python
# JSON 파일 쓰기
data = {
    "users": [
        {"id": 1, "name": "Alice"},
        {"id": 2, "name": "Bob"}
    ]
}

with open('data.json', 'w', encoding='utf-8') as f:
    json.dump(data, f, indent=4)

# JSON 파일 읽기
with open('data.json', 'r', encoding='utf-8') as f:
    loaded_data = json.load(f)
```

✅ **특징:**
- 파일 저장/로드
- UTF-8 인코딩
- 들여쓰기 지원

<br/>

---

## **3️⃣ 고급 직렬화**

```python
from datetime import datetime
from decimal import Decimal

class CustomEncoder(json.JSONEncoder):
    def default(self, obj):
        if isinstance(obj, datetime):
            return obj.isoformat()
        if isinstance(obj, Decimal):
            return str(obj)
        return super().default(obj)

data = {
    'date': datetime.now(),
    'price': Decimal('10.5')
}

json_str = json.dumps(data, cls=CustomEncoder)
```

✅ **특징:**
- 커스텀 인코더
- 복잡한 객체 변환
- 유연한 확장

<br/>

---

## **4️⃣ JSON 스키마 검증**

```python
from jsonschema import validate

schema = {
    "type": "object",
    "properties": {
        "name": {"type": "string"},
        "age": {"type": "number"},
        "email": {"type": "string", "format": "email"}
    },
    "required": ["name", "age"]
}

def validate_json(data):
    try:
        validate(instance=data, schema=schema)
        return True
    except Exception as e:
        print(f"검증 실패: {e}")
        return False
```

✅ **특징:**
- 데이터 유효성 검사
- 스키마 정의
- 에러 처리

<br/>

---

## **5️⃣ 실용적인 예제**

```python
class Config:
    def __init__(self, config_file):
        self.config_file = config_file
        self.config = self.load_config()
    
    def load_config(self):
        try:
            with open(self.config_file, 'r') as f:
                return json.load(f)
        except FileNotFoundError:
            return self.create_default_config()
    
    def save_config(self, config):
        with open(self.config_file, 'w') as f:
            json.dump(config, f, indent=4)
```

✅ **특징:**
- 설정 파일 관리
- 기본값 처리
- 에러 복구

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 인코딩 지정 (UTF-8)
- 에러 처리 구현
- 스키마 검증 활용
- 큰 파일은 스트리밍 처리
- 성능 고려 (ujson 등)
- 보안 주의 (검증되지 않은 데이터)
- 깔끔한 포맷팅 (indent 사용)
- 적절한 예외 처리

<br/>

---
