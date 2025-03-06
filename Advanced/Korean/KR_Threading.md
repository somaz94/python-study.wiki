# 파이썬 스레딩

## 1. 스레드 기초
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

## 2. 다중 스레드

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

## 3. 스레드 동기화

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

## 4. 조건 변수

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

## 5. 세마포어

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

## 6. 스레드 풀

```python
from concurrent.futures import ThreadPoolExecutor

def worker(x):
    return x * x

# 스레드 풀 사용
with ThreadPoolExecutor(max_workers=3) as executor:
    results = executor.map(worker, range(5))
    for result in results:
        print(result)
```

## 7. 실용적인 예제

### 웹 크롤러
```python
import requests
from queue import Queue
from threading import Thread

class WebCrawler:
    def __init__(self, urls):
        self.urls = urls
        self.results = {}
        self.queue = Queue()
        
    def crawler(self):
        while True:
            url = self.queue.get()
            if url is None:
                break
            try:
                response = requests.get(url)
                self.results[url] = response.status_code
            except:
                self.results[url] = 'Error'
            self.queue.task_done()
    
    def run(self, num_threads=3):
        threads = []
        for _ in range(num_threads):
            t = Thread(target=self.crawler)
            t.start()
            threads.append(t)
        
        for url in self.urls:
            self.queue.put(url)
        
        # 종료 신호 전송
        for _ in range(num_threads):
            self.queue.put(None)
        
        for t in threads:
            t.join()
```

## 주요 팁
- GIL(Global Interpreter Lock) 이해하기
- I/O 바운드 작업에 적합
- 공유 자원 접근 시 동기화 필수
- 데드락 주의
- 스레드 풀 활용하기
- 리소스 정리 철저히
