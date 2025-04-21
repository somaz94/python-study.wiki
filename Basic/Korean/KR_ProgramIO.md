
# Python 프로그램 입출력(Program I/O) 개념 정리

---

## **1️⃣ 명령줄 인수 (Command Line Arguments)**

파이썬 프로그램은 `sys.argv`를 통해 명령줄 인수를 받을 수 있다.

```python
# 기본 명령줄 인수 처리
import sys

def main():
    # argv[0]은 스크립트 이름
    # argv[1:]은 실제 인수들
    args = sys.argv[1:]
    for arg in args:
        print(f"인수: {arg}")

if __name__ == "__main__":
    main()
```

## **2️⃣ argparse 모듈 사용**

더 복잡한 명령줄 인수 처리를 위해 `argparse` 모듈을 사용할 수 있습니다.

```python
import argparse

def main():
    # 파서 생성
    parser = argparse.ArgumentParser(description='프로그램 설명')
    
    # 인수 추가
    parser.add_argument('--name', type=str, help='이름을 입력하세요')
    parser.add_argument('--age', type=int, help='나이를 입력하세요')
    
    # 인수 파싱
    args = parser.parse_args()
    
    # 인수 사용
    if args.name:
        print(f"이름: {args.name}")
    if args.age:
        print(f"나이: {args.age}")

if __name__ == "__main__":
    main()
```

## **3️⃣ 환경 변수 사용**

```python
import os

# 환경 변수 읽기
path = os.environ.get('PATH')
home = os.environ.get('HOME')

# 환경 변수 설정
os.environ['MY_VAR'] = 'value'

# 모든 환경 변수 출력
for key, value in os.environ.items():
    print(f"{key}: {value}")
```

## **4️⃣ 표준 입출력 리다이렉션**

```python
import sys

# 표준 출력을 파일로 리다이렉션
with open('output.txt', 'w') as f:
    # 원래 표준 출력 저장
    original_stdout = sys.stdout
    sys.stdout = f
    
    print("이 내용은 파일로 저장됩니다.")
    
    # 표준 출력 복구
    sys.stdout = original_stdout

# 표준 입력을 파일에서 읽기
with open('input.txt', 'r') as f:
    original_stdin = sys.stdin
    sys.stdin = f
    
    # 파일에서 입력 읽기
    line = input()
    
    sys.stdin = original_stdin
```

✅ **프로그램 입출력 Tip:**
- 적절한 인수 검증 구현
- 도움말 메시지 제공
- 오류 처리 구현
- 환경 변수 기본값 설정

<br/>

---