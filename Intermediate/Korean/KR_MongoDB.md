# Python MongoDB 개념 정리

---

## **1️⃣ MongoDB 기초**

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

✅ **특징:**
- 문서 지향 데이터베이스
- NoSQL 구조
- 유연한 스키마

<br/>

---

## **2️⃣ 기본 CRUD 작업**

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

✅ **특징:**
- CRUD 연산
- 예외 처리
- ID 관리

<br/>

---

## **3️⃣ 고급 쿼리 작업**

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

✅ **특징:**
- 집계 파이프라인
- 조인 연산
- 인덱스 관리

<br/>

---

## **4️⃣ 데이터 모델링**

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
```

✅ **특징:**
- 객체 매핑
- 시간 관리
- 직렬화

<br/>

---

## **5️⃣ 벌크 작업**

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

✅ **특징:**
- 대량 데이터 처리
- 성능 최적화
- 에러 처리

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 적절한 인덱스 사용
- 샤딩 고려
- 복제 설정
- 트랜잭션 필요성 검토
- 데이터 모델링 최적화
- 쿼리 성능 모니터링
- 백업 전략 수립
- 보안 설정 확인

<br/>

---