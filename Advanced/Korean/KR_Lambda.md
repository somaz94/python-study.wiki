### 📌 Python 람다 함수 개념 정리

---

## **1️⃣ 람다 함수 기초**

람다 함수는 이름 없는 익명 함수입니다.

```python
# 기본 문법
# lambda 인자: 표현식

# 일반 함수와 비교
def add(x, y):
    return x + y

# 같은 기능의 람다 함수
add_lambda = lambda x, y: x + y

print(add(3, 4))        # 7
print(add_lambda(3, 4)) # 7
```

✅ **특징:**
- 간단한 문법
- 익명 함수
- 단일 표현식

---

## **2️⃣ 람다 함수의 활용**

```python
# sorted()와 함께 사용
pairs = [(1, 'one'), (2, 'two'), (3, 'three')]
sorted(pairs, key=lambda pair: pair[1])
# [(1, 'one'), (3, 'three'), (2, 'two')]

# filter()와 함께 사용
numbers = [1, 2, 3, 4, 5, 6]
evens = list(filter(lambda x: x % 2 == 0, numbers))
# [2, 4, 6]

# map()과 함께 사용
numbers = [1, 2, 3, 4]
squares = list(map(lambda x: x**2, numbers))
# [1, 4, 9, 16]
```

✅ **특징:**
- 정렬 키 함수
- 필터링
- 데이터 변환

---

## **3️⃣ 함수형 프로그래밍**

```python
from functools import reduce

# reduce() 함수와 함께 사용
numbers = [1, 2, 3, 4]
product = reduce(lambda x, y: x * y, numbers)
# 24

# 여러 리스트 처리
list1 = [1, 2, 3]
list2 = [10, 20, 30]
sums = list(map(lambda x, y: x + y, list1, list2))
# [11, 22, 33]
```

✅ **특징:**
- 데이터 축소
- 리스트 조합
- 함수형 스타일

---

## **4️⃣ 조건부 표현식**

```python
# 조건부 람다
condition = lambda x: "짝수" if x % 2 == 0 else "홀수"
print(condition(4))  # "짝수"

# 여러 조건
grade = lambda score: "A" if score >= 90 else ("B" if score >= 80 else "C")
print(grade(85))  # "B"
```

✅ **특징:**
- 삼항 연산자
- 다중 조건
- 간단한 분기

---

## **5️⃣ 실용적인 예제**

```python
# 딕셔너리 정렬
students = [
    {'name': 'Alice', 'grade': 88},
    {'name': 'Bob', 'grade': 92}
]
sorted_students = sorted(students, key=lambda s: s['grade'])

# 데이터 필터링과 변환
data = [1, -2, 3, -4, 5]
processed = list(map(
    lambda x: x**2,
    filter(lambda x: x > 0, data)
))
# [1, 9, 25]
```

✅ **특징:**
- 데이터 처리
- 체이닝
- 코드 간소화

---

## **주요 팁**
✅ **모범 사례:**
- 간단한 연산에만 사용
- 복잡한 로직은 일반 함수 사용
- 가독성을 고려하여 적절히 사용
- 함수형 프로그래밍 스타일에 유용
- 과도한 중첩 피하기
- 디버깅 고려
- 문서화 필요성 검토
- 성능 영향 고려
