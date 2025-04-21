# Python HTTP 통신 개념 정리

---

## **1️⃣ HTTP 기초**

HTTP는 클라이언트와 서버 간의 통신을 위한 프로토콜입니다.

```python
import requests

# 기본 GET 요청
response = requests.get('https://api.example.com/data')
print(response.status_code)  # 상태 코드
print(response.text)        # 응답 내용
print(response.json())      # JSON 응답 파싱

# 기본 POST 요청
data = {'key': 'value'}
response = requests.post('https://api.example.com/data', json=data)
```

✅ **특징:**
- 간단한 요청/응답
- JSON 처리
- 상태 코드 확인

<br/>

---

## **2️⃣ 요청 헤더와 매개변수**

```python
# 헤더 추가
headers = {
    'User-Agent': 'Python/3.9',
    'Authorization': 'Bearer token123',
    'Content-Type': 'application/json'
}

# URL 매개변수
params = {
    'page': 1,
    'limit': 10,
    'sort': 'desc'
}

response = requests.get(
    'https://api.example.com/data',
    headers=headers,
    params=params
)
```

✅ **특징:**
- 헤더 커스터마이징
- 매개변수 전달
- 인증 처리

<br/>

---

## **3️⃣ 세션 관리**

```python
# 세션 사용
session = requests.Session()
session.headers.update({'Authorization': 'Bearer token123'})

# 세션을 통한 요청
response = session.get('https://api.example.com/data')
response = session.post('https://api.example.com/data', json={'key': 'value'})

# 컨텍스트 매니저로 세션 사용
with requests.Session() as session:
    session.headers.update({'Authorization': 'Bearer token123'})
    response = session.get('https://api.example.com/data')
```

✅ **특징:**
- 세션 재사용
- 헤더 유지
- 리소스 관리

<br/>

---

## **4️⃣ 에러 처리와 재시도**

```python
import time
from requests.exceptions import RequestException

def make_request_with_retry(url, max_retries=3, delay=1):
    for attempt in range(max_retries):
        try:
            response = requests.get(url)
            response.raise_for_status()
            return response
        except RequestException as e:
            if attempt == max_retries - 1:
                raise e
            time.sleep(delay * (attempt + 1))
    return None
```

✅ **특징:**
- 예외 처리
- 재시도 로직
- 지연 시간 설정

<br/>

---

## **5️⃣ 비동기 HTTP 요청**

```python
import aiohttp
import asyncio

async def fetch_url(session, url):
    async with session.get(url) as response:
        return await response.text()

async def main():
    urls = [
        'https://api.example.com/1',
        'https://api.example.com/2',
        'https://api.example.com/3'
    ]
    
    async with aiohttp.ClientSession() as session:
        tasks = [fetch_url(session, url) for url in urls]
        results = await asyncio.gather(*tasks)
        return results
```

✅ **특징:**
- 비동기 처리
- 동시 요청
- 성능 최적화

<br/>

---

## **6️⃣ 실용적인 예제**

```python
class APIClient:
    def __init__(self, base_url, api_key=None):
        self.base_url = base_url.rstrip('/')
        self.session = requests.Session()
        
        if api_key:
            self.session.headers.update({
                'Authorization': f'Bearer {api_key}'
            })
    
    def _make_request(self, method, endpoint, **kwargs):
        url = f"{self.base_url}/{endpoint.lstrip('/')}"
        response = self.session.request(method, url, **kwargs)
        response.raise_for_status()
        return response.json()
    
    def get(self, endpoint, params=None):
        return self._make_request('GET', endpoint, params=params)
```

✅ **특징:**
- 클래스 기반 구현
- 메서드 추상화
- 재사용성

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 타임아웃 설정
- 적절한 에러 처리
- 세션 재사용
- 비동기 요청 활용
- 헤더 관리
- 인증 처리
- 재시도 로직 구현
- 프록시 사용 고려

<br/>

---