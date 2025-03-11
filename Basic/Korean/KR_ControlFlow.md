### 📌 Python 제어 흐름(Control Flow) 개념 정리

---

## **1️⃣ break 문**

반복문을 즉시 종료하는 제어문입니다.

```python
# 예제 1: 숫자 5를 만나면 반복 종료
for i in range(10):
    if i == 5:
        break
    print(i)  # 0,1,2,3,4 출력

# 예제 2: while문에서의 break
while True:
    response = input("계속하시겠습니까? (y/n): ")
    if response == 'n':
        break
```

✅ **특징:**
- 반복문을 즉시 종료
- 중첩 반복문에서는 가장 안쪽의 반복문만 종료
- while True와 자주 함께 사용

---

## **2️⃣ continue 문**

현재 반복을 건너뛰고 다음 반복으로 진행합니다.

```python
# 예제 1: 짝수만 출력
for i in range(5):
    if i % 2 != 0:
        continue
    print(i)  # 0,2,4 출력

# 예제 2: 특정 조건 건너뛰기
for name in ['John', '', 'Jane', '', 'Mike']:
    if name == '':
        continue
    print(name)  # 빈 문자열 제외하고 출력
```

✅ **특징:**
- 현재 반복만 건너뜀
- 반복문의 시작으로 즉시 이동
- 조건에 맞지 않는 경우를 처리할 때 유용

---

## **3️⃣ pass 문**

아무것도 하지 않고 넘어갑니다.

```python
# 예제 1: 클래스 뼈대 만들기
class MyEmptyClass:
    pass

# 예제 2: 조건문에서 사용
if True:
    pass  # 나중에 구현할 예정
else:
    print("else")
```

✅ **특징:**
- 문법적으로 문장이 필요할 때 사용
- 임시 코드 작성 시 유용
- 아무 동작도 하지 않음

---

## **4️⃣ else 절과 함께 사용**

반복문이 정상적으로 완료될 때 실행됩니다.

```python
# for-else 예제
for i in range(5):
    if i == 10:
        break
else:
    print("반복문이 정상적으로 완료됨")

# while-else 예제
count = 0
while count < 3:
    print(count)
    count += 1
else:
    print("while문이 정상적으로 완료됨")
```

✅ **특징:**
- break 없이 반복문이 완료될 때 실행
- 반복문의 정상 종료 여부 확인 가능
- for문과 while문 모두 사용 가능

---

## **5️⃣ 중첩된 제어문**

제어문 안에 다른 제어문을 포함할 수 있습니다.

```python
# 중첩 반복문에서 break 사용
for i in range(3):
    for j in range(3):
        if i == j:
            break
        print(i, j)

# 중첩 조건문에서 continue 사용
for i in range(5):
    if i < 2:
        continue
    if i > 3:
        break
    print(i)  # 2,3 출력
```

✅ **특징:**
- 여러 제어문을 중첩해서 사용 가능
- 복잡한 로직 구현에 활용
- 가독성을 위해 적절한 들여쓰기 필요
