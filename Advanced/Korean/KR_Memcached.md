# Python Memcached 개념 정리

---

## **1️⃣ 기본 연결**

Memcached 서버와의 기본적인 연결을 설정합니다.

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

✅ **특징:**
- 서버 연결 관리
- 상태 확인
- 연결 종료 처리

<br/>

---

## **2️⃣ 기본 작업**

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
```

✅ **특징:**
- 데이터 저장/조회
- 직렬화 처리
- 에러 처리

<br/>

---

## **3️⃣ 캐싱 구현**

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
                key = self._generate_cache_key(func, args, kwargs)
                cached_result = self.ops.get_value(key)
                if cached_result is not None:
                    return cached_result
                
                result = func(*args, **kwargs)
                self.ops.set_value(key, result, expire)
                return result
            return wrapper
        return decorator
```

✅ **특징:**
- 데코레이터 패턴
- 키 생성 로직
- 만료 시간 관리

<br/>

---

## **4️⃣ 세션 관리**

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
```

✅ **특징:**
- 세션 식별자 생성
- 만료 시간 설정
- 세션 데이터 관리

<br/>

---

## **5️⃣ 분산 캐시**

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
```

✅ **특징:**
- 다중 서버 관리
- 해시 기반 분산
- 확장성 지원

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 키 네이밍 전략 수립
- 만료 시간 적절히 설정
- 메모리 사용량 모니터링
- 분산 처리 고려
- 에러 처리 구현
- 성능 최적화
- 백업 전략 수립
- 보안 설정 확인

<br/>

---
