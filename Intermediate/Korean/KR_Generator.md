# Python 제너레이터 개념 정리

---

## **1️⃣ 제너레이터 기초**

제너레이터는 이터레이터를 생성하는 함수이다. yield 문을 사용하여 데이터를 하나씩 반환한다.<br/>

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
# print(next(gen))  # StopIteration 예외 발생

# for 루프로 사용
for num in number_generator():
    print(num)  # 1, 2, 3 순서대로 출력

# 일반 함수와 비교
def get_numbers_list():
    return [1, 2, 3]  # 모든 값을 한꺼번에 메모리에 생성

def get_numbers_generator():
    yield 1
    yield 2
    yield 3  # 값을 필요할 때 하나씩 생성
```

✅ **특징:**<br/>
- 메모리 효율적
- 지연 평가 (값이 필요할 때만 계산)
- 이터레이터 생성
- 한 번만 순회 가능
- 함수의 상태 보존

<br/>

---

## **2️⃣ yield 문**

yield는 함수의 실행을 일시 중단하고 값을 반환하며, 다음 호출 시 중단된 지점부터 실행을 재개한다.<br/>

```python
def countdown(n):
    print("카운트다운 시작!")
    while n > 0:
        print(f"{n} 반환 준비 중...")
        yield n
        print(f"{n} 반환 완료, 계속 실행")
        n -= 1
    print("카운트다운 종료!")

# 사용
counter = countdown(3)
print(next(counter))  # 카운트다운 시작! / 3 반환 준비 중... / 3
print(next(counter))  # 3 반환 완료, 계속 실행 / 2 반환 준비 중... / 2
print(next(counter))  # 2 반환 완료, 계속 실행 / 1 반환 준비 중... / 1
# next(counter)       # 1 반환 완료, 계속 실행 / 카운트다운 종료! / StopIteration

# 피보나치 수열 생성
def fibonacci(limit):
    a, b = 0, 1
    count = 0
    while count < limit:
        yield a
        a, b = b, a + b
        count += 1

for fib in fibonacci(10):
    print(fib, end=' ')  # 0 1 1 2 3 5 8 13 21 34
```

✅ **특징:**<br/>
- 상태 유지 (함수의 로컬 변수가 보존됨)
- 실행 중단 및 재개
- 값 반환
- 컨텍스트 보존
- 메모리 효율적인 시퀀스 생성

<br/>

---

## **3️⃣ 제너레이터 표현식**

리스트 컴프리헨션과 유사하지만 소괄호 ()를 사용하여 더 메모리 효율적인 제너레이터를 생성한다.<br/>

```python
# 제너레이터 표현식
squares = (x**2 for x in range(10))
print(next(squares))  # 0
print(next(squares))  # 1

# 메모리 사용 비교
import sys
list_comp = [x**2 for x in range(1000000)]  # 메모리 많이 사용
gen_exp = (x**2 for x in range(1000000))    # 메모리 적게 사용

print(f"리스트 크기: {sys.getsizeof(list_comp)} 바이트")
print(f"제너레이터 크기: {sys.getsizeof(gen_exp)} 바이트")

# 필터링과 함께 사용
even_squares = (x**2 for x in range(10) if x % 2 == 0)
print(list(even_squares))  # [0, 4, 16, 36, 64]

# 중첩 제너레이터 표현식
matrix = ((i*j for j in range(3)) for i in range(3))
for row in matrix:
    print(list(row))  # [0, 0, 0], [0, 1, 2], [0, 2, 4]
```

✅ **특징:**<br/>
- 간단한 문법
- 메모리 효율성
- 지연 계산
- 필터링 지원
- 중첩 가능
- 일회성 이터레이션

<br/>

---

## **4️⃣ send(), throw(), close() 메서드**

제너레이터는 next() 외에도 다양한 메서드를 통해 양방향 통신과 제어가 가능하다.<br/>

```python
def counter():
    i = 0
    while True:
        val = (yield i)  # yield 표현식
        if val is not None:
            i = val
        else:
            i += 1

