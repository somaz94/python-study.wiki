# Python CSV 처리 개념 정리

---

## **1️⃣ CSV 기초**

CSV(Comma-Separated Values)는 쉼표로 구분된 데이터를 저장하는 텍스트 파일 형식입니다.

```python
import csv

# CSV 파일 읽기
with open('data.csv', 'r', encoding='utf-8') as file:
    reader = csv.reader(file)
    for row in reader:
        print(row)

# CSV 파일 쓰기
data = [
    ['이름', '나이', '도시'],
    ['John', '30', 'New York'],
    ['Alice', '25', 'London']
]

with open('output.csv', 'w', newline='', encoding='utf-8') as file:
    writer = csv.writer(file)
    writer.writerows(data)
```

✅ **특징:**
- 간단한 데이터 구조
- 텍스트 기반 형식
- 범용적 호환성

<br/>

---

## **2️⃣ DictReader와 DictWriter**

```python
# 딕셔너리 형태로 읽기
with open('data.csv', 'r', encoding='utf-8') as file:
    reader = csv.DictReader(file)
    for row in reader:
        print(f"이름: {row['이름']}, 나이: {row['나이']}")

# 딕셔너리 형태로 쓰기
data = [
    {'이름': 'John', '나이': '30', '도시': 'New York'},
    {'이름': 'Alice', '나이': '25', '도시': 'London'}
]

with open('output.csv', 'w', newline='', encoding='utf-8') as file:
    fieldnames = ['이름', '나이', '도시']
    writer = csv.DictWriter(file, fieldnames=fieldnames)
    writer.writeheader()
    writer.writerows(data)
```

✅ **특징:**
- 헤더 기반 접근
- 딕셔너리 형태 처리
- 직관적인 데이터 처리

<br/>

---

## **3️⃣ CSV 파일 포맷 설정**

```python
# 커스텀 구분자 사용
with open('data.tsv', 'r', encoding='utf-8') as file:
    reader = csv.reader(file, delimiter='\t')
    for row in reader:
        print(row)

# 커스텀 따옴표 처리
csv.register_dialect('custom', 
    delimiter=';',
    quotechar='"',
    quoting=csv.QUOTE_MINIMAL,
    escapechar='\\'
)

with open('output.csv', 'w', newline='', encoding='utf-8') as file:
    writer = csv.writer(file, dialect='custom')
    writer.writerows(data)
```

✅ **특징:**
- 구분자 설정
- 인용 부호 처리
- 사용자 정의 형식

<br/>

---

## **4️⃣ 데이터 검증과 변환**

```python
def validate_row(row):
    try:
        # 나이 필드 검증
        age = int(row['나이'])
        if age < 0 or age > 150:
            raise ValueError("유효하지 않은 나이")
        
        # 이메일 필드 검증
        if '@' not in row['이메일']:
            raise ValueError("유효하지 않은 이메일")
        
        return True
    except Exception as e:
        print(f"검증 실패: {e}")
        return False

def process_csv(input_file, output_file):
    with open(input_file, 'r', encoding='utf-8') as infile:
        reader = csv.DictReader(infile)
        valid_rows = [row for row in reader if validate_row(row)]
        
    with open(output_file, 'w', newline='', encoding='utf-8') as outfile:
        writer = csv.DictWriter(outfile, fieldnames=reader.fieldnames)
        writer.writeheader()
        writer.writerows(valid_rows)
```

✅ **특징:**
- 데이터 유효성 검사
- 자동 형변환
- 에러 처리

<br/>

---

## **5️⃣ 대용량 CSV 처리**

```python
def process_large_csv(file_path, chunk_size=1000):
    with open(file_path, 'r', encoding='utf-8') as file:
        reader = csv.reader(file)
        header = next(reader)  # 헤더 읽기
        
        chunk = []
        for row in reader:
            chunk.append(row)
            
            if len(chunk) >= chunk_size:
                process_chunk(chunk)
                chunk = []
        
        # 남은 데이터 처리
        if chunk:
            process_chunk(chunk)
```

✅ **특징:**
- 메모리 효율적 처리
- 청크 단위 처리
- 대용량 파일 지원

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 인코딩 지정 (UTF-8)
- newline='' 설정
- 큰 파일은 청크 단위로 처리
- 데이터 검증 구현
- 에러 처리 추가
- 메모리 사용량 고려
- pandas 활용 고려

<br/>

---