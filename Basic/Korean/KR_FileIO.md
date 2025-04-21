# Python 파일 입출력(File I/O) 개념 정리

---

## **1️⃣ 파일 열기/닫기**

파이썬에서는 `open()` 함수를 사용하여 파일을 열 수 있다.

```python
# 기본 파일 열기/닫기
file = open('example.txt', 'w')  # 쓰기 모드로 파일 열기
file.close()                     # 파일 닫기

# with 문을 사용한 파일 처리 (권장)
with open('example.txt', 'w') as file:
    file.write('Hello, World!')  # 자동으로 파일이 닫힘
```

### 파일 모드
- `'r'`: 읽기 모드 (기본값)
- `'w'`: 쓰기 모드 (파일 내용 덮어쓰기)
- `'a'`: 추가 모드 (파일 끝에 내용 추가)
- `'b'`: 바이너리 모드
- `'t'`: 텍스트 모드 (기본값)

## **2️⃣ 파일 쓰기**

```python
# 단순 텍스트 쓰기
with open('test.txt', 'w') as f:
    f.write('Hello\n')
    f.write('World\n')

# print() 함수로 파일에 쓰기
with open('test.txt', 'w') as f:
    print('Hello', file=f)
    print('World', file=f)

# 리스트의 내용을 파일에 쓰기
lines = ['Line 1', 'Line 2', 'Line 3']
with open('test.txt', 'w') as f:
    f.writelines(line + '\n' for line in lines)
```

## **3️⃣ 파일 읽기**

```python
# 전체 내용 읽기
with open('test.txt', 'r') as f:
    content = f.read()
    print(content)

# 한 줄씩 읽기
with open('test.txt', 'r') as f:
    line = f.readline()
    print(line)

# 모든 줄을 리스트로 읽기
with open('test.txt', 'r') as f:
    lines = f.readlines()
    for line in lines:
        print(line.strip())

# for 문으로 파일 읽기
with open('test.txt', 'r') as f:
    for line in f:
        print(line.strip())
```

## **4️⃣ 파일 관리**

```python
import os

# 파일 존재 여부 확인
if os.path.exists('test.txt'):
    print('파일이 존재합니다')

# 파일 삭제
os.remove('test.txt')

# 파일 이름 변경
os.rename('old.txt', 'new.txt')

# 디렉토리 생성
os.makedirs('new_directory', exist_ok=True)
```

✅ **파일 처리 Tip:**
- 항상 `with` 문 사용 권장
- 적절한 예외 처리 구현
- 파일 경로는 `os.path` 사용
- 큰 파일은 한 줄씩 처리

<br/>

---