# 파이썬 제어 흐름

## 1. break 문
반복문을 즉시 종료합니다.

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

## 2. continue 문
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

## 3. pass 문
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

## 4. else 절과 함께 사용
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

## 5. 중첩된 제어문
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

## 주요 팁
- break는 가장 안쪽의 반복문만 종료합니다
- continue는 현재 반복만 건너뜁니다
- pass는 문법적으로 문장이 필요하지만 실행할 내용이 없을 때 사용합니다
- else 절은 반복문이 break 없이 완료될 때 실행됩니다
