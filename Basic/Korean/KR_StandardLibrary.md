# Python 표준 라이브러리(Standard Library) 개념 정리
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

# 경로 관련
os.getcwd()                      # 현재 작업 디렉토리 반환
os.chdir('../')                  # 디렉토리 이동
os.path.join('dir', 'file.txt')  # 경로 결합 ('dir/file.txt' 또는 'dir\\file.txt')
os.path.exists('file.txt')       # 파일/디렉토리 존재 여부 확인
os.path.isfile('file.txt')       # 파일 여부 확인
os.path.isdir('dir')             # 디렉토리 여부 확인
os.path.abspath('file.txt')      # 절대 경로 반환

# 파일 시스템
os.listdir('.')                  # 디렉토리 내용 나열
os.mkdir('new_dir')              # 디렉토리 생성
os.makedirs('dir1/dir2')         # 중첩 디렉토리 생성 (부모 디렉토리 포함)
os.remove('file.txt')            # 파일 삭제
os.rmdir('dir')                  # 빈 디렉토리 삭제
os.rename('old.txt', 'new.txt')  # 파일/디렉토리 이름 변경

# 환경 및 프로세스
os.environ['PATH']               # 환경 변수 접근
os.getenv('USER')                # 환경 변수 값 얻기
os.system('ls -la')              # 시스템 명령어 실행 (반환값은 종료 코드)
```

✅ **os 모듈 주요 기능과 활용법:**
- 파일 시스템 탐색 및 조작 (파일/디렉토리 생성, 삭제, 이름 변경)
- 경로 관리 및 조작 (`os.path` 하위 모듈)
- 환경 변수 접근 및 관리
- 프로세스 관련 기능 (PID, 실행, 종료 등)
- 플랫폼 간 호환성을 위한 경로 처리 (Unix/Windows)

<br/>

### pathlib
```python
from pathlib import Path

# 경로 객체 생성
p = Path('.')                    # 현재 디렉토리
file_path = Path('dir/file.txt') # 파일 경로

# 경로 정보
print(file_path.name)            # 'file.txt' (파일명)
print(file_path.stem)            # 'file' (확장자 제외 파일명)
print(file_path.suffix)          # '.txt' (확장자)
print(file_path.parent)          # 'dir' (부모 디렉토리)
print(file_path.exists())        # 파일 존재 여부
print(file_path.is_file())       # 파일 여부
print(Path.home())               # 사용자 홈 디렉토리

# 경로 조작
new_path = file_path.with_name('newfile.txt')   # 이름만 변경
other_path = file_path.with_suffix('.md')       # 확장자만 변경
abs_path = file_path.absolute()                 # 절대 경로 반환

# 디렉토리 순회
for item in Path('.').glob('*.py'):             # 현재 디렉토리의 모든 .py 파일
    print(item)
for item in Path('.').rglob('*.py'):            # 모든 하위 디렉토리 포함 .py 파일
    print(item)

# 파일 조작
text_file = Path('example.txt')
text_file.write_text('Hello, World!')           # 파일에 텍스트 쓰기
content = text_file.read_text()                 # 파일 내용 읽기
```

✅ **pathlib 모듈 장점:**
- 객체 지향적인 경로 처리 (os.path보다 더 현대적이고 직관적)
- 메서드 체이닝 지원으로 간결한 코드 작성
- 파일 시스템 작업을 위한 통합 인터페이스 제공
- 경로 조작 및 정보 추출에 편리한 속성과 메서드
- Python 3.4부터 표준 라이브러리에 포함됨

<br/>

### shutil
```python
import shutil

# 파일 복사 및 이동
shutil.copy('src.txt', 'dst.txt')       # 파일 복사 (메타데이터 유지 안 함)
shutil.copy2('src.txt', 'dst.txt')      # 파일 복사 (메타데이터 유지)
shutil.copytree('src_dir', 'dst_dir')   # 디렉토리 트리 복사
shutil.move('src.txt', 'dst.txt')       # 파일 또는 디렉토리 이동

# 디렉토리 관리
shutil.rmtree('dir')                    # 디렉토리와 모든 내용 삭제 (주의 필요)

# 파일 압축 및 아카이브
shutil.make_archive('archive', 'zip', 'dir')   # 디렉토리를 ZIP으로 압축
shutil.unpack_archive('archive.zip', 'dir')    # 아카이브 압축 해제

