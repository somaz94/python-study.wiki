# 파이썬 HTTP 통신

## 1. HTTP 기초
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

## 2. 요청 헤더와 매개변수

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

## 3. 세션 관리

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

## 4. 에러 처리와 재시도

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

# 상세한 에러 처리
def safe_request(url):
    try:
        response = requests.get(url)
        response.raise_for_status()
        return response.json()
    except requests.exceptions.HTTPError as e:
        print(f"HTTP 에러: {e}")
    except requests.exceptions.ConnectionError as e:
        print(f"연결 에러: {e}")
    except requests.exceptions.Timeout as e:
        print(f"타임아웃 에러: {e}")
    except requests.exceptions.RequestException as e:
        print(f"기타 에러: {e}")
    return None
```

## 5. 비동기 HTTP 요청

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

# 실행
asyncio.run(main())
```

## 6. 실용적인 예제

### REST API 클라이언트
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
    
    def post(self, endpoint, data=None, json=None):
        return self._make_request('POST', endpoint, data=data, json=json)
    
    def put(self, endpoint, data=None):
        return self._make_request('PUT', endpoint, json=data)
    
    def delete(self, endpoint):
        return self._make_request('DELETE', endpoint)

# 사용 예시
api = APIClient('https://api.example.com', api_key='your-key')
users = api.get('/users', params={'page': 1})
```

### 웹 스크래퍼
```python
from bs4 import BeautifulSoup

class WebScraper:
    def __init__(self):
        self.session = requests.Session()
        self.session.headers.update({
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36'
        })
    
    def scrape_page(self, url):
        try:
            response = self.session.get(url)
            response.raise_for_status()
            soup = BeautifulSoup(response.text, 'html.parser')
            return soup
        except Exception as e:
            print(f"스크래핑 에러: {e}")
            return None
    
    def extract_data(self, soup, selector):
        try:
            elements = soup.select(selector)
            return [elem.text.strip() for elem in elements]
        except Exception as e:
            print(f"데이터 추출 에러: {e}")
            return []

# 사용 예시
scraper = WebScraper()
soup = scraper.scrape_page('https://example.com')
titles = scraper.extract_data(soup, 'h2.title')
```

### 파일 다운로더
```python
class FileDownloader:
    def __init__(self, chunk_size=8192):
        self.chunk_size = chunk_size
    
    def download_file(self, url, filepath):
        try:
            response = requests.get(url, stream=True)
            response.raise_for_status()
            
            total_size = int(response.headers.get('content-length', 0))
            block_count = 0
            
            with open(filepath, 'wb') as file:
                for chunk in response.iter_content(self.chunk_size):
                    if chunk:
                        file.write(chunk)
                        block_count += 1
                        
                        if total_size:
                            progress = (block_count * self.chunk_size / total_size) * 100
                            print(f"다운로드 진행률: {progress:.2f}%")
            
            return True
        except Exception as e:
            print(f"다운로드 에러: {e}")
            return False
```

## 7. 주요 팁
- 타임아웃 설정
- 적절한 에러 처리
- 세션 재사용
- 비동기 요청 활용
- 헤더 관리
- 인증 처리
- 재시도 로직 구현
- 프록시 사용 고려
