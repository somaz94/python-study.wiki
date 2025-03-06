# 파이썬 JSON 처리

## 1. JSON 기초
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

## 2. 파일 입출력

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

## 3. 고급 직렬화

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

# 커스텀 인코더 사용
json_str = json.dumps(data, cls=CustomEncoder)
```

## 4. JSON 스키마 검증

```python
from jsonschema import validate

# JSON 스키마 정의
schema = {
    "type": "object",
    "properties": {
        "name": {"type": "string"},
        "age": {"type": "number"},
        "email": {"type": "string", "format": "email"}
    },
    "required": ["name", "age"]
}

# 데이터 검증
def validate_json(data):
    try:
        validate(instance=data, schema=schema)
        return True
    except Exception as e:
        print(f"검증 실패: {e}")
        return False

# 사용 예시
data = {"name": "John", "age": 30, "email": "john@example.com"}
print(validate_json(data))  # True
```

## 5. JSON 패치와 병합

```python
from jsonpatch import JsonPatch, make_patch

# 원본 데이터
original = {"name": "John", "age": 30}
# 수정된 데이터
modified = {"name": "John", "age": 31, "city": "Seoul"}

# JSON 패치 생성
patch = make_patch(original, modified)
print(patch.to_string())  # [{"op": "add", "path": "/city", "value": "Seoul"}, 
                         #  {"op": "replace", "path": "/age", "value": 31}]

# 패치 적용
patched = patch.apply(original)
print(patched)  # {'name': 'John', 'age': 31, 'city': 'Seoul'}
```

## 6. 실용적인 예제

### REST API 응답 처리
```python
import requests

def fetch_api_data(url):
    try:
        response = requests.get(url)
        response.raise_for_status()
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"API 요청 실패: {e}")
        return None
    except json.JSONDecodeError as e:
        print(f"JSON 파싱 실패: {e}")
        return None

# 사용 예시
api_url = "https://api.example.com/data"
data = fetch_api_data(api_url)
```

### 설정 파일 관리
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
    
    def create_default_config(self):
        config = {
            "database": {
                "host": "localhost",
                "port": 5432
            },
            "api": {
                "url": "http://api.example.com",
                "key": ""
            }
        }
        self.save_config(config)
        return config
    
    def save_config(self, config):
        with open(self.config_file, 'w') as f:
            json.dump(config, f, indent=4)
    
    def get(self, key, default=None):
        return self.config.get(key, default)
```

## 7. 성능 최적화

```python
import ujson  # 더 빠른 JSON 처리

# 대용량 데이터 처리
def process_large_json(file_path):
    # 청크 단위로 읽기
    chunk_size = 1024 * 1024  # 1MB
    
    with open(file_path, 'r') as f:
        decoder = json.JSONDecoder()
        buffer = ''
        
        while True:
            chunk = f.read(chunk_size)
            if not chunk:
                break
            
            buffer += chunk
            try:
                while buffer:
                    result, index = decoder.raw_decode(buffer)
                    yield result
                    buffer = buffer[index:]
            except json.JSONDecodeError:
                continue
```

## 주요 팁
- 인코딩 지정 (UTF-8)
- 에러 처리 구현
- 스키마 검증 활용
- 큰 파일은 스트리밍 처리
- 성능 고려 (ujson 등)
- 보안 주의 (검증되지 않은 데이터)
- 깔끔한 포맷팅 (indent 사용)