# 디스크 공간
total, used, free = shutil.disk_usage('/')     # 디스크 사용량 확인
print(f"전체: {total // (2**30)}GB, 사용: {used // (2**30)}GB, 여유: {free // (2**30)}GB")
```

✅ **shutil 모듈 주요 기능:**
- 파일 및 디렉토리 고수준 작업 (복사, 이동, 삭제)
- 메타데이터 보존을 포함한 파일 복사 옵션
- 디렉토리 트리 전체 복사 및 삭제
- 파일 압축 및 압축 해제 기능
- 디스크 사용량 조회

<br/>

### glob
```python
import glob

# 파일 패턴 매칭
py_files = glob.glob('*.py')                 # 현재 디렉토리의 모든 .py 파일
all_py_files = glob.glob('**/*.py', recursive=True)  # 모든 하위 디렉토리 포함
markdown_files = glob.glob('docs/*.md')      # docs 디렉토리의 모든 .md 파일

# 복잡한 패턴
images = glob.glob('images/*.{jpg,png,gif}', recursive=True)  # 여러 확장자 지정
config_files = glob.glob('config[0-9].ini')  # 정규식 패턴 사용

# 결과 처리
for file in py_files:
    print(f"파이썬 파일: {file}")
```

✅ **glob 모듈 특징:**
- Unix 셸 스타일 경로명 패턴 확장 지원
- 정규표현식 같은 패턴 매칭으로 파일 검색
- 재귀적 검색으로 하위 디렉토리 탐색 가능
- 와일드카드(`*`, `?`, `[]`)를 사용한 유연한 파일 검색

<br/>

### tempfile
```python
import tempfile

# 임시 파일 생성
with tempfile.TemporaryFile() as f:
    f.write(b'임시 데이터')
    f.seek(0)
    data = f.read()  # b'임시 데이터'
    # 블록 종료 시 자동으로 파일 삭제

# 이름 있는 임시 파일
with tempfile.NamedTemporaryFile() as named_f:
    print(f"임시 파일 경로: {named_f.name}")
    # 블록 종료 시 자동으로 파일 삭제

# 임시 디렉토리
with tempfile.TemporaryDirectory() as tmpdir:
    print(f"임시 디렉토리: {tmpdir}")
    # 블록 종료 시 자동으로 디렉토리 삭제

# 직접 관리 (수동 삭제 필요)
temp_dir = tempfile.mkdtemp()
print(f"수동 관리 임시 디렉토리: {temp_dir}")
# 사용 후 반드시 shutil.rmtree(temp_dir)로 삭제해야 함
```

✅ **tempfile 모듈 유용성:**
- 안전한 임시 파일 및 디렉토리 생성
- 컨텍스트 관리자(`with` 문)를 통한 자동 정리
- 고유한 이름 자동 생성으로 충돌 방지
- 시스템 임시 디렉토리 활용
- 보안 및 권한 설정 옵션 제공

<br/>

---

## **3️⃣ 데이터 처리**

### json
```python
import json

# 파이썬 객체 → JSON 문자열
data = {'name': 'Kim', 'age': 25, 'languages': ['Python', 'JavaScript']}
json_str = json.dumps(data)                           # 기본 변환
pretty_json = json.dumps(data, indent=4)              # 들여쓰기 적용
kr_json = json.dumps(data, ensure_ascii=False)        # 한글 등 비ASCII 문자 그대로 유지

# JSON 문자열 → 파이썬 객체
json_str = '{"name": "Park", "age": 30}'
parsed_data = json.loads(json_str)
print(parsed_data['name'])  # 'Park'

# 파일 처리
with open('data.json', 'w', encoding='utf-8') as f:
    json.dump(data, f, ensure_ascii=False, indent=2)  # 파이썬 객체를 JSON 파일로 저장

with open('data.json', 'r', encoding='utf-8') as f:
    loaded_data = json.load(f)                        # JSON 파일을 파이썬 객체로 로드

# 커스텀 인코딩/디코딩
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

def person_encoder(obj):
    if isinstance(obj, Person):
        return {'name': obj.name, 'age': obj.age, '__type__': 'Person'}
    raise TypeError(f'Object of type {type(obj)} is not JSON serializable')

def person_decoder(obj):
    if '__type__' in obj and obj['__type__'] == 'Person':
        return Person(obj['name'], obj['age'])
    return obj

