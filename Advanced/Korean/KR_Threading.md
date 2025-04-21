# Python 스레딩 개념 정리

---

## **1️⃣ 스레드 기초**

스레드는 프로그램 내에서 동시에 실행되는 작은 실행 단위입니다.

```python
import threading
import time

def worker():
    print(f"스레드 {threading.current_thread().name} 시작")
    time.sleep(2)
    print(f"스레드 {threading.current_thread().name} 종료")

# 스레드 생성 및 시작
thread = threading.Thread(target=worker)
thread.start()
thread.join()  # 스레드가 종료될 때까지 대기
```

✅ **특징:**
- 스레드 생성
- 스레드 실행
- 스레드 대기

<br/>

---

## **2️⃣ 다중 스레드**

```python
def count_numbers(name, numbers):
    for i in numbers:
        print(f"{name}: {i}")
        time.sleep(0.1)

# 여러 스레드 생성
threads = []
for i in range(3):
    thread = threading.Thread(
        target=count_numbers,
        args=(f"Thread-{i}", range(i*3, (i+1)*3))
    )
    threads.append(thread)
    thread.start()

# 모든 스레드 종료 대기
for thread in threads:
    thread.join()
```

✅ **특징:**
- 다중 스레드 생성
- 매개변수 전달
- 병렬 실행

<br/>

---

## **3️⃣ 스레드 동기화**

```python
# Lock 사용
counter = 0
counter_lock = threading.Lock()

def increment():
    global counter
    with counter_lock:
        current = counter
        time.sleep(0.1)
        counter = current + 1

threads = [threading.Thread(target=increment) for _ in range(10)]
for thread in threads:
    thread.start()
for thread in threads:
    thread.join()

print(f"최종 카운터: {counter}")
```

✅ **특징:**
- Lock 사용
- 동기화
- 경쟁 조건 방지

<br/>

---

## **4️⃣ 조건 변수**

```python
condition = threading.Condition()
items = []

def producer():
    with condition:
        items.append("item")
        condition.notify()

def consumer():
    with condition:
        while not items:
            condition.wait()
        items.pop()

# 생산자-소비자 패턴
producer_thread = threading.Thread(target=producer)
consumer_thread = threading.Thread(target=consumer)
```

✅ **특징:**
- 조건 변수
- 대기와 통지
- 스레드 간 통신

<br/>

---

## **5️⃣ 세마포어**

```python
# 세마포어로 리소스 제한
semaphore = threading.Semaphore(3)  # 최대 3개 스레드 동시 실행

def limited_worker():
    with semaphore:
        print(f"{threading.current_thread().name} 작업 시작")
        time.sleep(1)
        print(f"{threading.current_thread().name} 작업 종료")

threads = [threading.Thread(target=limited_worker) for _ in range(5)]
for thread in threads:
    thread.start()
```

✅ **특징:**
- 리소스 제한
- 동시성 제어
- 스레드 풀링

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- GIL 이해하기
- I/O 바운드 작업에 적합
- 공유 자원 접근 시 동기화 필수
- 데드락 주의
- 스레드 풀 활용하기
- 리소스 정리 철저히
- 예외 처리 구현
- 디버깅 고려

<br/>

---