### 📌 Python 반복문(While) 개념 정리

---

## **1️⃣ while문이란?**

while문은 조건이 참인 동안 코드 블록을 반복적으로 실행하는 반복문이다. 조건이 거짓이 될 때까지 계속해서 실행된다.

```python
# 기본 while문 구조
while 조건:
    수행할_문장1
    수행할_문장2
    ...

# 예제: 1부터 5까지 출력
number = 1
while number <= 5:
    print(number)
    number += 1
```

✅ **주의사항:** 
- 무한 루프 주의
- 조건문 필수
- 들여쓰기 필수

---

## **2️⃣ 반복문 제어**

```python
# break: 반복문 종료
coffee = 10
while True:
    if coffee == 0:
        print("커피가 모두 소진되었습니다.")
        break
    print(f"남은 커피: {coffee}잔")
    coffee -= 1

# continue: 현재 반복을 건너뛰고 다음 반복으로
number = 0
while number < 10:
    number += 1
    if number % 2 == 0:
        continue    # 짝수면 출력하지 않음
    print(number)  # 홀수만 출력
```

✅ **제어문:**
- `break`: 반복문을 완전히 종료
- `continue`: 현재 반복을 건너뛰고 다음 반복으로
- 조건문과 함께 자주 사용

---

## **3️⃣ 무한 루프**

```python
# 무한 루프 기본 구조
while True:
    user_input = input("종료하려면 'q'를 입력하세요: ")
    if user_input == 'q':
        break
    print("입력값:", user_input)

# 실제 응용 예제
def calculator():
    while True:
        command = input("계산할 식을 입력하세요 (종료: q): ")
        if command == 'q':
            break
        try:
            result = eval(command)
            print(f"결과: {result}")
        except:
            print("올바른 수식을 입력하세요")
```

✅ **무한 루프 특징:**
- `while True:` 형태로 작성
- 반드시 종료 조건 필요
- 실수로 만들면 프로그램 강제 종료 필요

---

## **4️⃣ while문 활용 예제**

```python
# 사용자 입력 처리
def menu_system():
    while True:
        print("\n1. 파일 열기")
        print("2. 파일 저장")
        print("3. 종료")
        choice = input("선택하세요: ")
        
        if choice == '1':
            print("파일을 엽니다.")
        elif choice == '2':
            print("파일을 저장합니다.")
        elif choice == '3':
            print("프로그램을 종료합니다.")
            break
        else:
            print("잘못된 선택입니다.")

# 조건부 반복
def countdown(n):
    while n > 0:
        print(n)
        n -= 1
    print("발사!")
```

✅ **활용 Tip:**
- 사용자 입력 처리
- 게임 루프 구현
- 데이터 처리
- 파일 처리
- 네트워크 통신