p = Person('Lee', 28)
json_str = json.dumps(p, default=person_encoder)
parsed_obj = json.loads(json_str, object_hook=person_decoder)
```

✅ **json 모듈 활용 포인트:**
- `dumps()`/`loads()`: 문자열 변환, `dump()`/`load()`: 파일 처리
- `indent` 매개변수로 가독성 높은 JSON 출력
- `ensure_ascii=False`로 한글 등 다국어 처리
- 커스텀 인코더/디코더로 사용자 정의 객체 직렬화
- JSON은 웹 API, 구성 파일, 데이터 교환 등에 널리 사용됨

<br/>

### pickle
```python
import pickle

# 복잡한 객체 생성
class CustomObject:
    def __init__(self, data):
        self.data = data
    
    def display(self):
        return f"CustomObject with data: {self.data}"

obj = CustomObject([1, 2, 3, {'key': 'value'}])
more_data = {
    'numbers': [1, 2, 3],
    'text': 'Hello World',
    'nested': {'a': 1, 'b': 2},
    'custom': obj
}

# 객체 직렬화 (메모리)
serialized = pickle.dumps(more_data)  # 바이트 문자열로 직렬화
deserialized = pickle.loads(serialized)  # 원래 객체로 복원
print(deserialized['custom'].display())  # 메서드 호출 가능

# 파일에 저장
with open('data.pkl', 'wb') as f:
    pickle.dump(more_data, f, protocol=pickle.HIGHEST_PROTOCOL)  # 최신 프로토콜 사용

# 파일에서 로드
with open('data.pkl', 'rb') as f:
    loaded_data = pickle.load(f)
```

✅ **pickle 모듈 주의사항과 특징:**
- 파이썬 전용 직렬화 형식 (다른 언어와 호환되지 않음)
- 복잡한 객체 구조와 클래스 인스턴스 보존
- 메서드와 동작을 포함한 객체 상태 유지
- **보안 주의**: 신뢰할 수 없는 소스의 pickle 데이터는 로드하지 말 것
- 다양한 프로토콜 버전 지원 (높은 버전일수록 효율적)
- 바이너리 형식으로 저장되어 텍스트 편집기로 열람 불가

<br/>

### csv
```python
import csv

# CSV 파일 쓰기
data = [
    ['이름', '나이', '직업'],
    ['김철수', 28, '개발자'],
    ['이영희', 32, '디자이너'],
    ['박지민', 24, '학생']
]

with open('data.csv', 'w', newline='', encoding='utf-8') as f:
    writer = csv.writer(f)
    writer.writerows(data)  # 여러 행 한번에 쓰기
    
    # 또는 행별로 쓰기
    # for row in data:
    #     writer.writerow(row)

# CSV 파일 읽기
with open('data.csv', 'r', encoding='utf-8') as f:
    reader = csv.reader(f)
    for row in reader:
        print(row)

# 딕셔너리로 처리
dict_data = [
    {'이름': '김철수', '나이': 28, '직업': '개발자'},
    {'이름': '이영희', '나이': 32, '직업': '디자이너'},
    {'이름': '박지민', '나이': 24, '직업': '학생'}
]

with open('dict_data.csv', 'w', newline='', encoding='utf-8') as f:
    fieldnames = ['이름', '나이', '직업']
    writer = csv.DictWriter(f, fieldnames=fieldnames)
    
    writer.writeheader()  # 헤더 쓰기
    writer.writerows(dict_data)  # 데이터 쓰기

# 딕셔너리로 읽기
with open('dict_data.csv', 'r', encoding='utf-8') as f:
    reader = csv.DictReader(f)
    for row in reader:
        print(f"{row['이름']}는 {row['나이']}세 {row['직업']}입니다.")
```

✅ **csv 모듈 특징:**
- 간단한 CSV 파일 읽기/쓰기 인터페이스 제공
- `writer`/`reader`: 기본 행 단위 처리
- `DictWriter`/`DictReader`: 컬럼 이름을 키로 활용한 딕셔너리 기반 처리
- 다양한 CSV 방언(dialect) 지원 및 사용자 정의 가능
- `newline=''` 설정으로 플랫폼 간 일관된 줄바꿈 처리
- 데이터 분석, 로그 처리, 데이터 교환 등에 유용

<br/>

### configparser
```python
import configparser

# 설정 파일 생성
config = configparser.ConfigParser()

# 섹션 및 값 설정
config['DEFAULT'] = {
    'ServerAliveInterval': '45',
    'Compression': 'yes',
    'CompressionLevel': '9'
}

