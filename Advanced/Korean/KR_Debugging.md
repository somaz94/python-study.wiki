# 파이썬 디버깅

## 1. print 디버깅
가장 기본적인 디버깅 방법입니다.

```python
def calculate_total(items):
    total = 0
    for item in items:
        print(f"현재 아이템: {item}")  # 디버깅용 출력
        total += item
        print(f"현재 합계: {total}")   # 디버깅용 출력
    return total

# 실행
items = [1, 2, 3, 4, 5]
result = calculate_total(items)
print(f"최종 결과: {result}")
```

## 2. pdb 사용하기

```python
import pdb

def complex_function(data):
    result = []
    for item in data:
        # 브레이크포인트 설정
        pdb.set_trace()
        processed = item * 2
        result.append(processed)
    return result

# pdb 명령어
"""
n(next): 다음 줄 실행
s(step): 함수 내부로 들어가기
c(continue): 다음 브레이크포인트까지 실행
p variable: 변수 출력
l(list): 현재 위치 주변 코드 출력
w(where): 콜스택 출력
q(quit): 디버거 종료
"""
```

## 3. IDE 디버거 사용

```python
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age
    
    def get_info(self):
        # IDE에서 브레이크포인트 설정
        info = f"이름: {self.name}, 나이: {self.age}"
        processed_info = self.process_info(info)
        return processed_info
    
    def process_info(self, info):
        # 여기서도 브레이크포인트 설정 가능
        return info.upper()

# VS Code 디버깅 설정 (launch.json)
"""
{
    "version": "0.2.0",
    "configurations": [
        {
            "name": "Python: Current File",
            "type": "python",
            "request": "launch",
            "program": "${file}",
            "console": "integratedTerminal"
        }
    ]
}
"""
```

## 4. logging을 통한 디버깅

```python
import logging

# 로깅 설정
logging.basicConfig(
    level=logging.DEBUG,
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s',
    filename='debug.log'
)

logger = logging.getLogger(__name__)

def process_data(data):
    logger.debug(f"데이터 처리 시작: {data}")
    try:
        result = data * 2
        logger.info(f"데이터 처리 완료: {result}")
        return result
    except Exception as e:
        logger.error(f"에러 발생: {str(e)}")
        raise

# 로그 레벨
"""
DEBUG: 상세한 디버깅 정보
INFO: 일반적인 정보
WARNING: 경고 메시지
ERROR: 에러 메시지
CRITICAL: 심각한 에러 메시지
"""
```

## 5. 디버깅 도구들

```python
# Python Debugger (ipdb)
"""
pip install ipdb
import ipdb; ipdb.set_trace()
"""

# pudb (시각적 디버거)
"""
pip install pudb
import pudb; pudb.set_trace()
"""

# 변수 검사
from pprint import pprint

def inspect_object(obj):
    print("\n== 객체 정보 ==")
    pprint(vars(obj))
    print("\n== 타입 정보 ==")
    pprint(dir(obj))
```

## 6. 실용적인 예제

### 웹 애플리케이션 디버깅
```python
from flask import Flask, request
import logging

app = Flask(__name__)

# 디버그 모드 설정
app.debug = True

# 로깅 설정
logging.basicConfig(level=logging.DEBUG)
logger = logging.getLogger(__name__)

@app.route('/api/users', methods=['POST'])
def create_user():
    try:
        data = request.get_json()
        logger.debug(f"받은 데이터: {data}")
        
        # 데이터 검증
        if not data.get('name'):
            logger.error("이름 필드가 없습니다")
            return {"error": "이름은 필수입니다"}, 400
        
        # 사용자 생성 로직
        logger.info(f"사용자 생성: {data['name']}")
        return {"status": "success"}, 201
    
    except Exception as e:
        logger.exception("사용자 생성 중 에러 발생")
        return {"error": str(e)}, 500
```

### 데이터베이스 디버깅
```python
import sqlite3
from contextlib import contextmanager

class DatabaseDebugger:
    def __init__(self, db_name):
        self.db_name = db_name
        self.logger = logging.getLogger(__name__)
    
    @contextmanager
    def connect(self):
        self.logger.debug(f"DB 연결 시작: {self.db_name}")
        conn = sqlite3.connect(self.db_name)
        try:
            yield conn
            self.logger.debug("트랜잭션 커밋")
            conn.commit()
        except Exception as e:
            self.logger.error(f"DB 에러 발생: {str(e)}")
            conn.rollback()
            raise
        finally:
            self.logger.debug("DB 연결 종료")
            conn.close()
    
    def execute_query(self, query, params=None):
        with self.connect() as conn:
            cursor = conn.cursor()
            self.logger.debug(f"실행 쿼리: {query}")
            self.logger.debug(f"파라미터: {params}")
            cursor.execute(query, params or ())
            return cursor.fetchall()
```

### 비동기 코드 디버깅
```python
import asyncio
import logging
from functools import wraps

def async_debug(func):
    @wraps(func)
    async def wrapper(*args, **kwargs):
        logger = logging.getLogger(func.__name__)
        logger.debug(f"함수 시작: {func.__name__}")
        logger.debug(f"인자: args={args}, kwargs={kwargs}")
        
        try:
            result = await func(*args, **kwargs)
            logger.debug(f"함수 결과: {result}")
            return result
        except Exception as e:
            logger.exception(f"함수 실행 중 에러 발생: {str(e)}")
            raise
    
    return wrapper

@async_debug
async def fetch_data(url):
    async with aiohttp.ClientSession() as session:
        async with session.get(url) as response:
            return await response.json()

# 실행
async def main():
    try:
        data = await fetch_data('http://api.example.com/data')
        print(data)
    except Exception as e:
        print(f"에러 발생: {str(e)}")

asyncio.run(main())
```

## 7. 주요 팁
- 체계적인 로깅 전략 수립
- 디버거 단축키 숙지
- 조건부 브레이크포인트 활용
- 변수 감시 기능 활용
- 스택 트레이스 분석
- 로그 레벨 적절히 사용
- 프로덕션 환경 고려
- 성능 영향 고려
