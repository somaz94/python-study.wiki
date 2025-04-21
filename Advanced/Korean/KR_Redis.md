# Python Redis 개념 정리

---

## **1️⃣ Redis 기초**

```python
import redis
from typing import Optional, Any
import json

# Redis 연결
class RedisClient:
    def __init__(
        self,
        host: str = 'localhost',
        port: int = 6379,
        db: int = 0,
        password: Optional[str] = None
    ):
        self.redis = redis.Redis(
            host=host,
            port=port,
            db=db,
            password=password,
            decode_responses=True  # 문자열 자동 디코딩
        )
    
    def ping(self) -> bool:
        """Redis 서버 연결 테스트"""
        try:
            return self.redis.ping()
        except redis.ConnectionError:
            return False
```

✅ **특징:**
- 연결 설정
- 자동 디코딩
- 연결 테스트

<br/>

---

## **2️⃣ 기본 작업**

```python
class RedisOperations:
    def __init__(self, client: RedisClient):
        self.redis = client.redis
    
    # 문자열 작업
    def set_value(self, key: str, value: str, expiry: Optional[int] = None):
        """키-값 저장"""
        self.redis.set(key, value, ex=expiry)
    
    def get_value(self, key: str) -> Optional[str]:
        """값 조회"""
        return self.redis.get(key)
    
    # 해시 작업
    def set_hash(self, name: str, mapping: dict):
        """해시 저장"""
        self.redis.hset(name, mapping=mapping)
    
    def get_hash(self, name: str) -> dict:
        """해시 조회"""
        return self.redis.hgetall(name)
    
    # 리스트 작업
    def push_to_list(self, name: str, *values: str):
        """리스트에 추가"""
        self.redis.rpush(name, *values)
    
    def get_list(self, name: str) -> list:
        """리스트 조회"""
        return self.redis.lrange(name, 0, -1)
```

✅ **특징:**
- 문자열 처리
- 해시 처리
- 리스트 처리

<br/>

---

## **3️⃣ 캐싱**

```python
from functools import wraps
import pickle
from datetime import timedelta

class RedisCache:
    def __init__(self, client: RedisClient):
        self.redis = client.redis
    
    def cache_decorator(self, expiry: int = 3600):
        """함수 결과를 캐시하는 데코레이터"""
        def decorator(func):
            @wraps(func)
            def wrapper(*args, **kwargs):
                # 캐시 키 생성
                cache_key = f"cache:{func.__name__}:{str(args)}:{str(kwargs)}"
                
                # 캐시된 결과 확인
                cached_result = self.redis.get(cache_key)
                if cached_result:
                    return pickle.loads(cached_result)
                
                # 함수 실행 및 결과 캐싱
                result = func(*args, **kwargs)
                self.redis.setex(
                    cache_key,
                    expiry,
                    pickle.dumps(result)
                )
                return result
            return wrapper
        return decorator
```

✅ **특징:**
- 데코레이터 패턴
- 직렬화
- 만료 시간 설정

<br/>

---

## **4️⃣ 세션 관리**

```python
import uuid
from datetime import datetime

class RedisSession:
    def __init__(self, client: RedisClient):
        self.redis = client.redis
        self.session_prefix = "session:"
    
    def create_session(self, user_id: str, data: dict) -> str:
        """새 세션 생성"""
        session_id = str(uuid.uuid4())
        session_key = f"{self.session_prefix}{session_id}"
        
        session_data = {
            "user_id": user_id,
            "created_at": datetime.now().isoformat(),
            **data
        }
        
        self.redis.hset(session_key, mapping=session_data)
        self.redis.expire(session_key, timedelta(hours=24))
        
        return session_id
    
    def get_session(self, session_id: str) -> Optional[dict]:
        """세션 정보 조회"""
        session_key = f"{self.session_prefix}{session_id}"
        session_data = self.redis.hgetall(session_key)
        return session_data if session_data else None
```

✅ **특징:**
- 세션 생성
- 세션 조회
- 만료 시간 설정

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 커넥션 풀링 사용
- 파이프라인 활용
- 적절한 데이터 구조 선택
- 만료 시간 설정
- 메모리 관리
- 백업 구성
- 보안 설정
- 모니터링 구축

<br/>

---