config['bitbucket.org'] = {}
config['bitbucket.org']['User'] = 'hg'

config['topsecret.server.com'] = {}
server = config['topsecret.server.com']
server['Port'] = '50022'
server['ForwardX11'] = 'no'

# 파일에 저장
with open('example.ini', 'w') as f:
    config.write(f)

# 설정 파일 읽기
config = configparser.ConfigParser()
config.read('example.ini')

# 값 접근
print(config['DEFAULT']['Compression'])  # 'yes'
print(config['bitbucket.org']['User'])   # 'hg'

# 모든 섹션 순회
for section in config.sections():
    print(f"섹션: {section}")
    for key, value in config[section].items():
        print(f"  {key} = {value}")

# 타입 변환
port = config['topsecret.server.com'].getint('Port')  # 문자열을 정수로
compression = config['DEFAULT'].getboolean('Compression')  # 문자열을 불리언으로
```

✅ **configparser 활용 사례:**
- 애플리케이션 설정 파일 관리
- INI 형식 구성 파일 파싱 및 생성
- 섹션과 키-값 쌍 구조의 데이터 처리
- 문자열, 정수, 부동소수점, 불리언 값 자동 변환
- 기본값 섹션으로 공통 설정 제공

<br/>

## **4️⃣ 유틸리티**

### random
```python
import random

# 난수 생성
random.random()             # 0.0 ~ 1.0 사이 부동소수점
random.uniform(1.0, 10.0)   # 지정 범위 내 부동소수점
random.randint(1, 10)       # 1~10 사이 정수 (양 끝 포함)
random.randrange(0, 101, 2) # 0~100 사이 짝수

# 시퀀스 조작
items = ['apple', 'banana', 'cherry', 'date']
random.choice(items)        # 항목 하나 무작위 선택
random.choices(items, k=2)  # 중복 허용하여 k개 선택
random.sample(items, k=2)   # 중복 없이 k개 선택
random.shuffle(items)       # 시퀀스 섞기 (제자리)

# 확률 분포
random.gauss(0, 1)          # 가우시안 분포 (평균, 표준편차)
random.expovariate(1.0)     # 지수 분포

# 난수 발생기 상태 관리
state = random.getstate()   # 현재 상태 저장
random.setstate(state)      # 상태 복원
random.seed(12345)          # 시드 설정 (재현 가능한 난수)
```

✅ **random 모듈 활용 분야:**
- 게임, 시뮬레이션, 테스트 데이터 생성
- 통계적 샘플링, 무작위 선택
- 암호화 외 응용(**보안 용도로는 권장하지 않음**)
- 난수 생성 상태 관리로 재현 가능한 결과 생성
- 다양한 확률 분포 제공

<br/>

### collections
```python
from collections import Counter, defaultdict, deque, namedtuple, OrderedDict

# Counter: 요소 개수 세기
words = ['apple', 'banana', 'apple', 'cherry', 'banana', 'apple']
counter = Counter(words)
print(counter)  # Counter({'apple': 3, 'banana': 2, 'cherry': 1})
print(counter.most_common(2))  # [('apple', 3), ('banana', 2)]

# defaultdict: 기본값 제공 딕셔너리
word_lengths = defaultdict(int)  # 기본값 0
for word in words:
    word_lengths[word] += 1
print(word_lengths)  # defaultdict(<class 'int'>, {'apple': 3, 'banana': 2, 'cherry': 1})

# 자료형별 그룹핑
grouped = defaultdict(list)
for word in words:
    grouped[word[0]].append(word)  # 첫 글자별로 그룹화
print(grouped)  # defaultdict(<class 'list'>, {'a': ['apple', 'apple', 'apple'], 'b': ['banana', 'banana'], 'c': ['cherry']})

# deque: 양쪽에서 효율적 삽입/삭제 가능한 큐
queue = deque(['a', 'b', 'c'])
queue.append('d')          # 오른쪽 추가: deque(['a', 'b', 'c', 'd'])
queue.appendleft('z')      # 왼쪽 추가: deque(['z', 'a', 'b', 'c', 'd'])
queue.pop()                # 오른쪽 제거: 'd'
queue.popleft()            # 왼쪽 제거: 'z'
queue.rotate(1)            # 오른쪽으로 회전: deque(['c', 'a', 'b'])

