### 📌 Python 조건문(If) 개념 정리

---

## **1️⃣ if문이란?**

if문은 특정 조건에 따라 다른 코드를 실행하게 하는 제어문이다. 조건이 참(True)일 때와 거짓(False)일 때 서로 다른 코드를 실행할 수 있다.

```python
# 기본 if문 구조
if 조건:
    # 조건이 참일 때 실행할 코드
    수행할_문장1
    수행할_문장2
else:
    # 조건이 거짓일 때 실행할 코드
    수행할_문장A
    수행할_문장B
```

✅ **주의사항:** 
- 콜론(:) 필수
- 들여쓰기 필수 (보통 4칸 공백 사용)
- 들여쓰기는 일관성 있게 사용

---

## **2️⃣ 조건문 작성하기**

```python
# 비교 연산자 사용
x = 10
if x > 0:
    print("양수입니다")

# 논리 연산자 사용
age = 25
money = 5000
if age >= 20 and money >= 10000:
    print("입장 가능")

# in, not in 연산자
fruits = ['apple', 'banana', 'orange']
if 'apple' in fruits:
    print("사과가 있습니다")
```

✅ **주요 연산자:**
- 비교: `<`, `>`, `==`, `!=`, `>=`, `<=`
- 논리: `and`, `or`, `not`
- 멤버십: `in`, `not in`

---

## **3️⃣ elif 사용하기**

```python
# 여러 조건 처리
score = 85
if score >= 90:
    grade = 'A'
elif score >= 80:
    grade = 'B'
elif score >= 70:
    grade = 'C'
else:
    grade = 'D'

# 중첩 조건문
if score >= 60:
    if score >= 90:
        grade = 'A'
    else:
        grade = 'B'
else:
    grade = 'F'
```

✅ **elif 특징:**
- 여러 개의 조건 처리 가능
- if문 다음에만 사용 가능
- else문 이전에 위치

---

## **4️⃣ 조건부 표현식**

```python
# 일반적인 if-else문
if score >= 60:
    message = "합격"
else:
    message = "불합격"

# 조건부 표현식
message = "합격" if score >= 60 else "불합격"

# 중첩 조건부 표현식
grade = 'A' if score >= 90 else 'B' if score >= 80 else 'C'
```

✅ **장점:**
- 코드 간결성
- 가독성 향상
- 한 줄로 표현 가능

---

## **5️⃣ pass 문**

```python
# 아무것도 하지 않을 때
if condition:
    pass
else:
    print("조건이 거짓일 때 실행")

# 함수나 클래스 정의시 임시 코드
def my_function():
    pass

class MyClass:
    pass
```

✅ **pass 사용:**
- 임시 코드 작성시
- 조건문에서 실행할 코드가 없을 때
- 구문적으로 문장이 필요하지만 프로그램 실행에는 영향을 주지 않을 때
