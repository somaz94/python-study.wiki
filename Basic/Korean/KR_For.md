# Python 반복문(For) 개념 정리

---

## **1️⃣ for문이란?**

for문은 시퀀스(리스트, 튜플, 문자열 등)의 요소들을 순차적으로 반복하는 반복문이다. while문과 달리 정해진 횟수만큼 반복하는 데 주로 사용된다.

```python
# 기본 for문 구조
for 변수 in 시퀀스:
    수행할_문장1
    수행할_문장2
    ...

# 예제
fruits = ['apple', 'banana', 'orange']
for fruit in fruits:
    print(fruit)
```

✅ **특징:** 
- 시퀀스의 모든 요소를 순회
- 자동으로 다음 요소로 이동
- 들여쓰기로 코드 블록 구분

<br/>

---

## **2️⃣ range() 함수**

```python
# range() 기본 사용법
for i in range(5):          # 0부터 4까지
    print(i)

# 시작과 끝 지정
for i in range(1, 6):      # 1부터 5까지
    print(i)

# 스텝 지정
for i in range(0, 10, 2):  # 0부터 9까지 2씩 증가
    print(i)               # 0, 2, 4, 6, 8 출력
```

✅ **range() 특징:**
- `range(끝)`: 0부터 끝-1까지
- `range(시작, 끝)`: 시작부터 끝-1까지
- `range(시작, 끝, 스텝)`: 시작부터 끝-1까지 스텝만큼 증가

<br/>

---

## **3️⃣ 반복문 제어**

```python
# break 사용
for i in range(10):
    if i == 5:
        break
    print(i)

# continue 사용
for i in range(10):
    if i % 2 == 0:
        continue    # 짝수면 건너뛰기
    print(i)       # 홀수만 출력
```

✅ **제어문:**
- `break`: 반복문 완전히 종료
- `continue`: 현재 반복 건너뛰기

<br/>

---

## **4️⃣ 리스트 컴프리헨션**

```python
# 기본 형태
squares = [x**2 for x in range(10)]

# 조건문 포함
even_squares = [x**2 for x in range(10) if x % 2 == 0]

# 중첩 반복문
matrix = [[i*j for j in range(3)] for i in range(3)]

# 기존 방식과 비교
# 기존 방식
squares = []
for x in range(10):
    squares.append(x**2)

# 컴프리헨션
squares = [x**2 for x in range(10)]
```

✅ **컴프리헨션 장점:**
- 코드 간결성
- 가독성 향상
- 성능 최적화
- 직관적인 표현

<br/>

---

## **5️⃣ 활용 예제**

```python
# 구구단 출력
for i in range(2, 10):
    for j in range(1, 10):
        print(f"{i} x {j} = {i*j}")
    print()

# 리스트 순회하며 처리
scores = [90, 85, 77, 65, 97]
for i, score in enumerate(scores):
    print(f"학생{i+1}: {score}점")

# 딕셔너리 순회
person = {'name': 'John', 'age': 30, 'city': 'Seoul'}
for key, value in person.items():
    print(f"{key}: {value}")
```

✅ **활용 Tip:**
- `enumerate()`: 인덱스와 값을 함께 순회
- `zip()`: 여러 시퀀스 동시 순회
- `items()`: 딕셔너리의 키-값 쌍 순회

<br/>

---

## **6️⃣ 고급 컴프리헨션 기술**

리스트, 딕셔너리, 세트 컴프리헨션을 활용한 다양한 데이터 처리 기법이다.

```python
# 딕셔너리 컴프리헨션
word_lengths = {word: len(word) for word in ['apple', 'banana', 'orange']}
# 결과: {'apple': 5, 'banana': 6, 'orange': 6}

# 세트 컴프리헨션
unique_lengths = {len(word) for word in ['apple', 'banana', 'orange', 'pear']}
# 결과: {4, 5, 6}

# 중첩 컴프리헨션과 조건
flattened = [num for row in [[1, 2], [3, 4], [5, 6]] for num in row if num % 2 == 0]
# 결과: [2, 4, 6]

# 조건부 값 할당
scores = [85, 92, 78, 90, 55]
grades = ['A' if score >= 90 else 'B' if score >= 80 else 'C' if score >= 70 else 'F' for score in scores]
# 결과: ['B', 'A', 'C', 'A', 'F']

# 조건부 표현식을 사용한 필터링과 변환
data = [{'name': 'Alice', 'age': 25}, {'name': 'Bob', 'age': 17}, {'name': 'Charlie', 'age': 30}]
adult_names = [person['name'] for person in data if person['age'] >= 18]
# 결과: ['Alice', 'Charlie']
```

