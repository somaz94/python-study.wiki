# 파이썬 메모리 관리

## 1. 메모리 기본 개념

```python
import sys
import gc
from typing import Any

# 객체 크기 확인
def get_size(obj: Any) -> int:
    return sys.getsizeof(obj)

# 메모리 사용량 비교
def compare_memory_usage():
    # 리스트와 튜플 비교
    list_obj = list(range(1000))
    tuple_obj = tuple(range(1000))
    
    print(f"List size: {get_size(list_obj)} bytes")
    print(f"Tuple size: {get_size(tuple_obj)} bytes")
    
    # 문자열과 바이트 비교
    string_obj = "Hello" * 1000
    bytes_obj = b"Hello" * 1000
    
    print(f"String size: {get_size(string_obj)} bytes")
    print(f"Bytes size: {get_size(bytes_obj)} bytes")
```

## 2. 가비지 컬렉션

```python
import gc
from typing import List, Set
import weakref

class MemoryManager:
    def __init__(self):
        self.objects: Set = set()
    
    def register_object(self, obj: Any):
        # 약한 참조 사용
        self.objects.add(weakref.ref(obj))
    
    def cleanup(self):
        # 가비지 컬렉션 수동 실행
        gc.collect()
        
        # 약한 참조 정리
        dead_refs = set()
        for ref in self.objects:
            if ref() is None:
                dead_refs.add(ref)
        self.objects -= dead_refs

# 순환 참조 예제
class Node:
    def __init__(self):
        self.ref = None
    
    def set_ref(self, other: 'Node'):
        self.ref = other

def create_cycle():
    node1 = Node()
    node2 = Node()
    node1.set_ref(node2)
    node2.set_ref(node1)
```

## 3. 메모리 누수 방지

```python
from contextlib import contextmanager
import tracemalloc
from typing import Generator, Any

@contextmanager
def memory_tracker() -> Generator[None, None, None]:
    tracemalloc.start()
    yield
    snapshot = tracemalloc.take_snapshot()
    tracemalloc.stop()
    
    top_stats = snapshot.statistics('lineno')
    print("[ Top 10 memory users ]")
    for stat in top_stats[:10]:
        print(stat)

class ResourceManager:
    def __init__(self):
        self._resources: List[Any] = []
    
    def acquire(self, resource: Any):
        self._resources.append(resource)
    
    def release_all(self):
        while self._resources:
            resource = self._resources.pop()
            try:
                resource.close()
            except AttributeError:
                pass
    
    def __enter__(self):
        return self
    
    def __exit__(self, exc_type, exc_val, exc_tb):
        self.release_all()
```

## 4. 메모리 프로파일링

```python
from memory_profiler import profile
import psutil
import os

class MemoryProfiler:
    def __init__(self):
        self.process = psutil.Process(os.getpid())
    
    def get_memory_usage(self) -> float:
        """현재 메모리 사용량을 MB 단위로 반환"""
        return self.process.memory_info().rss / 1024 / 1024
    
    @profile
    def memory_intensive_operation(self, size: int):
        """메모리 사용량이 많은 작업"""
        data = [i * i for i in range(size)]
        return sum(data)
    
    def monitor_operation(self, func, *args, **kwargs):
        """함수 실행 중 메모리 사용량 모니터링"""
        initial_memory = self.get_memory_usage()
        result = func(*args, **kwargs)
        final_memory = self.get_memory_usage()
        
        print(f"Memory usage: {final_memory - initial_memory:.2f} MB")
        return result
```

## 5. 대용량 데이터 처리

```python
from typing import Iterator, Generator
import mmap
import csv

def process_large_file(filename: str) -> Generator[str, None, None]:
    """대용량 파일을 메모리 효율적으로 처리"""
    with open(filename, 'r') as f:
        for line in f:
            yield line.strip()

def memory_efficient_csv_reader(filename: str) -> Generator[dict, None, None]:
    """CSV 파일을 메모리 효율적으로 읽기"""
    with open(filename, 'r') as f:
        reader = csv.DictReader(f)
        for row in reader:
            yield row

class MemoryEfficientList:
    """메모리 효율적인 리스트 구현"""
    def __init__(self, filename: str):
        self.filename = filename
        self.length = 0
        
    def append(self, data: str):
        with open(self.filename, 'a') as f:
            f.write(data + '\n')
        self.length += 1
    
    def __iter__(self) -> Iterator[str]:
        with open(self.filename, 'r') as f:
            for line in f:
                yield line.strip()
```

## 6. 실용적인 예제

### 이미지 처리 최적화
```python
from PIL import Image
import numpy as np
from typing import Tuple

class ImageProcessor:
    def __init__(self, max_size: Tuple[int, int]):
        self.max_size = max_size
    
    def process_image(self, image_path: str) -> Image.Image:
        """메모리 효율적인 이미지 처리"""
        with Image.open(image_path) as img:
            # 이미지 크기 조정
            if img.size > self.max_size:
                img.thumbnail(self.max_size)
            
            # 메모리 효율적인 처리를 위해 복사본 생성
            processed = img.copy()
        return processed
    
    def batch_process(self, image_paths: List[str]):
        """여러 이미지 일괄 처리"""
        for path in image_paths:
            yield self.process_image(path)
```

### 데이터베이스 쿼리 최적화
```python
from sqlalchemy import create_engine
from typing import Generator

class DatabaseHandler:
    def __init__(self, connection_string: str):
        self.engine = create_engine(connection_string)
    
    def stream_results(self, query: str) -> Generator[dict, None, None]:
        """대용량 쿼리 결과를 스트리밍"""
        with self.engine.connect() as conn:
            result = conn.execution_options(
                stream_results=True
            ).execute(query)
            
            for row in result:
                yield dict(row)
    
    def batch_insert(self, table: str, data: Iterator[dict], batch_size: int = 1000):
        """대용량 데이터 배치 삽입"""
        buffer = []
        
        for item in data:
            buffer.append(item)
            if len(buffer) >= batch_size:
                self._insert_batch(table, buffer)
                buffer = []
        
        if buffer:
            self._insert_batch(table, buffer)
```

## 7. 주요 팁
- 제너레이터 활용
- 약한 참조 사용
- 순환 참조 방지
- 메모리 모니터링
- 대용량 데이터 스트리밍
- 리소스 적절한 해제
- 캐시 크기 제한
- 메모리 프로파일링
- 배치 처리 활용
- 메모리 누수 추적