# namedtuple: 필드명 있는 튜플
Person = namedtuple('Person', ['name', 'age', 'job'])
person = Person('Kim', 30, 'developer')
print(person.name)         # 'Kim'
print(person[0])           # 'Kim' (일반 튜플처럼 인덱스 접근도 가능)
name, age, job = person    # 언패킹 가능

# OrderedDict: 삽입 순서 유지 딕셔너리 (Python 3.7+에서는 일반 dict도 순서 유지)
ordered = OrderedDict()
ordered['first'] = 1
ordered['second'] = 2
ordered['third'] = 3
print(list(ordered.items()))  # [('first', 1), ('second', 2), ('third', 3)]
```

✅ **collections 모듈 장점:**
- 표준 컬렉션 타입의 특화된 확장 제공
- `Counter`: 요소 빈도 계산, 가장 흔한 요소 찾기
- `defaultdict`: 키 누락 시 기본값 자동 생성
- `deque`: 양쪽에서 효율적인 삽입/삭제를 지원하는 리스트형 컨테이너
- `namedtuple`: 필드명으로 접근 가능한 튜플 (가벼운 객체형)
- `OrderedDict`: 삽입 순서가 유지되는 딕셔너리 (Python 3.7+ 에서는 일반 dict도 가능)

<br/>

### itertools
```python
import itertools

# 무한 이터레이터
counter = itertools.count(start=1, step=2)  # 1, 3, 5, 7, ...
for i in itertools.islice(counter, 5):      # 처음 5개만
    print(i)  # 1, 3, 5, 7, 9

cycler = itertools.cycle(['A', 'B', 'C'])   # A, B, C, A, B, C, ...
for i in range(5):
    print(next(cycler))  # A, B, C, A, B

repeater = itertools.repeat('X', 3)         # X를 3번 반복
print(list(repeater))  # ['X', 'X', 'X']

# 조합형 이터레이터
letters = ['A', 'B', 'C']
numbers = [1, 2, 3]

# 카테시안 곱
for pair in itertools.product(letters, numbers):
    print(pair)  # ('A', 1), ('A', 2), ... ('C', 3)

# 순열 (모든 순서)
for perm in itertools.permutations(letters):
    print(perm)  # ('A', 'B', 'C'), ('A', 'C', 'B'), ... ('C', 'B', 'A')

# 조합 (순서 무관)
for comb in itertools.combinations(letters, 2):
    print(comb)  # ('A', 'B'), ('A', 'C'), ('B', 'C')

# 중복 조합
for comb in itertools.combinations_with_replacement(letters, 2):
    print(comb)  # ('A', 'A'), ('A', 'B'), ... ('C', 'C')

# 연결 및 그룹화
chain = itertools.chain(letters, numbers)  # A, B, C, 1, 2, 3
print(list(chain))

# 같은 값끼리 그룹화
data = [1, 1, 1, 2, 2, 3, 1, 1]
for key, group in itertools.groupby(data):
    print(key, list(group))  # 1 [1, 1, 1], 2 [2, 2], 3 [3], 1 [1, 1]

# 필터링
print(list(filter(lambda x: x % 2 == 0, range(10))))  # [0, 2, 4, 6, 8]
```

✅ **itertools 모듈 활용 방법:**
- 메모리 효율적인 이터레이터 사용으로 대용량 데이터 처리
- 복잡한 조합 논리를 간결하게 표현
- 무한 시퀀스 생성 및 처리
- 함수형 프로그래밍 스타일 적용
- 데이터 처리 파이프라인 구축

<br/>

### functools
```python
import functools

# 함수 래핑 및 수정
def log_function_call(func):
    @functools.wraps(func)  # 원본 함수 메타데이터 보존
    def wrapper(*args, **kwargs):
        print(f"Calling {func.__name__}")
        return func(*args, **kwargs)
    return wrapper

@log_function_call
def add(a, b):
    """두 수를 더한다"""
    return a + b

print(add(3, 5))  # "Calling add" 출력 후 8 반환
print(add.__name__)  # "add" (@wraps 덕분에 원본 이름 유지)
print(add.__doc__)   # "두 수를 더한다" (문서 유지)

# 부분 함수 적용
base_10 = functools.partial(int, base=10)
base_2 = functools.partial(int, base=2)
base_16 = functools.partial(int, base=16)

print(base_10('123'))    # 123
print(base_2('101010'))  # 42
print(base_16('1a'))     # 26

