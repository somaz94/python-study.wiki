### 📌 Python 집합(Set) 개념 정리

---

## **1️⃣ 집합(Set)이란?**

집합은 중복을 허용하지 않고 순서가 없는 자료형이다. 수학의 집합과 동일한 개념으로, 교집합, 합집합, 차집합 등의 집합 연산이 가능하다.

```python
# 집합 생성 방법
empty = set()                         # 빈 집합
numbers = {1, 2, 3}                   # 중괄호로 생성
string_set = set("Hello")             # 문자열로 생성 -> {'H', 'e', 'l', 'o'}
list_set = set([1, 2, 2, 3, 3])      # 리스트로 생성 -> {1, 2, 3}
```

✅ **특징:** 
- 중복을 허용하지 않음
- 순서가 없음 (인덱싱 불가)
- 변경 가능(mutable)한 자료형

---

## **2️⃣ 집합 연산**

```python
s1 = {1, 2, 3, 4, 5}
s2 = {4, 5, 6, 7, 8}

# 교집합
print(s1 & s2)                        # {4, 5}
print(s1.intersection(s2))            # {4, 5}

# 합집합
print(s1 | s2)                        # {1, 2, 3, 4, 5, 6, 7, 8}
print(s1.union(s2))                   # {1, 2, 3, 4, 5, 6, 7, 8}

# 차집합
print(s1 - s2)                        # {1, 2, 3}
print(s1.difference(s2))              # {1, 2, 3}

# 대칭차집합 (합집합 - 교집합)
print(s1 ^ s2)                        # {1, 2, 3, 6, 7, 8}
print(s1.symmetric_difference(s2))     # {1, 2, 3, 6, 7, 8}
```

✅ **연산자와 메서드:**
- `&`, `intersection()`: 교집합
- `|`, `union()`: 합집합
- `-`, `difference()`: 차집합
- `^`, `symmetric_difference()`: 대칭차집합

---

## **3️⃣ 집합 메서드**

```python
# 요소 추가
s = {1, 2, 3}
s.add(4)                              # 단일 요소 추가
s.update([5, 6, 7])                   # 여러 요소 추가

# 요소 제거
s.remove(4)                           # 요소 제거 (없으면 KeyError)
s.discard(4)                          # 요소 제거 (없어도 에러 없음)
s.pop()                               # 임의의 요소 제거 후 반환
s.clear()                             # 모든 요소 제거
```

✅ **주요 메서드:**
- `add()`: 요소 1개 추가
- `update()`: 여러 요소 추가
- `remove()`: 요소 제거 (없으면 에러)
- `discard()`: 요소 제거 (없어도 에러 없음)
- `pop()`: 임의의 요소 제거 후 반환
- `clear()`: 모든 요소 제거

---

## **4️⃣ 집합의 활용**

```python
# 리스트의 중복 제거
numbers = [1, 2, 2, 3, 3, 3]
unique_numbers = list(set(numbers))    # [1, 2, 3]

# 포함 관계 확인
s1 = {1, 2, 3}
s2 = {1, 2}
print(s2.issubset(s1))                # True (부분집합)
print(s1.issuperset(s2))              # True (상위집합)

# 교집합 여부 확인
s3 = {4, 5}
print(s1.isdisjoint(s3))              # True (교집합 없음)
```

✅ **활용 Tip:** 
- 중복 제거가 필요할 때
- 집합 연산이 필요할 때
- 멤버십 테스트가 빈번할 때
- 데이터의 유일성이 중요할 때
