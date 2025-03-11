### 📌 Python 변수(Variable) 개념 정리

---

## **1️⃣ 변수(Variable)란?**

변수는 데이터(값)를 저장하기 위한 메모리 공간의 이름이다. 파이썬에서는 변수를 선언할 때 자료형을 명시하지 않아도 된다.

```python
# 변수 생성과 할당
name = "John"           # 문자열
age = 25               # 정수
height = 175.5         # 실수
numbers = [1, 2, 3]    # 리스트

# 변수의 메모리 주소 확인
print(id(name))        # 변수가 가리키는 메모리 주소 출력
print(type(name))      # 변수의 자료형 확인
```

✅ **특징:** 
- 자료형을 명시적으로 선언하지 않음
- 값이 저장된 메모리 주소를 가리킴
- 동적 타이핑 지원 (타입이 자동으로 결정)

---

## **2️⃣ 변수 할당 방법**

```python
# 기본 할당
x = 10

# 다중 할당
a, b = 1, 2
x = y = z = 0

# 튜플 할당
coord = (3, 4)
x, y = coord

# 리스트 할당
[a, b] = [1, 2]

# 값 교환
a, b = b, a           # 두 변수의 값을 교환
```

✅ **할당 방법:**
- 단일 값 할당
- 다중 값 동시 할당
- 튜플/리스트 언패킹
- 같은 값 동시 할당

---

## **3️⃣ 객체 참조와 복사**

```python
# 참조
list1 = [1, 2, 3]
list2 = list1         # list2는 list1과 같은 객체를 참조

# 얕은 복사 (Shallow Copy)
list2 = list1[:]      # 슬라이싱을 통한 복사
list2 = list1.copy()  # copy() 메서드 사용
list2 = list(list1)   # list() 함수 사용

# 깊은 복사 (Deep Copy)
import copy
list2 = copy.deepcopy(list1)
```

✅ **복사 방법:**
- 참조: 같은 객체를 가리킴
- 얕은 복사: 새로운 객체 생성 (중첩 객체는 참조)
- 깊은 복사: 모든 객체를 새로 생성

---

## **4️⃣ 변수의 범위(Scope)**

```python
# 전역 변수
global_var = 100

def my_function():
    # 지역 변수
    local_var = 200
    print(local_var)
    
    # 전역 변수 사용
    global global_var
    global_var = 300

# 함수 내에서 전역 변수 수정
x = 1
def change_global():
    global x
    x = 2
```

✅ **변수 범위:**
- 전역 변수: 프로그램 전체에서 접근 가능
- 지역 변수: 함수 내에서만 접근 가능
- global 키워드: 함수 내에서 전역 변수 사용

---

## **5️⃣ 변수 이름 규칙**

```python
# 올바른 변수명
name = "John"
user_age = 25
_private = "hidden"
camelCase = "style"
snake_case = "style"

# 잘못된 변수명
# 2name = "John"     # 숫자로 시작 불가
# my-name = "John"   # 하이픈 사용 불가
# class = "Python"   # 예약어 사용 불가
```

✅ **작명 규칙:**
- 문자, 숫자, 언더스코어(_) 사용 가능
- 숫자로 시작할 수 없음
- 대소문자 구분
- 예약어 사용 불가
- 스네이크 케이스 권장 (PEP 8)
