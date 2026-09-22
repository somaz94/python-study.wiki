# Python Comprehension 개념 정리

---

## **1️⃣ List Comprehension**

리스트를 간단하게 생성하는 방법이다.<br/>

```python
# 기본 형식
# [표현식 for 항목 in 반복가능객체 if 조건문]

# 예제 1: 0-9의 제곱 수 리스트
squares = [x**2 for x in range(10)]
# [0, 1, 4, 9, 16, 25, 36, 49, 64, 81]

# 예제 2: 짝수만 포함하는 리스트
evens = [x for x in range(10) if x % 2 == 0]
# [0, 2, 4, 6, 8]

# 예제 3: 중첩 반복문
matrix = [[i+j for j in range(3)] for i in range(3)]
# [[0,1,2], [1,2,3], [2,3,4]]
```

✅ **특징:**<br/>
- 간결한 리스트 생성
- 조건문 포함 가능
- 중첩 반복문 지원

<br/>

---

## **2️⃣ Dictionary Comprehension**

딕셔너리를 간단하게 생성하는 방법이다.<br/>

```python
# 기본 형식
# {키_표현식: 값_표현식 for 항목 in 반복가능객체}

# 예제 1: 숫자:제곱 쌍의 딕셔너리
squares = {x: x**2 for x in range(5)}
# {0: 0, 1: 1, 2: 4, 3: 9, 4: 16}

# 예제 2: 조건문 포함
even_squares = {x: x**2 for x in range(5) if x % 2 == 0}
# {0: 0, 2: 4, 4: 16}

# 예제 3: 기존 딕셔너리 변환
prices = {'apple': 2.0, 'orange': 3.0, 'banana': 1.0}
doubled = {k: v*2 for k, v in prices.items()}
# {'apple': 4.0, 'orange': 6.0, 'banana': 2.0}
```

✅ **특징:**<br/>
- 키-값 쌍 생성
- 기존 딕셔너리 변환
- 조건부 필터링

<br/>

---

## **3️⃣ Set Comprehension**

집합을 간단하게 생성하는 방법이다.<br/>

```python
# 기본 형식
# {표현식 for 항목 in 반복가능객체 if 조건문}

# 예제 1: 문자열의 고유 문자
chars = {c for c in 'hello world'}
# {'h', 'e', 'l', 'o', 'w', 'r', 'd', ' '}

# 예제 2: 조건문 포함
vowels = {c for c in 'hello world' if c in 'aeiou'}
# {'e', 'o'}
```

✅ **특징:**<br/>
- 중복 제거
- 고유 요소 수집
- 집합 연산 지원

<br/>

---

## **4️⃣ Generator Comprehension**

메모리 효율적인 방식으로 값을 생성하는 방법이다.<br/>

```python
# 기본 형식
# (표현식 for 항목 in 반복가능객체 if 조건문)

# 예제 1: 제곱 수 생성
squares = (x**2 for x in range(10))
# 제너레이터 객체 반환

# 사용 예
for square in squares:
    print(square)  # 하나씩 생성하여 출력
```

✅ **특징:**<br/>
- 메모리 효율적
- 지연 평가
- 이터레이터 프로토콜

<br/>

---

## **5️⃣ 중첩된 Comprehension**

여러 반복문을 조합하여 복잡한 데이터 구조를 생성하는 방법이다.<br/>

```python
# 예제 1: 2차원 리스트 평탄화
matrix = [[1, 2, 3], [4, 5, 6], [7, 8, 9]]
flattened = [x for row in matrix for x in row]
# [1, 2, 3, 4, 5, 6, 7, 8, 9]

# 예제 2: 조건문 포함한 중첩 컴프리헨션
result = [x+y for x in [1,2,3] for y in [10,20,30] if (x+y) % 2 == 0]
```

✅ **특징:**<br/>
- 복잡한 데이터 구조 처리
- 다중 반복문 지원
- 조건부 필터링

<br/>

---

## **6️⃣ 성능과 가독성**

컴프리헨션은 성능과 가독성 사이의 균형을 고려해야 한다.<br/>

```python
# 일반 반복문
squares_loop = []
for i in range(10):
    squares_loop.append(i**2)

# 컴프리헨션
squares_comp = [i**2 for i in range(10)]

# 너무 복잡한 컴프리헨션 (가독성 ↓)
complex_comp = [x+y for x in range(10) if x % 2 == 0 
              for y in range(10) if y % 3 == 0]

# 위 표현을 일반 반복문으로 개선
better_readability = []
for x in range(10):
    if x % 2 == 0:
        for y in range(10):
            if y % 3 == 0:
                better_readability.append(x+y)
```

✅ **특징:**<br/>
- 간결성: 컴프리헨션이 일반 반복문보다 더 간결
- 성능: 일반적으로 컴프리헨션이 미세하게 더 빠름
- 가독성: 복잡한 경우 일반 반복문이 더 읽기 쉬움
- 메모리: 제너레이터 컴프리헨션이 가장 메모리 효율적

<br/>

---

## **7️⃣ 실용적인 예제**

컴프리헨션의 일반적인 사용 사례들이다.<br/>

```python
# 파일 경로 처리
import os
files = [f for f in os.listdir('.') if f.endswith('.py')]

# 데이터 변환 및 필터링
data = [{'name': 'Alice', 'age': 25}, {'name': 'Bob', 'age': 30}, 
        {'name': 'Charlie', 'age': 17}, {'name': 'Dave', 'age': 22}]
adults = [person['name'] for person in data if person['age'] >= 18]
# ['Alice', 'Bob', 'Dave']

# 단어 빈도 계산
text = "hello world hello python world"
word_freq = {word: text.split().count(word) for word in set(text.split())}
# {'hello': 2, 'world': 2, 'python': 1}

# 행렬 전치
matrix = [[1, 2, 3], [4, 5, 6], [7, 8, 9]]
transposed = [[row[i] for row in matrix] for i in range(len(matrix[0]))]
# [[1, 4, 7], [2, 5, 8], [3, 6, 9]]
```

✅ **응용 사례:**<br/>
- 파일 시스템 작업
- 데이터 전처리 및 변환
- 텍스트 처리
- 행렬 연산
- API 응답 데이터 처리

<br/>

---

## **주요 팁**

✅ **모범 사례:**<br/>
- 가독성을 고려하여 적절히 사용
- 복잡한 컴프리헨션은 일반 반복문으로 작성
- 제너레이터 컴프리헨션은 대용량 데이터 처리시 유용
- 중첩된 컴프리헨션은 신중하게 사용
- 라인 길이 80자를 넘는 컴프리헨션은 여러 줄로 나누기
- 주석으로 복잡한 컴프리헨션의 의도를 설명
- 중복 계산을 피하기 위해 변수 활용
- 가능하면 내장 함수(map, filter)보다 컴프리헨션 선호
- 여러 조건이 있는 경우 복합 조건보다 다중 필터링 고려
- BeautifulSoup, pandas 같은 라이브러리와 조합하여 사용

<br/>

---