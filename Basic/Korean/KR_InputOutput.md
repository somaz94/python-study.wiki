### 📌 Python 입출력(Input/Output) 개념 정리

---

## **1️⃣ 사용자 입력 (Input)**

파이썬에서는 `input()` 함수를 사용하여 사용자로부터 입력을 받을 수 있다.

```python
# 기본 입력
name = input()

# 프롬프트와 함께 입력 받기
age = input("나이를 입력하세요: ")

# 숫자 입력 받기 (문자열을 숫자로 변환)
number = int(input("숫자를 입력하세요: "))
```

⚠️ **주의사항:**
- `input()`은 항상 문자열(string)을 반환
- 숫자를 입력받을 때는 `int()` 또는 `float()`로 변환 필요

## **2️⃣ 출력 (Print)**

### 1. 기본 출력

```python
# 단순 출력
print("Hello, World!")

# 변수 출력
name = "Alice"
age = 25
print(name, age)

# f-string 사용
print(f"이름: {name}, 나이: {age}")
```

### 2. 출력 옵션

```python
# 구분자(sep) 지정
print("Hello", "World", sep="-")  # Hello-World

# 끝문자(end) 지정
print("Hello", end="!")  # Hello!
print("World")  # World

# 여러 줄 출력
print("""
첫 번째 줄
두 번째 줄
세 번째 줄
""")
```

### 3. 포맷팅

```python
# % 연산자 사용
print("이름: %s, 나이: %d" % (name, age))

# format() 메서드 사용
print("이름: {}, 나이: {}".format(name, age))

# f-string (Python 3.6+)
print(f"이름: {name}, 나이: {age}")
```

## **3️⃣ 파일 입출력**

```python
# 파일 쓰기
with open('test.txt', 'w') as f:
    f.write('Hello, World!')

# 파일 읽기
with open('test.txt', 'r') as f:
    content = f.read()
    print(content)
```

✅ **입출력 Tip:**
- 사용자 입력 검증 항상 수행
- 적절한 에러 처리 구현
- 명확한 프롬프트 메시지 사용
- 파일 작업 시 with 문 활용
