### 📌 Python 불(Bool) 자료형 개념 정리

---

## **1️⃣ 불(Bool) 자료형이란?**

불 자료형은 참(True)과 거짓(False) 두 가지 값만 가질 수 있는 자료형이다. 조건문이나 논리 연산에서 주로 사용된다.

```python
# 불 자료형 생성
is_true = True
is_false = False

# type 확인
print(type(is_true))    # <class 'bool'>
print(type(is_false))   # <class 'bool'>

# 비교 연산의 결과
print(1 == 1)          # True
print(2 < 1)           # False
print(1 != 2)          # True
```

✅ **주의사항:** 
- True, False는 첫 글자를 반드시 대문자로 작성
- true, false (소문자)는 사용할 수 없음
- 예약어이므로 변수명으로 사용 불가

---

## **2️⃣ 자료형의 참/거짓**

파이썬의 모든 객체는 참 또는 거짓의 불린 값을 가진다.

```python
# 참으로 평가되는 값들
print(bool("python"))     # True (비어있지 않은 문자열)
print(bool([1, 2, 3]))    # True (비어있지 않은 리스트)
print(bool({'a': 1}))     # True (비어있지 않은 딕셔너리)
print(bool(1))            # True (0이 아닌 숫자)

# 거짓으로 평가되는 값들
print(bool(""))           # False (빈 문자열)
print(bool([]))           # False (빈 리스트)
print(bool({}))           # False (빈 딕셔너리)
print(bool(0))            # False (0)
print(bool(None))         # False (None)
```

✅ **거짓으로 취급되는 것들:**
- 빈 문자열: `""`
- 빈 리스트: `[]`
- 빈 튜플: `()`
- 빈 딕셔너리: `{}`
- 숫자 0
- None

---

## **3️⃣ 불 연산**

```python
# 논리 연산자
x = True
y = False

print(x and y)          # False
print(x or y)           # True
print(not x)            # False

# bool() 함수 사용
print(bool(1))          # True
print(bool(""))         # False
print(bool([1, 2]))     # True
```

✅ **논리 연산자:**
- `and`: 두 조건이 모두 참일 때만 참
- `or`: 두 조건 중 하나라도 참이면 참
- `not`: 조건의 반대

---

## **4️⃣ 활용 예제**

```python
# 조건문에서의 활용
numbers = [1, 2, 3]
if numbers:    # 리스트가 비어있지 않으면 True
    print("리스트에 요소가 있습니다")

# while 루프에서의 활용
while numbers:    # 리스트가 비어있지 않은 동안 반복
    print(numbers.pop())

# 함수에서의 활용
def is_adult(age):
    return age >= 18    # 비교 연산의 결과를 직접 반환

# 삼항 연산자
age = 20
status = "성인" if age >= 18 else "미성년자"
```

✅ **활용 Tip:** 
- 조건문의 조건식으로 사용
- 반복문의 조건식으로 사용
- 함수의 반환값으로 사용
- 객체의 상태 확인에 사용
- 논리적 흐름 제어에 사용