✅ **고급 컴프리헨션 특징:**
- 다중 반복문 지원
- 필터링과 변환 동시 수행
- 중첩 자료구조 처리 가능
- 직관적인 데이터 변환
- 함수형 프로그래밍 스타일

<br/>

---

## **7️⃣ for 반복문과, 이터레이터, 제너레이터**

파이썬의 반복 관련 고급 개념들을 살펴본다.

```python
# 이터러블과 이터레이터
iterable = [1, 2, 3]
iterator = iter(iterable)

print(next(iterator))  # 1
print(next(iterator))  # 2
print(next(iterator))  # 3
# print(next(iterator))  # StopIteration 예외 발생

# 간단한 제너레이터 함수
def count_up_to(max):
    count = 1
    while count <= max:
        yield count
        count += 1

# 제너레이터 사용
counter = count_up_to(5)
for num in counter:
    print(num)  # 1, 2, 3, 4, 5 출력

# 제너레이터 컴프리헨션 (제너레이터 표현식)
gen = (x**2 for x in range(5))
for value in gen:
    print(value)  # 0, 1, 4, 9, 16 출력

# 무한 시퀀스 생성
def infinite_sequence():
    num = 0
    while True:
        yield num
        num += 1

# 무한 시퀀스에서 일부만 사용
sequence = infinite_sequence()
for i, num in enumerate(sequence):
    print(num)
    if i >= 9:  # 10개만 출력
        break
```

✅ **이터레이터와 제너레이터 장점:**
- 메모리 효율성 (필요할 때만 값 생성)
- 대용량 데이터 처리에 적합
- 지연 평가(Lazy Evaluation)
- 무한 시퀀스 생성 가능
- 메모리 사용량 예측 가능

<br/>

---

## **8️⃣ for문 최적화 기법**

성능 향상을 위한 다양한 최적화 기법이다.

```python
import time

# 1. 루프 내부 최소화
# 비효율적 방법
start = time.time()
result = []
for i in range(1000000):
    # 루프 내부에서 계산이 반복됨
    result.append(i ** 2 + 2 * i + 1)
print(f"시간: {time.time() - start:.4f}초")

# 최적화 방법
start = time.time()
result = [(i ** 2 + 2 * i + 1) for i in range(1000000)]
print(f"시간: {time.time() - start:.4f}초")

# 2. 불필요한 함수 호출 줄이기
# 비효율적 방법
start = time.time()
data = [1, 2, 3, 4, 5] * 1000000
length = 0
for item in data:
    length += len(str(item))  # 매번 str() 함수 호출
print(f"시간: {time.time() - start:.4f}초")

# 최적화 방법
start = time.time()
data = [1, 2, 3, 4, 5] * 1000000
str_data = [str(item) for item in data]  # 먼저 변환
length = 0
for s in str_data:
    length += len(s)
print(f"시간: {time.time() - start:.4f}초")
```

<br/>

### 추가 최적화 팁:

#### 1. **지역 변수 활용**

```python
# 비효율적 방법 (전역 함수를 반복 참조)
def process_data(items):
    result = []
    for item in items:
        result.append(len(item))
    return result

# 최적화 방법 (지역 변수에 함수 바인딩)
def process_data_optimized(items):
    result = []
    _len = len  # 지역 변수에 함수 바인딩
    _append = result.append
    for item in items:
        _append(_len(item))
    return result
```

#### 2. **적절한 자료구조 선택**

```python
# 비효율적 방법 (리스트에서 검색)
data = list(range(10000))
count = 0
for i in range(1000):
    if i in data:  # O(n) 검색
        count += 1

# 최적화 방법 (세트에서 검색)
data_set = set(range(10000))  # O(1) 검색
count = 0
for i in range(1000):
    if i in data_set:
        count += 1
```

✅ **최적화 핵심 원칙:**
- 루프 내부 연산 최소화
- 불변 데이터 미리 계산
- 적절한 자료구조 선택
- 함수 호출 최소화
- 내장 함수와 라이브러리 활용

<br/>

---

## **9️⃣ 병렬 처리와 반복문**

멀티 프로세싱/스레딩을 이용한 병렬 처리 기법이다.

