### 📌 Python 반복문(For) 개념 정리

---

## **1️⃣ for문이란?**

for문은 시퀀스(리스트, 튜플, 문자열 등)의 요소들을 순차적으로 반복하는 반복문이다. while문과 달리 정해진 횟수만큼 반복하는 데 주로 사용된다.

```python
# 기본 for문 구조
for 변수 in 시퀀스:
    수행할_문장1
    수행할_문장2
    ...

# 예제
fruits = ['apple', 'banana', 'orange']
for fruit in fruits:
    print(fruit)
```

✅ **특징:** 
- 시퀀스의 모든 요소를 순회
- 자동으로 다음 요소로 이동
- 들여쓰기로 코드 블록 구분

---

## **2️⃣ range() 함수**

```python
# range() 기본 사용법
for i in range(5):          # 0부터 4까지
    print(i)

# 시작과 끝 지정
for i in range(1, 6):      # 1부터 5까지
    print(i)

# 스텝 지정
for i in range(0, 10, 2):  # 0부터 9까지 2씩 증가
    print(i)               # 0, 2, 4, 6, 8 출력
```

✅ **range() 특징:**
- `range(끝)`: 0부터 끝-1까지
- `range(시작, 끝)`: 시작부터 끝-1까지
- `range(시작, 끝, 스텝)`: 시작부터 끝-1까지 스텝만큼 증가

---

## **3️⃣ 반복문 제어**

```python
# break 사용
for i in range(10):
    if i == 5:
        break
    print(i)

# continue 사용
for i in range(10):
    if i % 2 == 0:
        continue    # 짝수면 건너뛰기
    print(i)       # 홀수만 출력
```

✅ **제어문:**
- `break`: 반복문 완전히 종료
- `continue`: 현재 반복 건너뛰기

---

## **4️⃣ 리스트 컴프리헨션**

```python
# 기본 형태
squares = [x**2 for x in range(10)]

# 조건문 포함
even_squares = [x**2 for x in range(10) if x % 2 == 0]

# 중첩 반복문
matrix = [[i*j for j in range(3)] for i in range(3)]

# 기존 방식과 비교
# 기존 방식
squares = []
for x in range(10):
    squares.append(x**2)

# 컴프리헨션
squares = [x**2 for x in range(10)]
```

✅ **컴프리헨션 장점:**
- 코드 간결성
- 가독성 향상
- 성능 최적화
- 직관적인 표현

---

## **5️⃣ 활용 예제**

```python
# 구구단 출력
for i in range(2, 10):
    for j in range(1, 10):
        print(f"{i} x {j} = {i*j}")
    print()

# 리스트 순회하며 처리
scores = [90, 85, 77, 65, 97]
for i, score in enumerate(scores):
    print(f"학생{i+1}: {score}점")

# 딕셔너리 순회
person = {'name': 'John', 'age': 30, 'city': 'Seoul'}
for key, value in person.items():
    print(f"{key}: {value}")
```

✅ **활용 Tip:**
- `enumerate()`: 인덱스와 값을 함께 순회
- `zip()`: 여러 시퀀스 동시 순회
- `items()`: 딕셔너리의 키-값 쌍 순회
