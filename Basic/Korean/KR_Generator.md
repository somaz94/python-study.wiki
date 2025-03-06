# 파이썬 제너레이터

## 1. 제너레이터 기초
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

## 2. yield 문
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

## 3. 제너레이터 표현식
리스트 컴프리헨션과 유사하지만 ()를 사용합니다.

```python
# 제너레이터 표현식
squares = (x**2 for x in range(10))

# 메모리 사용 비교
list_comp = [x**2 for x in range(1000000)]  # 메모리 많이 사용
gen_exp = (x**2 for x in range(1000000))    # 메모리 적게 사용
```

## 4. send() 메서드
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

## 5. 제너레이터 체이닝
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

## 6. 주요 활용 사례

### 대용량 데이터 처리
```python
def read_large_file(file_path):
    with open(file_path) as f:
        while True:
            line = f.readline()
            if not line:
                break
            yield line.strip()

# 사용
for line in read_large_file('large_file.txt'):
    process_line(line)
```

### 무한 시퀀스 생성
```python
def infinite_sequence():
    num = 0
    while True:
        yield num
        num += 1

# 사용
gen = infinite_sequence()
for _ in range(5):
    print(next(gen))  # 0,1,2,3,4
```

## 주요 팁
- 메모리 효율성이 필요할 때 사용
- 대용량 데이터 처리에 적합
- 무한 시퀀스 생성 가능
- 한 번만 순회 가능