```python
import concurrent.futures
import time

# 처리할 작업
def process_item(item):
    time.sleep(0.1)  # 시간이 걸리는 작업 시뮬레이션
    return item * item

# 기본적인 for 반복문
def sequential_process():
    start = time.time()
    items = list(range(100))
    results = []
    for item in items:
        results.append(process_item(item))
    print(f"순차 처리 시간: {time.time() - start:.2f}초")
    return results

# ThreadPoolExecutor를 사용한 병렬 처리
def parallel_process_threads():
    start = time.time()
    items = list(range(100))
    with concurrent.futures.ThreadPoolExecutor(max_workers=10) as executor:
        results = list(executor.map(process_item, items))
    print(f"스레드 병렬 처리 시간: {time.time() - start:.2f}초")
    return results

# ProcessPoolExecutor를 사용한 병렬 처리
def parallel_process_processes():
    start = time.time()
    items = list(range(100))
    with concurrent.futures.ProcessPoolExecutor(max_workers=4) as executor:
        results = list(executor.map(process_item, items))
    print(f"프로세스 병렬 처리 시간: {time.time() - start:.2f}초")
    return results

# 비교 실행
sequential_results = sequential_process()  # 약 10초
thread_results = parallel_process_threads()  # CPU 바운드가 아니면 더 빠름
process_results = parallel_process_processes()  # CPU 바운드 작업에 적합
```

✅ **병렬 처리 특징:**
- CPU 바운드 작업: ProcessPoolExecutor 사용
- I/O 바운드 작업: ThreadPoolExecutor 사용
- GIL(Global Interpreter Lock)로 인한 제약 고려
- 작업량에 따른 적절한 워커 수 설정
- 오버헤드와 성능 이점 균형 고려

<br/>

---

## **🔟 실용적인 for 루프 패턴**

실전에서 유용한 다양한 for 루프 패턴과 기법이다.

### 1. 청크 단위 처리

```python
def process_in_chunks(items, chunk_size=100):
    """대용량 데이터를 청크 단위로 처리"""
    for i in range(0, len(items), chunk_size):
        chunk = items[i:i + chunk_size]
        # 청크 단위 처리
        process_chunk(chunk)
        print(f"청크 {i//chunk_size + 1} 처리 완료 ({len(chunk)} 항목)")
```

<br/>

### 2. 조기 종료 패턴

```python
def find_first_match(items, condition):
    """조건에 맞는 첫 번째 항목 찾기"""
    for item in items:
        if condition(item):
            return item
    return None

# 사용 예시
first_even = find_first_match(range(1, 100), lambda x: x % 2 == 0 and x > 10)
```

<br/>

### 3. 윈도우 슬라이딩

```python
def sliding_window(items, window_size):
    """슬라이딩 윈도우 패턴으로 항목 처리"""
    for i in range(len(items) - window_size + 1):
        yield items[i:i + window_size]

# 사용 예시
text = "ABCDEFGHIJ"
for window in sliding_window(text, 3):
    print(window)  # "ABC", "BCD", "CDE", ...
```

<br/>

### 4. 상태 추적 반복

```python
def track_state_changes(items):
    """항목 상태 변화 추적"""
    if not items:
        return []
    
    changes = []
    previous = items[0]
    
    for current in items[1:]:
        if current != previous:
            changes.append((previous, current))
            previous = current
    
    return changes

# 사용 예시
temps = [22, 22, 23, 23, 23, 24, 25, 25, 24, 24]
print(track_state_changes(temps))  # [(22, 23), (23, 24), (24, 25), (25, 24)]
```

<br/>

### 5. 중첩 루프 최적화

```python
# 비효율적인 중첩 루프
def find_pairs_naive(items1, items2, target_sum):
    """합이 target_sum인 두 리스트의 항목 쌍 찾기 (O(n²))"""
    pairs = []
    for x in items1:
        for y in items2:
            if x + y == target_sum:
                pairs.append((x, y))
    return pairs

# 최적화된 방법
def find_pairs_optimized(items1, items2, target_sum):
    """합이 target_sum인 두 리스트의 항목 쌍 찾기 (O(n))"""
    complements = set(target_sum - x for x in items1)
    return [(target_sum - y, y) for y in items2 if y in complements]
```

✅ **실용 패턴 장점:**
- 대용량 데이터 효율적 처리
- 메모리 사용량 최적화
- 가독성과 유지보수성 향상
- 반복적으로 사용되는 패턴 표준화
- 알고리즘 복잡도 개선

<br/>

---
