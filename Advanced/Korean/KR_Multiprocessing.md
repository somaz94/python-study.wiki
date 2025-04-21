# Python 멀티프로세싱 개념 정리

---

## **1️⃣ 멀티프로세싱 기초**

멀티프로세싱은 여러 프로세스를 동시에 실행하여 병렬 처리를 구현합니다.

```python
from multiprocessing import Process
import os

def worker():
    print(f'프로세스 ID: {os.getpid()}')
    print(f'부모 프로세스 ID: {os.getppid()}')

if __name__ == '__main__':
    processes = []
    for _ in range(3):
        p = Process(target=worker)
        p.start()
        processes.append(p)
    
    for p in processes:
        p.join()
```

✅ **특징:**
- 프로세스 생성
- 병렬 실행
- 프로세스 관리

<br/>

---

## **2️⃣ 프로세스 간 통신**

```python
from multiprocessing import Process, Queue, Pipe

def sender(queue):
    queue.put('Hello')
    queue.put('World')

def receiver(queue):
    while True:
        msg = queue.get()
        print(f'받은 메시지: {msg}')
        if msg == 'World':
            break

if __name__ == '__main__':
    q = Queue()
    p1 = Process(target=sender, args=(q,))
    p2 = Process(target=receiver, args=(q,))
    
    p1.start()
    p2.start()
    p1.join()
    p2.join()
```

✅ **특징:**
- 큐 사용
- 파이프 통신
- 데이터 교환

<br/>

---

## **3️⃣ 프로세스 풀**

```python
from multiprocessing import Pool
import time

def heavy_work(x):
    time.sleep(1)
    return x * x

if __name__ == '__main__':
    with Pool(processes=4) as pool:
        results = pool.map(heavy_work, range(10))
        print(results)
        
        # 비동기 실행
        async_result = pool.apply_async(heavy_work, (10,))
        print(async_result.get())
```

✅ **특징:**
- 작업 분배
- 병렬 처리
- 결과 수집

<br/>

---

## **4️⃣ 공유 메모리**

```python
from multiprocessing import Process, Value, Array

def increment(counter):
    with counter.get_lock():
        counter.value += 1

if __name__ == '__main__':
    counter = Value('i', 0)
    
    processes = []
    for _ in range(10):
        p = Process(target=increment, args=(counter,))
        processes.append(p)
        p.start()
    
    for p in processes:
        p.join()
    
    print(f'최종 카운터: {counter.value}')
```

✅ **특징:**
- 메모리 공유
- 동기화 처리
- 데이터 보호

<br/>

---

## **5️⃣ 매니저 객체**

```python
from multiprocessing import Process, Manager

def worker(dictionary, list, value):
    dictionary['key'] = 'value'
    list.append(1)
    value.value = 42

if __name__ == '__main__':
    with Manager() as manager:
        d = manager.dict()
        l = manager.list()
        v = manager.Value('i', 0)
        
        p = Process(target=worker, args=(d, l, v))
        p.start()
        p.join()
        
        print(f'Dictionary: {dict(d)}')
        print(f'List: {list(l)}')
        print(f'Value: {v.value}')
```

✅ **특징:**
- 공유 객체 관리
- 복잡한 데이터 구조
- 프로세스 간 동기화

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- CPU 바운드 작업에 적합
- 프로세스 수는 CPU 코어 수 고려
- 프로세스 간 통신 비용 고려
- 공유 상태 최소화
- 메모리 사용량 주의
- 적절한 에러 처리 구현
- 리소스 관리
- 데드락 방지

## 6. 실용적인 예제

### 이미지 처리
```python
from multiprocessing import Pool
from PIL import Image
import os

def process_image(image_path):
    try:
        with Image.open(image_path) as img:
            # 이미지 크기 조정
            img = img.resize((800, 600))
            # 저장
            save_path = f'processed_{os.path.basename(image_path)}'
            img.save(save_path)
            return save_path
    except Exception as e:
        return str(e)

if __name__ == '__main__':
    image_paths = ['image1.jpg', 'image2.jpg', 'image3.jpg']
    
    with Pool(processes=os.cpu_count()) as pool:
        results = pool.map(process_image, image_paths)
        print(f'처리된 이미지: {results}')
```

### 데이터 처리 파이프라인
```python
from multiprocessing import Process, Pipe
import json

def data_producer(conn):
    data = [{'id': i, 'value': i*2} for i in range(100)]
    for item in data:
        conn.send(item)
    conn.close()

def data_processor(input_conn, output_conn):
    while True:
        try:
            data = input_conn.recv()
            # 데이터 처리
            data['processed'] = True
            output_conn.send(data)
        except EOFError:
            output_conn.close()
            break

def data_writer(conn):
    with open('output.json', 'w') as f:
        while True:
            try:
                data = conn.recv()
                json.dump(data, f)
                f.write('\n')
            except EOFError:
                break

if __name__ == '__main__':
    producer_conn, processor_conn = Pipe()
    processor_conn2, writer_conn = Pipe()
    
    producer = Process(target=data_producer, args=(producer_conn,))
    processor = Process(target=data_processor, 
                       args=(processor_conn, processor_conn2))
    writer = Process(target=data_writer, args=(writer_conn,))
    
    producer.start()
    processor.start()
    writer.start()
    
    producer.join()
    processor.join()
    writer.join()
```

<br/>

---