# 함수 캐싱
@functools.lru_cache(maxsize=None)
def fibonacci(n):
    if n < 2:
        return n
    return fibonacci(n-1) + fibonacci(n-2)

print(fibonacci(30))  # 빠르게 계산 (이미 계산된 값을 재사용)
print(fibonacci.cache_info())  # 캐시 통계 정보

# 연산자 함수
import operator
print(functools.reduce(operator.add, [1, 2, 3, 4, 5]))  # 15 (1+2+3+4+5)
print(functools.reduce(operator.mul, [1, 2, 3, 4, 5]))  # 120 (1*2*3*4*5)
```

✅ **functools 모듈 주요 기능:**
- `wraps`: 데코레이터 작성 시 원본 함수 메타데이터 보존
- `partial`: 일부 인자가 고정된 새 함수 생성
- `lru_cache`: 함수 호출 결과 캐싱으로 성능 향상
- `reduce`: 시퀀스를 단일 값으로 누적 처리
- `total_ordering`: 비교 메서드 자동 생성
- 함수형 프로그래밍 패턴 지원

<br/>

---

## **5️⃣ 웹 관련**

### urllib
```python
from urllib import request, parse, error

# 기본 GET 요청
try:
    response = request.urlopen('https://python.org')
    html = response.read()
    # 응답 정보
    print(f"상태 코드: {response.status}")
    print(f"헤더: {response.getheaders()}")
    
    # 응답 데이터 디코딩
    text = html.decode('utf-8')
except error.HTTPError as e:
    print(f"HTTP 오류: {e.code} {e.reason}")
except error.URLError as e:
    print(f"URL 오류: {e.reason}")

# POST 요청 및 데이터 전송
data = {'name': 'John', 'age': 25}
encoded_data = parse.urlencode(data).encode('utf-8')
post_req = request.Request('https://httpbin.org/post', data=encoded_data)
post_req.add_header('Content-Type', 'application/x-www-form-urlencoded')

try:
    post_response = request.urlopen(post_req)
    response_data = post_response.read().decode('utf-8')
    print(response_data)
except error.HTTPError as e:
    print(f"HTTP 오류: {e.code} {e.reason}")

# URL 파싱
parsed_url = parse.urlparse('https://www.example.com/path?query=value#fragment')
print(f"스키마: {parsed_url.scheme}")
print(f"네트위크 위치: {parsed_url.netloc}")
print(f"경로: {parsed_url.path}")
print(f"쿼리: {parsed_url.query}")
```

✅ **urllib 모듈 특징:**
- 기본적인 HTTP 요청 처리 기능 제공
- URL 조작 및 파싱 도구
- 다양한 프로토콜 지원 (HTTP, HTTPS, FTP 등)
- 에러 처리 및 예외 클래스
- **참고**: 더 사용하기 쉬운 대안으로 `requests` 라이브러리가 널리 사용됨

<br/>

### http.server
```python
import http.server
import socketserver

# 간단한 웹 서버 실행
PORT = 8000

# 기본 핸들러
handler = http.server.SimpleHTTPRequestHandler

