### 📌 Python 튜플(Tuple) 개념 정리

---

## **1️⃣ 튜플(Tuple)이란?**

튜플은 리스트와 비슷한 자료형이지만, 한 번 생성하면 값을 변경할 수 없는(immutable) 특징을 가진다.

```python
# 튜플 생성 방법
empty = ()                           # 빈 튜플
single = (1,)                        # 요소가 하나인 튜플 (콤마 필수!)
numbers = (1, 2, 3)                  # 일반적인 튜플
mixed = (1, "hello", 3.14, True)     # 다양한 자료형
nested = (1, (2, 3), ('a', 'b'))    # 중첩 튜플
no_parentheses = 1, 2, 3            # 괄호 생략 가능
```

✅ **Tip:** 
- 튜플은 `()` 또는 괄호 없이 콤마로 생성
- 요소가 하나일 때는 반드시 콤마(,) 필요
- 한번 생성된 후에는 수정 불가능

---

## **2️⃣ 튜플의 특징**

### 1. 변경 불가능(Immutable)
```python
coordinates = (1, 2, 3)
# coordinates[0] = 5    # TypeError 발생
# del coordinates[0]    # TypeError 발생
```

### 2. 리스트와의 차이점
```python
# 튜플
point = (1, 2)         # 소괄호 사용
point = 1, 2          # 괄호 생략 가능

# 리스트
point = [1, 2]         # 대괄호 사용
point[0] = 3          # 수정 가능
```

✅ **Tip:** 
- 튜플은 수정이 불가능하여 안전성 보장
- 리스트보다 메모리 효율적
- 딕셔너리의 키로 사용 가능

---

## **3️⃣ 튜플 연산**

```python
# 인덱싱
t = (1, 2, 'a', 'b')
print(t[0])           # 1
print(t[-1])          # 'b'

# 슬라이싱
print(t[1:3])         # (2, 'a')
print(t[:2])          # (1, 2)
print(t[2:])          # ('a', 'b')

# 튜플 연결
t1 = (1, 2)
t2 = (3, 4)
print(t1 + t2)        # (1, 2, 3, 4)

# 튜플 반복
print(t1 * 3)         # (1, 2, 1, 2, 1, 2)

# 길이 구하기
print(len(t1))        # 2
```

---

## **4️⃣ 튜플 메서드**

```python
numbers = (1, 2, 2, 3, 4, 2)

# count: 특정 값의 개수 세기
print(numbers.count(2))    # 3

# index: 특정 값의 인덱스 찾기
print(numbers.index(3))    # 3
```

✅ **Tip:** 
- 튜플은 변경이 불가능하므로 메서드가 2개뿐
- `count()`: 특정 값의 개수 반환
- `index()`: 특정 값의 첫 번째 위치 반환

---

## **5️⃣ 튜플의 활용**

```python
# 패킹과 언패킹
# 패킹
coordinates = 1, 2, 3      # (1, 2, 3) 튜플로 패킹

# 언패킹
x, y, z = coordinates      # 각 변수에 언패킹

# 값 교환하기
a, b = 1, 2
a, b = b, a               # 간단한 값 교환

# 함수에서 여러 값 반환
def get_coordinates():
    return (1, 2, 3)      # 튜플 반환

x, y, z = get_coordinates()
```

✅ **활용 Tip:** 
- 변경되지 않아야 하는 데이터 저장
- 함수에서 여러 값 반환할 때
- 딕셔너리 키로 사용
- 패킹/언패킹 연산에 활용

**참고**

언어 | 고정된 크기 (변경 불가능) | 크기 가변 (변경 가능)
--- | --- | ---
Go | Array `[3]int` (고정 크기) | Slice `[]int` (가변 크기)
Python | Tuple `(1,2,3)` (변경 불가능) | List `[1,2,3]` (변경 가능)

---