c = counter()
print(next(c))      # 0 (첫 번째 yield까지 실행)
print(c.send(10))   # 10 (값을 보내고 다음 yield까지 실행)
print(next(c))      # 11
print(next(c))      # 12

# throw() 메서드로 예외 전달
def exception_handler():
    try:
        while True:
            try:
                x = yield
            except ValueError:
                print("ValueError 처리됨")
            else:
                print(f"값 받음: {x}")
    finally:
        print("제너레이터 종료")

g = exception_handler()
next(g)  # 첫 번째 yield까지 진행
g.send(1)  # "값 받음: 1"
g.throw(ValueError)  # "ValueError 처리됨"
g.close()  # "제너레이터 종료"

# 코루틴으로 사용
def grep(pattern):
    print(f"패턴 '{pattern}' 검색 중...")
    while True:
        line = (yield)
        if pattern in line:
            print(line)

search = grep("python")
next(search)  # 첫 번째 yield까지 실행
search.send("hello world")  # 아무것도 출력 안 함
search.send("python is awesome")  # "python is awesome" 출력
search.close()  # 제너레이터 종료
```

✅ **특징:**<br/>
- 양방향 통신 (send)
- 상태 변경
- 예외 주입 (throw)
- 종료 처리 (close)
- 코루틴 구현
- 복잡한 제어 흐름 처리

<br/>

---

## **5️⃣ 제너레이터 체이닝과 파이프라인**

여러 제너레이터를 연결하여 데이터 처리 파이프라인을 구성할 수 있다.<br/>

```python
def numbers():
    for i in range(1, 4):
        yield i

def squares(nums):
    for n in nums:
        yield n**2

def add_one(nums):
    for n in nums:
        yield n + 1

# 체이닝
chain = add_one(squares(numbers()))
print(list(chain))  # [2, 5, 10]

# yield from을 사용한 체이닝
def numbers_gen():
    yield from range(1, 4)

def squares_gen(nums):
    for n in nums:
        yield n**2

# 제너레이터로 데이터 파이프라인 구성
def process_file(filename):
    with open(filename, 'r') as f:
        yield from f  # 파일의 각 라인을 생성

def grep_filter(lines, pattern):
    for line in lines:
        if pattern in line:
            yield line

def replace_text(lines, old, new):
    for line in lines:
        yield line.replace(old, new)

# 파이프라인 구성 예시
# pipeline = replace_text(grep_filter(process_file('log.txt'), 'ERROR'), 'ERROR', 'CRITICAL')
```

✅ **특징:**<br/>
- 파이프라인 구성
- 모듈화된 데이터 처리
- yield from 활용
- 코드 재사용
- 단일 책임 원칙 적용
- 복잡한 데이터 변환 단순화

<br/>

---

## **6️⃣ 무한 시퀀스와 고급 기법**

제너레이터는 무한 시퀀스 생성이나 고급 데이터 처리에 효과적으로 활용할 수 있다.<br/>

```python
# 무한 시퀀스 생성
def infinite_counter(start=0):
    while True:
        yield start
        start += 1

# 슬라이싱을 위한 itertools 사용
import itertools
counter = infinite_counter()
first_10 = list(itertools.islice(counter, 10))
print(first_10)  # [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]

# 여러 시퀀스 병합
def merge_sequences(*sequences):
    """여러 시퀀스를 번갈아가며 병합"""
    iterators = [iter(seq) for seq in sequences]
    active = len(iterators)
    
    while active:
        active = 0
        for it in iterators:
            try:
                yield next(it)
                active += 1
            except StopIteration:
                pass

# 효율적인 데이터 청킹
def chunk_data(iterable, size):
    """이터러블을 지정된 크기의 청크로 분할"""
    iterator = iter(iterable)
    while True:
        chunk = list(itertools.islice(iterator, size))
        if not chunk:
            break
        yield chunk

