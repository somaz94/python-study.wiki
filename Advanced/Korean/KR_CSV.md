# 파이썬 CSV 처리

## 1. CSV 기초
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

## 2. DictReader와 DictWriter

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

## 3. CSV 파일 포맷 설정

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

## 4. 데이터 검증과 변환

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

## 5. 대용량 CSV 처리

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

def process_chunk(chunk):
    # 청크 단위로 데이터 처리
    for row in chunk:
        # 데이터 처리 로직
        pass
```

## 6. 실용적인 예제

### 데이터 분석 도구
```python
class CSVAnalyzer:
    def __init__(self, file_path):
        self.file_path = file_path
        self.data = []
        self.load_data()
    
    def load_data(self):
        with open(self.file_path, 'r', encoding='utf-8') as file:
            reader = csv.DictReader(file)
            self.data = list(reader)
    
    def get_column_stats(self, column_name):
        values = [float(row[column_name]) for row in self.data 
                 if row[column_name].isdigit()]
        return {
            'count': len(values),
            'mean': sum(values) / len(values),
            'min': min(values),
            'max': max(values)
        }
    
    def filter_rows(self, condition):
        return [row for row in self.data if condition(row)]
```

### 데이터 변환기
```python
class CSVTransformer:
    def __init__(self, input_file, output_file):
        self.input_file = input_file
        self.output_file = output_file
        self.transformations = []
    
    def add_transformation(self, column, func):
        self.transformations.append((column, func))
    
    def transform(self):
        with open(self.input_file, 'r', encoding='utf-8') as infile:
            reader = csv.DictReader(infile)
            fieldnames = reader.fieldnames
            
            with open(self.output_file, 'w', newline='', 
                     encoding='utf-8') as outfile:
                writer = csv.DictWriter(outfile, fieldnames=fieldnames)
                writer.writeheader()
                
                for row in reader:
                    for column, func in self.transformations:
                        if column in row:
                            row[column] = func(row[column])
                    writer.writerow(row)

# 사용 예시
transformer = CSVTransformer('input.csv', 'output.csv')
transformer.add_transformation('나이', lambda x: str(int(x) + 1))
transformer.add_transformation('이름', str.upper)
transformer.transform()
```

## 7. 주요 팁
- 인코딩 지정 (UTF-8)
- newline='' 설정
- 큰 파일은 청크 단위로 처리
- 데이터 검증 구현
- 에러 처리 추가
- 메모리 사용량 고려
- pandas 활용 고려