# 사용자 정의 핸들러
class CustomHandler(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == '/':
            self.send_response(200)
            self.send_header('Content-type', 'text/html')
            self.end_headers()
            self.wfile.write(b"""
                <html>
                    <head><title>Python Server</title></head>
                    <body>
                        <h1>Hello from Python HTTP Server!</h1>
                        <p>This is a custom handler.</p>
                    </body>
                </html>
            """)
        else:
            self.send_response(404)
            self.send_header('Content-type', 'text/html')
            self.end_headers()
            self.wfile.write(b"404 Not Found")

# TCP 서버 설정
# 주석을 해제하고 실행하면 웹 서버가 시작됩니다
# with socketserver.TCPServer(("", PORT), CustomHandler) as httpd:
#     print(f"Serving at port {PORT}")
#     httpd.serve_forever()
```

✅ **http.server 모듈 사용 시나리오:**
- 간단한 웹 서버 구현
- 정적 파일 제공
- 웹 API 프로토타입 제작
- 개발 및 테스트용 서버 (프로덕션용으로는 권장하지 않음)
- 네트워크 디버깅 및 학습

<br/>

### webbrowser
```python
import webbrowser

# 기본 브라우저로 URL 열기
webbrowser.open('https://python.org')

# 새 창에서 열기
webbrowser.open_new('https://docs.python.org')

# 새 탭에서 열기
webbrowser.open_new_tab('https://pypi.org')

# 특정 브라우저 사용
chrome = webbrowser.get('chrome')  # 시스템에 따라 다를 수 있음
chrome.open('https://python.org')
```

✅ **webbrowser 모듈 활용:**
- 프로그램에서 웹 페이지 열기
- 도움말 문서 접근
- 사용자에게 웹 기반 정보 제공
- 기본 브라우저 또는 특정 브라우저 제어
- 크로스 플랫폼 지원

<br/>

### email
```python
import smtplib
from email.mime.text import MIMEText
from email.mime.multipart import MIMEMultipart
from email.mime.application import MIMEApplication
import os

# 이메일 메시지 구성
msg = MIMEMultipart()
msg['From'] = 'sender@example.com'
msg['To'] = 'recipient@example.com'
msg['Subject'] = '파이썬 이메일 테스트'

# 본문 추가
text = MIMEText('안녕하세요! 파이썬으로 보낸 이메일입니다.')
msg.attach(text)

# 첨부 파일 추가
filename = 'document.pdf'
if os.path.exists(filename):  # 파일이 존재하는 경우에만
    with open(filename, 'rb') as f:
        attachment = MIMEApplication(f.read(), _subtype='pdf')
        attachment.add_header('Content-Disposition', 'attachment', filename=filename)
        msg.attach(attachment)

# 이메일 전송 (실제 전송하려면 주석 해제 및 서버 정보 수정)
"""
# SMTP 서버 연결
server = smtplib.SMTP('smtp.gmail.com', 587)
server.starttls()  # TLS 보안 시작
server.login('your_email@gmail.com', 'your_password')

# 메시지 전송
server.send_message(msg)
server.quit()
"""

print(msg.as_string())  # 이메일 내용 출력
```

✅ **email 모듈 기능:**
- 이메일 메시지 생성 및 파싱
- MIME 형식 지원 (텍스트, HTML, 이미지, 첨부 파일 등)
- 헤더 필드 관리
- `smtplib`와 함께 사용하여 이메일 전송
- 국제화 지원 (유니코드, 문자 인코딩)

<br/>

---

## **6️⃣ 시스템 및 프로세스**

### sys
```python
import sys

# 파이썬 인터프리터 정보
print(f"파이썬 버전: {sys.version}")
print(f"플랫폼: {sys.platform}")
print(f"실행 경로: {sys.executable}")
print(f"최대 정수 크기: {sys.maxsize}")

# 모듈 경로
for path in sys.path:
    print(path)

# 명령행 인수
print(f"스크립트 이름: {sys.argv[0]}")
print(f"인수들: {sys.argv[1:]}")  # 예: python script.py arg1 arg2 실행 시

# 표준 입출력
sys.stdout.write("표준 출력에 직접 쓰기\n")
sys.stderr.write("오류 출력에 쓰기\n")
name = sys.stdin.readline().strip()  # 입력 받기

# 프로그램 종료
# sys.exit(0)  # 종료 코드 0으로 종료
```

✅ **sys 모듈 주요 기능:**
- 인터프리터 상태 및 설정 접근
- 명령행 인수 처리
- 모듈 검색 경로 관리
- 표준 입출력 스트림 접근
- 프로그램 종료 제어
- 메모리 관리 및 참조 카운트 조회

<br/>

### subprocess
```python
import subprocess

# 간단한 명령 실행
result = subprocess.run(['ls', '-la'], capture_output=True, text=True)
print(f"반환 코드: {result.returncode}")
print(f"표준 출력: {result.stdout}")
print(f"표준 오류: {result.stderr}")

# 셸을 통한 명령 실행 (주의: 셸 주입 공격 가능성)
shell_result = subprocess.run('echo $HOME', shell=True, capture_output=True, text=True)
print(shell_result.stdout)

# 에러 처리
try:
    result = subprocess.run(['command_not_found'], capture_output=True, text=True, check=True)
except subprocess.CalledProcessError as e:
    print(f"오류 발생: {e}")

# 파이프라인
ps = subprocess.Popen(['ps', 'aux'], stdout=subprocess.PIPE)
grep = subprocess.Popen(['grep', 'python'], stdin=ps.stdout, stdout=subprocess.PIPE, text=True)
ps.stdout.close()  # grep의 stdin이 닫힐 때 ps도 종료되도록 함
output = grep.communicate()[0]
print(output)
```

✅ **subprocess 모듈 장점:**
- 외부 명령어 실행 및 결과 처리
- 파이프 라인 구성 및 입출력 리다이렉션
- 비동기 프로세스 실행
- 에러 처리 및 반환 코드 확인
- 셸 명령어 실행 (보안에 주의)
- os.system()보다 더 많은 기능과 제어 제공

<br/>

### threading
```python
import threading
import time
import concurrent.futures

# 스레드로 실행할 함수
def worker(name, delay):
    print(f"{name} 시작")
    time.sleep(delay)
    print(f"{name} 완료")
    return name

# 기본 스레드 생성 및 실행
t1 = threading.Thread(target=worker, args=("스레드-1", 2))
t2 = threading.Thread(target=worker, args=("스레드-2", 1))

t1.start()
t2.start()

t1.join()  # 스레드 완료 대기
t2.join()

print("모든 스레드 완료")

# 스레드 풀 사용
with concurrent.futures.ThreadPoolExecutor(max_workers=3) as executor:
    # 여러 작업 실행 및 결과 수집
    futures = [executor.submit(worker, f"작업-{i}", i) for i in range(1, 4)]
    
    # 완료된 작업 처리
    for future in concurrent.futures.as_completed(futures):
        try:
            result = future.result()
            print(f"결과: {result}")
        except Exception as e:
            print(f"작업 실패: {e}")

# 락 사용 예제
counter = 0
counter_lock = threading.Lock()

def increment():
    global counter
    for _ in range(100000):
        with counter_lock:  # 락 사용하여 동시성 문제 방지
            counter += 1

t1 = threading.Thread(target=increment)
t2 = threading.Thread(target=increment)
t1.start()
t2.start()
t1.join()
t2.join()

print(f"최종 카운터 값: {counter}")  # 예상값: 200000
```

✅ **threading 모듈 활용 시나리오:**
- I/O 바운드 작업 병렬 처리
- 백그라운드 작업 실행
- 응답성 향상 (UI 스레드 블로킹 방지)
- 락, 세마포어, 이벤트 등으로 동기화 처리
- 스레드 간 통신 및 데이터 공유
- 스레드 풀로 작업 관리

<br/>

---

## **7️⃣ 네트워킹 및 통신**

### socket
```python
import socket

# 기본 클라이언트 소켓
client = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
try:
    client.connect(('python.org', 80))
    client.sendall(b'GET / HTTP/1.1\r\nHost: python.org\r\n\r\n')
    response = client.recv(4096)
    print(response.decode()[:200])  # 앞부분만 출력
finally:
    client.close()

# 간단한 서버 예제
def start_server():
    server = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    server.bind(('localhost', 12345))
    server.listen(5)
    print("서버가 localhost:12345에서 대기 중...")
    
    # 클라이언트 처리 함수
    def handle_client(client_socket):
        request = client_socket.recv(1024)
        print(f"수신: {request.decode()}")
        client_socket.send(b"Hello from Python Socket Server!")
        client_socket.close()
    
    try:
        while True:
            client, addr = server.accept()
            print(f"연결: {addr}")
            handle_client(client)
    except KeyboardInterrupt:
        print("서버 종료")
    finally:
        server.close()

# start_server()  # 실행하려면 주석 해제
```

✅ **socket 모듈 기능:**
- 저수준 네트워크 통신 인터페이스
- TCP/IP, UDP, Unix 소켓 등 지원
- 클라이언트 및 서버 소켓 생성
- 비차단 및 타임아웃 설정 가능
- 데이터 전송, 수신, 연결 관리

<br/>

## **주요 팁**
✅ **모범 사례:**
- 파일 처리 시 with 문 사용으로 자동 리소스 정리
- JSON 처리 시 `ensure_ascii=False` 옵션으로 한글 등 유니코드 문자 유지
- 시스템 명령어 실행은 os.system() 대신 subprocess 모듈 권장
- 멀티스레드 사용 시 threading.Lock()으로 공유 자원 보호
- 시간 측정은 time.time()보다 time.perf_counter() 사용
- 디렉토리 경로 처리는 문자열 연결보다 os.path.join() 또는 pathlib 사용
- 설정 파일 관리는 환경 변수보다 configparser 활용
- 네트워크 통신은 가능하면 고수준 라이브러리(requests 등) 사용
- 임시 파일/디렉토리는 직접 생성보다 tempfile 모듈 활용
- 간단한 웹 서버는 http.server 모듈로 빠르게 구현

<br/>

---