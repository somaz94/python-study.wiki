
### 📌 Python 표준 라이브러리(Standard Library) 개념 정리
---

## **1️⃣ 시간/날짜 관련**

### datetime
```python
from datetime import date
day = date(2024, 1, 1)  # 날짜 객체 생성
print(day.weekday())    # 요일 확인 (0:월요일 ~ 6:일요일)
```

✅ **특징:**
- 날짜와 시간 처리를 위한 클래스 제공
- 날짜 연산 및 비교 기능
- 다양한 날짜 포맷 지원

### time
```python
import time
time.sleep(1)           # 1초 대기
time.time()            # 현재 시간 (timestamp)
time.strftime('%Y-%m-%d') # 날짜 포맷팅
```

✅ **특징:**
- 시스템 시간 관련 기능 제공
- 프로그램 일시 정지
- 시간 측정 및 포맷팅

---

## **2️⃣ 파일/디렉토리 처리**

### os
```python
import os
os.getcwd()            # 현재 디렉토리
os.chdir('../')        # 디렉토리 이동
os.system('dir')       # 시스템 명령어 실행
```

✅ **특징:**
- 운영체제 기능 접근
- 파일 시스템 조작
- 환경 변수 관리

### shutil
```python
import shutil
shutil.copy('src.txt', 'dst.txt')  # 파일 복사
shutil.move('src.txt', 'dst.txt')  # 파일 이동
```

✅ **특징:**
- 파일 복사/이동 기능
- 디렉토리 트리 조작
- 파일 관리 고수준 연산

---

## **3️⃣ 데이터 처리**

### json
```python
import json
data = {'name': 'Kim', 'age': 25}
json_str = json.dumps(data)        # dict -> JSON 문자열
data = json.loads(json_str)        # JSON 문자열 -> dict
```

✅ **특징:**
- JSON 데이터 인코딩/디코딩
- 파이썬 객체와 JSON 간 변환
- 데이터 직렬화/역직렬화

### pickle
```python
import pickle
with open('data.pkl', 'wb') as f:
    pickle.dump(data, f)           # 객체 직렬화
```

✅ **특징:**
- 파이썬 객체 직렬화
- 바이너리 형식 저장
- 복잡한 객체 저장 가능

---

## **4️⃣ 유틸리티**

### random
```python
import random
random.randint(1, 10)  # 1~10 사이 난수
random.choice([1,2,3]) # 리스트에서 무작위 선택
```

✅ **특징:**
- 난수 생성
- 시퀀스 무작위 선택/섞기
- 확률 분포 지원

### itertools
```python
from itertools import combinations
list(combinations([1,2,3], 2))  # 2개씩 조합
```

✅ **특징:**
- 반복자 생성 도구
- 조합/순열 생성
- 효율적인 메모리 사용

---

## **5️⃣ 웹 관련**

### urllib
```python
from urllib import request
response = request.urlopen('https://python.org')
html = response.read()
```

✅ **특징:**
- URL 처리
- 웹 요청 처리
- 다양한 프로토콜 지원

### webbrowser
```python
import webbrowser
webbrowser.open('https://python.org')  # 브라우저로 열기
```

✅ **특징:**
- 웹 브라우저 제어
- 간단한 웹 페이지 열기
- 크로스 플랫폼 지원

---

## **주요 팁**
✅ **모범 사례:**
- 파일 처리시 with 문 사용 권장
- JSON 처리시 ensure_ascii=False 옵션 고려
- 시스템 명령어는 subprocess 모듈 권장
- 멀티스레드 사용시 threading.Lock() 활용
