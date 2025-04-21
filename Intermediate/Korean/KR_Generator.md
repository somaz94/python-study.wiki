# Python 제너레이터 개념 정리

## **1️⃣ 제너레이터 기초**

제너레이터는 이터레이터를 생성하는 함수입니다. yield 문을 사용하여 데이터를 하나씩 반환합니다.

```python
# 기본 제너레이터 함수
def number_generator():
    yield 1
    yield 2
    yield 3

# 사용
gen = number_generator()
print(next(gen))  # 1
print(next(gen))  # 2
print(next(gen))  # 3
```

✅ **특징:**
- 메모리 효율적
- 지연 평가
- 이터레이터 생성

<br/>

---

## **2️⃣ yield 문**

yield는 함수의 실행을 일시 중단하고 값을 반환합니다.

```python
def countdown(n):
    while n > 0:
        yield n
        n -= 1

# 사용
for i in countdown(5):
    print(i)  # 5,4,3,2,1
```

✅ **특징:**
- 상태 유지
- 실행 중단
- 값 반환

<br/>

---

## **3️⃣ 제너레이터 표현식**

리스트 컴프리헨션과 유사하지만 ()를 사용합니다.

```python
# 제너레이터 표현식
squares = (x**2 for x in range(10))

# 메모리 사용 비교
list_comp = [x**2 for x in range(1000000)]  # 메모리 많이 사용
gen_exp = (x**2 for x in range(1000000))    # 메모리 적게 사용
```

✅ **특징:**
- 간단한 문법
- 메모리 효율성
- 지연 계산

<br/>

---

## **4️⃣ send() 메서드**

제너레이터에 값을 전달할 수 있습니다.

```python
def counter():
    i = 0
    while True:
        val = (yield i)
        if val is not None:
            i = val
        else:
            i += 1

c = counter()
print(next(c))      # 0
print(c.send(10))   # 10
print(next(c))      # 11
```

✅ **특징:**
- 양방향 통신
- 상태 변경
- 제어 흐름

<br/>

---

## **5️⃣ 제너레이터 체이닝**

여러 제너레이터를 연결할 수 있습니다.

```python
def numbers():
    for i in range(1, 4):
        yield i

def squares(nums):
    for n in nums:
        yield n**2

# 체이닝
chain = squares(numbers())
print(list(chain))  # [1, 4, 9]
```

✅ **특징:**
- 파이프라인 구성
- 모듈화
- 코드 재사용

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 메모리 효율성이 필요할 때 사용
- 대용량 데이터 처리에 적합
- 무한 시퀀스 생성 가능
- 한 번만 순회 가능
- 제너레이터 체이닝 활용
- 상태 관리 주의
- 예외 처리 구현

<br/>

---