# 백트래킹 알고리즘 구현
def permutations(items):
    """재귀적 제너레이터를 사용한 순열 생성"""
    if len(items) <= 1:
        yield items
    else:
        for i in range(len(items)):
            for perm in permutations(items[:i] + items[i+1:]):
                yield [items[i]] + perm

for p in permutations([1, 2, 3]):
    print(p)  # [1, 2, 3], [1, 3, 2], [2, 1, 3], [2, 3, 1], [3, 1, 2], [3, 2, 1]
```

✅ **특징:**<br/>
- 무한 시퀀스 생성
- 지연 평가 활용
- itertools와 함께 사용
- 메모리 효율적 알고리즘
- 복잡한 시퀀스 처리
- 재귀적 제너레이터

<br/>

---

## **7️⃣ 제너레이터 성능과 최적화**

제너레이터를 사용하여 성능을 최적화하는 방법과 실제 응용 사례를 알아본다.<br/>

```python
import time
import sys

# 메모리 사용량 측정 예제
def memory_usage_comparison():
    # 큰 리스트 vs 제너레이터
    start = time.time()
    big_list = [i for i in range(10000000)]
    list_memory = sys.getsizeof(big_list)
    list_time = time.time() - start
    
    start = time.time()
    big_gen = (i for i in range(10000000))
    gen_memory = sys.getsizeof(big_gen)
    gen_time = time.time() - start
    
    print(f"리스트 메모리: {list_memory:,} 바이트, 생성 시간: {list_time:.4f}초")
    print(f"제너레이터 메모리: {gen_memory:,} 바이트, 생성 시간: {gen_time:.4f}초")
    print(f"메모리 절약: {list_memory/gen_memory:.0f}배")

# 대용량 파일 처리 최적화
def process_large_file(filename, process_line):
    """대용량 파일을 메모리 효율적으로 처리"""
    with open(filename, 'r') as file:
        for line in file:  # 파일 이터레이터 활용
            yield process_line(line.strip())

# 지연 계산으로 성능 향상
def lazy_evaluation_example(n):
    """필요한 경우에만 계산 수행"""
    print("제너레이터 생성 시작")
    
    def expensive_calculation(x):
        print(f"{x}에 대한 비용이 많이 드는 계산 수행 중...")
        time.sleep(0.1)  # 비용이 많이 드는 작업 시뮬레이션
        return x**2
    
    # 모든 계산을 즉시 수행하지 않음
    for i in range(n):
        yield expensive_calculation(i)

# 사용 예:
# for result in lazy_evaluation_example(100):
#     if result > 50:  # 조건에 맞는 첫 번째 결과만 필요
#         print(f"결과 찾음: {result}")
#         break
```

✅ **특징:**<br/>
- 메모리 사용량 최적화
- 대용량 데이터 처리
- 지연 계산으로 불필요한 연산 방지
- 필요한 만큼만 계산 (중간에 중단 가능)
- IO 바운드 작업 최적화
- 스트리밍 데이터 처리
- 실시간 데이터 처리

<br/>

---

## **주요 팁**

✅ **모범 사례:**<br/>
- 메모리 효율성이 필요할 때 사용
- 대용량 데이터 처리에 적합
- 무한 시퀀스 생성 가능
- 한 번만 순회 가능함을 주의
- 제너레이터 체이닝 활용
- 상태 관리 주의
- 예외 처리 구현
- 큰 파일이나 데이터 스트림 처리에 활용
- yield from으로 제너레이터 위임
- 순차적 처리 파이프라인 구성에 적합
- itertools 모듈과 함께 사용하면 강력한 기능
- 필요할 때만 계산하는 지연 평가 활용
- 모든 항목을 여러 번 접근해야 한다면 리스트로 변환 고려
- 디버깅이 어려울 수 있으므로 단계별 테스트 수행
- 복잡한 코루틴보다는 간단한 제너레이터부터 시작

<br/>

---