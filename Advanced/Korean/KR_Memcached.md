# Memcached with Python

## 1. 기본 연결

```python
from pymemcache.client.base import Client
from typing import Any, Optional
import json
import pickle

class MemcachedClient:
    def __init__(
        self,
        host: str = 'localhost',
        port: int = 11211
    ):
        self.client = Client((host, port))
    
    def ping(self) -> bool:
        """서버 연결 테스트"""
        try:
            return self.client.stats() is not None
        except Exception:
            return False
    
    def close(self):
        """연결 종료"""
        self.client.close()
```

## 2. 기본 작업

```python
class MemcachedOperations:
    def __init__(self, client: MemcachedClient):
        self.client = client.client
    
    def set_value(
        self,
        key: str,
        value: Any,
        expire: int = 0
    ) -> bool:
        """값 설정"""
        try:
            return self.client.set(
                key,
                pickle.dumps(value),
                expire=expire
            )
        except Exception as e:
            print(f"Error setting value: {e}")
            return False
    
    def get_value(self, key: str) -> Optional[Any]:
        """값 조회"""
        try:
            value = self.client.get(key)
            return pickle.loads(value) if value else None
        except Exception as e:
            print(f"Error getting value: {e}")
            return None
    
    def delete_value(self, key: str) -> bool:
        """값 삭제"""
        try:
            return self.client.delete(key)
        except Exception as e:
            print(f"Error deleting value: {e}")
            return False
```

## 3. 캐싱 구현

```python
from functools import wraps
import hashlib
import time

class MemcachedCache:
    def __init__(self, client: MemcachedClient):
        self.ops = MemcachedOperations(client)
    
    def cache_decorator(self, expire: int = 300):
        """함수 결과를 캐시하는 데코레이터"""
        def decorator(func):
            @wraps(func)
            def wrapper(*args, **kwargs):
                # 캐시 키 생성
                key = self._generate_cache_key(func, args, kwargs)
                
                # 캐시된 결과 확인
                cached_result = self.ops.get_value(key)
                if cached_result is not None:
                    return cached_result
                
                # 함수 실행 및 결과 캐싱
                result = func(*args, **kwargs)
                self.ops.set_value(key, result, expire)
                return result
            return wrapper
        return decorator
    
    def _generate_cache_key(self, func, args, kwargs) -> str:
        """캐시 키 생성"""
        key_parts = [func.__name__]
        key_parts.extend([str(arg) for arg in args])
        key_parts.extend([f"{k}:{v}" for k, v in sorted(kwargs.items())])
        
        key_string = "|".join(key_parts)
        return hashlib.md5(key_string.encode()).hexdigest()
```

## 4. 세션 관리

```python
import uuid
from datetime import datetime

class MemcachedSession:
    def __init__(self, client: MemcachedClient):
        self.ops = MemcachedOperations(client)
        self.session_prefix = "session:"
    
    def create_session(
        self,
        user_id: str,
        data: dict,
        expire: int = 3600
    ) -> str:
        """새 세션 생성"""
        session_id = str(uuid.uuid4())
        session_key = f"{self.session_prefix}{session_id}"
        
        session_data = {
            "user_id": user_id,
            "created_at": datetime.now().isoformat(),
            **data
        }
        
        if self.ops.set_value(session_key, session_data, expire):
            return session_id
        return None
    
    def get_session(self, session_id: str) -> Optional[dict]:
        """세션 정보 조회"""
        session_key = f"{self.session_prefix}{session_id}"
        return self.ops.get_value(session_key)
    
    def update_session(
        self,
        session_id: str,
        data: dict,
        expire: int = 3600
    ) -> bool:
        """세션 정보 업데이트"""
        session_key = f"{self.session_prefix}{session_id}"
        current_data = self.get_session(session_id)
        
        if current_data:
            current_data.update(data)
            return self.ops.set_value(session_key, current_data, expire)
        return False
```

## 5. 분산 캐시

```python
from typing import List

class DistributedCache:
    def __init__(self, servers: List[tuple]):
        """여러 Memcached 서버 연결"""
        self.clients = [
            MemcachedClient(host, port)
            for host, port in servers
        ]
        self.n_servers = len(servers)
    
    def _get_client(self, key: str) -> MemcachedOperations:
        """해시 기반으로 서버 선택"""
        hash_value = int(hashlib.md5(key.encode()).hexdigest(), 16)
        server_index = hash_value % self.n_servers
        return MemcachedOperations(self.clients[server_index])
    
    def set(self, key: str, value: Any, expire: int = 0) -> bool:
        """분산 저장"""
        client = self._get_client(key)
        return client.set_value(key, value, expire)
    
    def get(self, key: str) -> Optional[Any]:
        """분산 조회"""
        client = self._get_client(key)
        return client.get_value(key)
```

## 6. 실용적인 예제

### 캐시 계층 구현
```python
class CacheLayer:
    def __init__(
        self,
        client: MemcachedClient,
        default_expire: int = 300
    ):
        self.ops = MemcachedOperations(client)
        self.default_expire = default_expire
    
    async def get_or_set(
        self,
        key: str,
        getter_func,
        expire: int = None
    ) -> Any:
        """캐시된 값 조회 또는 설정"""
        result = self.ops.get_value(key)
        
        if result is None:
            result = await getter_func()
            self.ops.set_value(
                key,
                result,
                expire or self.default_expire
            )
        
        return result

class DatabaseCache:
    def __init__(
        self,
        cache_layer: CacheLayer,
        database
    ):
        self.cache = cache_layer
        self.db = database
    
    async def get_user(self, user_id: int):
        """사용자 정보 캐시 조회"""
        cache_key = f"user:{user_id}"
        
        async def db_getter():
            return await self.db.fetch_user(user_id)
        
        return await self.cache.get_or_set(cache_key, db_getter)
```

### 레이트 리미터
```python
class RateLimiter:
    def __init__(
        self,
        client: MemcachedClient,
        limit: int,
        window: int
    ):
        self.ops = MemcachedOperations(client)
        self.limit = limit
        self.window = window
    
    def is_allowed(self, key: str) -> bool:
        """요청 허용 여부 확인"""
        current_count = self.ops.get_value(key) or 0
        
        if current_count >= self.limit:
            return False
        
        self.ops.set_value(
            key,
            current_count + 1,
            expire=self.window
        )
        return True
```

## 7. 주요 팁
- 키 네이밍 전략
- 만료 시간 관리
- 메모리 관리
- 분산 처리
- 에러 처리
- 성능 모니터링
- 백업 전략
- 보안 설정
- 확장성 고려
- 장애 대응
