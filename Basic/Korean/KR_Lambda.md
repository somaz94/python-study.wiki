# 파이썬 람다 함수

## 1. 람다 함수 기초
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

## 2. 람다 함수의 활용

### sorted()와 함께 사용
```python
# 튜플 리스트 정렬
pairs = [(1, 'one'), (2, 'two'), (3, 'three')]
sorted(pairs, key=lambda pair: pair[1])
# [(1, 'one'), (3, 'three'), (2, 'two')]

# 딕셔너리 정렬
students = [
    {'name': 'Alice', 'grade': 88},
    {'name': 'Bob', 'grade': 92}
]
sorted(students, key=lambda s: s['grade'])
```

### filter()와 함께 사용
```python
# 짝수만 필터링
numbers = [1, 2, 3, 4, 5, 6]
evens = list(filter(lambda x: x % 2 == 0, numbers))
# [2, 4, 6]

# 빈 문자열 제거
words = ['', 'hello', '', 'world']
non_empty = list(filter(lambda x: x, words))
# ['hello', 'world']
```

### map()과 함께 사용
```python
# 모든 숫자 제곱
numbers = [1, 2, 3, 4]
squares = list(map(lambda x: x**2, numbers))
# [1, 4, 9, 16]

# 여러 리스트 처리
list1 = [1, 2, 3]
list2 = [10, 20, 30]
sums = list(map(lambda x, y: x + y, list1, list2))
# [11, 22, 33]
```

## 3. 함수형 프로그래밍

### reduce() 함수와 함께 사용
```python
from functools import reduce

# 리스트의 모든 요소 곱하기
numbers = [1, 2, 3, 4]
product = reduce(lambda x, y: x * y, numbers)
# 24

# 최대값 찾기
max_num = reduce(lambda x, y: x if x > y else y, numbers)
# 4
```

### 조건부 표현식
```python
# 조건부 람다
condition = lambda x: "짝수" if x % 2 == 0 else "홀수"
print(condition(4))  # "짝수"

# 여러 조건
grade = lambda score: "A" if score >= 90 else ("B" if score >= 80 else "C")
```

## 주요 팁
- 간단한 연산에만 사용
- 복잡한 로직은 일반 함수 사용
- 가독성을 고려하여 적절히 사용
- 함수형 프로그래밍 스타일에 유용
