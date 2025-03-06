# 파이썬 표준 라이브러리

파이썬은 풍부한 표준 라이브러리를 제공합니다. 주요 라이브러리들을 살펴보겠습니다.

## 1. 시간/날짜 관련

### datetime
```python
from datetime import date
day = date(2024, 1, 1)  # 날짜 객체 생성
print(day.weekday())    # 요일 확인 (0:월요일 ~ 6:일요일)
```

### time
```python
import time
time.sleep(1)           # 1초 대기
time.time()            # 현재 시간 (timestamp)
time.strftime('%Y-%m-%d') # 날짜 포맷팅
```

## 2. 파일/디렉토리 처리

### os
```python
import os
os.getcwd()            # 현재 디렉토리
os.chdir('../')        # 디렉토리 이동
os.system('dir')       # 시스템 명령어 실행
```

### shutil
```python
import shutil
shutil.copy('src.txt', 'dst.txt')  # 파일 복사
shutil.move('src.txt', 'dst.txt')  # 파일 이동
```

## 3. 데이터 처리

### json
```python
import json
data = {'name': 'Kim', 'age': 25}
json_str = json.dumps(data)        # dict -> JSON 문자열
data = json.loads(json_str)        # JSON 문자열 -> dict
```

### pickle
```python
import pickle
with open('data.pkl', 'wb') as f:
    pickle.dump(data, f)           # 객체 직렬화
```

## 4. 유틸리티

### random
```python
import random
random.randint(1, 10)  # 1~10 사이 난수
random.choice([1,2,3]) # 리스트에서 무작위 선택
```

### itertools
```python
from itertools import combinations
list(combinations([1,2,3], 2))  # 2개씩 조합
```

## 5. 웹 관련

### urllib
```python
from urllib import request
response = request.urlopen('https://python.org')
html = response.read()
```

### webbrowser
```python
import webbrowser
webbrowser.open('https://python.org')  # 브라우저로 열기
```

## 주요 팁
- 파일 처리시 with 문 사용 권장
- JSON 처리시 ensure_ascii=False 옵션 고려
- 시스템 명령어는 subprocess 모듈 권장
- 멀티스레드 사용시 threading.Lock() 활용
