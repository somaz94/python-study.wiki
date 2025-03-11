### 📌 Python 리스트(List) 개념 정리

---

## **1️⃣ 리스트(List)란?**

리스트는 여러 개의 값을 순서대로 저장하는 파이썬의 기본 자료형이다. 다른 프로그래밍 언어의 배열과 비슷하지만, 더 유연하게 사용할 수 있다.

```python
# 리스트 생성 방법
numbers = []                          # 빈 리스트
odds = [1, 3, 5, 7, 9]               # 홀수 리스트
evens = list(range(0, 10, 2))        # 짝수 리스트
mixed = [1, "hello", 3.14, True]     # 다양한 자료형
matrix = [[1, 2], [3, 4]]            # 중첩 리스트
```

✅ **Tip:** 
- `[]` 또는 `list()` 로 생성 가능
- 어떤 자료형이든 저장 가능
- 순서가 있고 변경 가능(mutable)

---

## **2️⃣ 리스트 인덱싱과 슬라이싱**

```python
numbers = [1, 2, 3, 4, 5]

# 인덱싱
print(numbers[0])       # 1 (첫 번째 요소)
print(numbers[-1])      # 5 (마지막 요소)

# 슬라이싱
print(numbers[1:3])     # [2, 3]
print(numbers[:3])      # [1, 2, 3]
print(numbers[3:])      # [4, 5]
print(numbers[:])       # [1, 2, 3, 4, 5]

# 중첩 리스트 인덱싱
nested = [1, [2, 3, ['hello']]]
print(nested[1][2][0])  # 'hello'
```

✅ **Tip:** 
- 인덱스는 0부터 시작
- 음수 인덱스는 뒤에서부터 접근
- 슬라이싱은 [시작:끝:간격] 형식

---

## **3️⃣ 리스트 연산**

```python
# 리스트 연결하기
a = [1, 2, 3]
b = [4, 5, 6]
print(a + b)           # [1, 2, 3, 4, 5, 6]

# 리스트 반복하기
print(a * 3)          # [1, 2, 3, 1, 2, 3, 1, 2, 3]

# 리스트 길이
print(len(a))         # 3
```

---

## **4️⃣ 리스트 수정과 삭제**

```python
numbers = [1, 2, 3, 4, 5]

# 값 수정
numbers[2] = 30
print(numbers)        # [1, 2, 30, 4, 5]

# 요소 삭제
del numbers[2]        # 인덱스로 삭제
print(numbers)        # [1, 2, 4, 5]

# 슬라이스로 삭제
del numbers[1:3]      # 1번부터 3번 전까지 삭제
print(numbers)        # [1, 5]
```

---

## **5️⃣ 리스트 메서드**

```python
numbers = [1, 2, 3]

# 요소 추가
numbers.append(4)                 # 끝에 추가
numbers.insert(1, 1.5)           # 지정 위치에 추가
numbers.extend([5, 6, 7])        # 리스트 확장

# 요소 제거
numbers.remove(1.5)              # 값으로 제거
popped = numbers.pop()           # 마지막 요소 제거 후 반환
popped = numbers.pop(1)          # 지정 위치 요소 제거 후 반환

# 정렬
numbers.sort()                    # 오름차순 정렬
numbers.sort(reverse=True)        # 내림차순 정렬
numbers.reverse()                # 리스트 뒤집기

# 기타 연산
index = numbers.index(3)         # 요소의 인덱스 찾기
count = numbers.count(2)         # 요소의 개수 세기
numbers.clear()                  # 모든 요소 제거
```

✅ **주요 메서드 정리:**
- `append()`: 끝에 요소 추가
- `insert()`: 지정 위치에 요소 추가
- `extend()`: 리스트 확장
- `remove()`: 값으로 요소 제거
- `pop()`: 요소 제거 후 반환
- `sort()`: 정렬
- `reverse()`: 순서 뒤집기
- `index()`: 위치 찾기
- `count()`: 개수 세기

✅ **Tip:** 
- 리스트 메서드는 대부분 원본을 직접 수정함
- `sort()`와 `sorted()`의 차이점 주의
- `remove()`는 첫 번째 일치하는 요소만 제거

**참고**

언어 | 고정된 크기 (변경 불가능) | 크기 가변 (변경 가능)
--- | --- | ---
Go | Array `[3]int` (고정 크기) | Slice `[]int` (가변 크기)
Python | Tuple `(1,2,3)` (변경 불가능) | List `[1,2,3]` (변경 가능)

---