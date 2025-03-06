# 파이썬 MongoDB 데이터베이스

## 1. MongoDB 기초
MongoDB는 문서 지향 NoSQL 데이터베이스입니다.

```python
from pymongo import MongoClient

# 데이터베이스 연결
client = MongoClient('mongodb://localhost:27017/')
db = client['mydatabase']

# 컬렉션 접근
users = db.users
posts = db.posts
```

## 2. 기본 CRUD 작업

```python
# 문서 생성 (Create)
def create_user(user_data):
    try:
        result = users.insert_one(user_data)
        return str(result.inserted_id)
    except Exception as e:
        print(f"Error: {e}")
        return None

# 문서 조회 (Read)
def get_user(user_id):
    from bson.objectid import ObjectId
    return users.find_one({'_id': ObjectId(user_id)})

# 문서 수정 (Update)
def update_user(user_id, update_data):
    from bson.objectid import ObjectId
    result = users.update_one(
        {'_id': ObjectId(user_id)},
        {'$set': update_data}
    )
    return result.modified_count > 0

# 문서 삭제 (Delete)
def delete_user(user_id):
    from bson.objectid import ObjectId
    result = users.delete_one({'_id': ObjectId(user_id)})
    return result.deleted_count > 0
```

## 3. 고급 쿼리 작업

```python
# 복잡한 쿼리
def find_active_users_with_posts():
    return users.aggregate([
        {
            '$match': {
                'status': 'active'
            }
        },
        {
            '$lookup': {
                'from': 'posts',
                'localField': '_id',
                'foreignField': 'user_id',
                'as': 'user_posts'
            }
        },
        {
            '$project': {
                'name': 1,
                'email': 1,
                'post_count': {'$size': '$user_posts'}
            }
        }
    ])

# 인덱스 생성
def create_indexes():
    users.create_index([('email', 1)], unique=True)
    posts.create_index([('title', 'text'), ('content', 'text')])
```

## 4. 데이터 모델링

```python
from datetime import datetime

class User:
    def __init__(self, name, email):
        self.name = name
        self.email = email
        self.created_at = datetime.utcnow()
    
    def to_dict(self):
        return {
            'name': self.name,
            'email': self.email,
            'created_at': self.created_at
        }
    
    @classmethod
    def from_dict(cls, data):
        user = cls(data['name'], data['email'])
        user.created_at = data.get('created_at', datetime.utcnow())
        return user

class MongoDBHandler:
    def __init__(self, collection):
        self.collection = collection
    
    def save(self, document):
        if isinstance(document, dict):
            return self.collection.insert_one(document)
        return self.collection.insert_one(document.to_dict())
    
    def find_by_field(self, field, value):
        return self.collection.find_one({field: value})
```

## 5. 벌크 작업

```python
def bulk_insert(documents):
    try:
        result = users.insert_many(documents)
        return len(result.inserted_ids)
    except Exception as e:
        print(f"Bulk insert failed: {e}")
        return 0

def bulk_update(filter_criteria, update_data):
    try:
        result = users.update_many(
            filter_criteria,
            {'$set': update_data}
        )
        return result.modified_count
    except Exception as e:
        print(f"Bulk update failed: {e}")
        return 0
```

## 6. 실용적인 예제

### 로깅 시스템
```python
class MongoLogger:
    def __init__(self, db):
        self.logs = db.logs
        self.setup_indexes()
    
    def setup_indexes(self):
        self.logs.create_index([('timestamp', -1)])
        self.logs.create_index([('level', 1)])
        self.logs.create_index([('source', 1)])
    
    def log(self, level, message, source=None, **kwargs):
        log_entry = {
            'timestamp': datetime.utcnow(),
            'level': level,
            'message': message,
            'source': source,
            'metadata': kwargs
        }
        return self.logs.insert_one(log_entry)
    
    def get_logs(self, level=None, start_date=None, end_date=None):
        query = {}
        if level:
            query['level'] = level
        if start_date or end_date:
            query['timestamp'] = {}
            if start_date:
                query['timestamp']['$gte'] = start_date
            if end_date:
                query['timestamp']['$lte'] = end_date
        
        return self.logs.find(query).sort('timestamp', -1)
```

### 캐시 시스템
```python
class MongoCache:
    def __init__(self, db):
        self.cache = db.cache
        self.setup()
    
    def setup(self):
        self.cache.create_index([('key', 1)], unique=True)
        self.cache.create_index([('expires_at', 1)],
                              expireAfterSeconds=0)
    
    def set(self, key, value, ttl_seconds=None):
        document = {
            'key': key,
            'value': value,
            'updated_at': datetime.utcnow()
        }
        
        if ttl_seconds:
            document['expires_at'] = datetime.utcnow() + \
                                   timedelta(seconds=ttl_seconds)
        
        self.cache.update_one(
            {'key': key},
            {'$set': document},
            upsert=True
        )
    
    def get(self, key):
        result = self.cache.find_one({'key': key})
        return result['value'] if result else None
    
    def delete(self, key):
        self.cache.delete_one({'key': key})
```

## 7. 주요 팁
- 적절한 인덱스 사용
- 샤딩 고려
- 복제 설정
- 트랜잭션 필요성 검토
- 데이터 모델링 최적화
- 쿼리 성능 모니터링
- 백업 전략 수립
- 보안 설정 확인
