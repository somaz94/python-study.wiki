# Python 메모리 관리 개념 정리

---

## **1️⃣ 메모리 기본 개념**

파이썬의 메모리 관리 방식과 기본 개념을 설명한다.<br/>

```python
import sys
import gc
import resource
from typing import Any, Dict, List, Tuple
import platform

# 객체 크기 확인
def get_size(obj: Any) -> int:
    """객체의 메모리 크기 확인
    
    Args:
        obj: 크기를 측정할 객체
        
    Returns:
        int: 바이트 단위 크기
    """
    return sys.getsizeof(obj)

# 메모리 사용량 비교
def compare_memory_usage() -> Dict[str, int]:
    """다양한 자료형의 메모리 사용량 비교
    
    Returns:
        Dict[str, int]: 자료형별 메모리 사용량
    """
    results = {}
    
    # 리스트와 튜플 비교
    list_obj = list(range(1000))
    tuple_obj = tuple(range(1000))
    
    results["list"] = get_size(list_obj)
    results["tuple"] = get_size(tuple_obj)
    
    print(f"List size: {results['list']} bytes")
    print(f"Tuple size: {results['tuple']} bytes")
    
    # 문자열과 바이트 비교
    string_obj = "Hello" * 1000
    bytes_obj = b"Hello" * 1000
    
    results["string"] = get_size(string_obj)
    results["bytes"] = get_size(bytes_obj)
    
    print(f"String size: {results['string']} bytes")
    print(f"Bytes size: {results['bytes']} bytes")
    
    # 딕셔너리와 집합 비교
    dict_obj = {i: i for i in range(1000)}
    set_obj = set(range(1000))
    
    results["dict"] = get_size(dict_obj)
    results["set"] = get_size(set_obj)
    
    print(f"Dictionary size: {results['dict']} bytes")
    print(f"Set size: {results['set']} bytes")
    
    return results

# 시스템 메모리 정보 조회
def get_system_memory_info() -> Dict[str, float]:
    """시스템 메모리 정보 조회
    
    Returns:
        Dict[str, float]: 메모리 관련 정보
    """
    info = {}
    
    # 현재 프로세스의 메모리 사용량
    if platform.system() != "Windows":
        info["current_memory"] = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss / 1024  # MB
        
    # 파이썬 내부 메모리 정보
    info["allocated"] = gc.get_stats()[0]["size"] / (1024 * 1024)  # MB 단위
    info["threshold"] = gc.get_threshold()
    
    return info
```

<br/>

✅ **특징:**<br/>
- 객체 크기 측정
- 메모리 사용량 비교
- 기본 자료구조 이해
- 시스템 메모리 모니터링
- 자료형별 효율성 분석

<br/>

### **파이썬 메모리 관리의 특징**

파이썬은 동적 타입 언어로서 독특한 메모리 관리 방식을 가진다.<br/>

1. **모든 것이 객체**: 파이썬에서는 모든 것(정수, 문자열, 함수 등)이 객체이다.
2. **참조 카운팅**: 객체에 대한 참조 수를 추적하여 0이 되면 메모리 해제한다.
3. **가비지 컬렉션**: 순환 참조를 감지하고 메모리를 회수한다.
4. **인터닝(Interning)**: 자주 사용되는 작은 정수, 문자열 등은 재사용을 위해 캐싱된다.
5. **메모리 할당기**: 객체 풀과 메모리 블록 할당 전략을 통해 효율성을 높인다.

<br/>

---

## **2️⃣ 가비지 컬렉션**

파이썬의 자동 메모리 관리 메커니즘인 가비지 컬렉션에 대해 설명한다.<br/>

```python
import gc
from typing import List, Set, Dict, Any, Tuple, Optional
import weakref
import time

class MemoryManager:
    def __init__(self):
        self.objects: Set = set()
        self.gc_stats: List[Dict] = []
    
    def register_object(self, obj: Any) -> None:
        """객체를 약한 참조로 등록
        
        Args:
            obj: 관리할 객체
        """
        # 약한 참조 사용
        self.objects.add(weakref.ref(obj))
    
    def cleanup(self) -> int:
        """가비지 컬렉션 수동 실행 및 약한 참조 정리
        
        Returns:
            int: 정리된 약한 참조 수
        """
        # 가비지 컬렉션 수동 실행
        collected = gc.collect()
        
        # 약한 참조 정리
        dead_refs = set()
        for ref in self.objects:
            if ref() is None:
                dead_refs.add(ref)
        
        self.objects -= dead_refs
        
        # 통계 저장
        self.gc_stats.append({
            'time': time.time(),
            'collected': collected,
            'dead_refs': len(dead_refs)
        })
        
        return len(dead_refs)
    
    def get_gc_statistics(self) -> Dict:
        """가비지 컬렉션 통계 조회
        
        Returns:
            Dict: 가비지 컬렉션 통계
        """
        stats = gc.get_stats()[0]
        enabled = gc.isenabled()
        thresholds = gc.get_threshold()
        
        return {
            'collections': stats['collections'],
            'collected': stats['collected'],
            'uncollectable': stats['uncollectable'],
            'enabled': enabled,
            'thresholds': thresholds
        }
    
    def set_gc_thresholds(self, t0: int, t1: int, t2: int) -> None:
        """가비지 컬렉션 임계값 설정
        
        Args:
            t0: 0세대 임계값
            t1: 1세대 임계값 
            t2: 2세대 임계값
        """
        gc.set_threshold(t0, t1, t2)

# 순환 참조 예제
class Node:
    def __init__(self, name: str):
        self.name = name
        self.ref: Optional['Node'] = None
    
    def set_ref(self, other: 'Node') -> None:
        """다른 노드에 대한 참조 설정
        
        Args:
            other: 참조할 노드
        """
        self.ref = other
    
    def __del__(self) -> None:
        """소멸자: 객체가 메모리에서 해제될 때 호출"""
        print(f"Node {self.name} is being destroyed")

def create_cycle() -> Tuple[weakref.ReferenceType, weakref.ReferenceType]:
    """순환 참조 생성
    
    Returns:
        Tuple[weakref.ReferenceType, weakref.ReferenceType]: 두 노드에 대한 약한 참조
    """
    node1 = Node("A")
    node2 = Node("B")
    node1.set_ref(node2)
    node2.set_ref(node1)
    
    # 약한 참조 반환
    return weakref.ref(node1), weakref.ref(node2)

def demonstrate_gc() -> None:
    """가비지 컬렉션 시연"""
    print("GC 상태: ", gc.isenabled())
    print("GC 임계값: ", gc.get_threshold())
    
    refs = create_cycle()
    
    # 로컬 변수 삭제 후에도 순환 참조로 인해 메모리 유지
    print("순환 참조 생성 완료")
    
    # 가비지 컬렉션 수동 실행
    print(f"수집된 객체: {gc.collect()}")
    
    # 약한 참조 확인
    print(f"node1 존재?: {refs[0]() is not None}")
    print(f"node2 존재?: {refs[1]() is not None}")
```

<br/>

✅ **특징:**<br/>
- 자동 메모리 관리
- 순환 참조 처리
- 약한 참조 활용
- 세대별 가비지 컬렉션
- 수동 최적화 지원
- 통계 추적 기능

<br/>

### **가비지 컬렉션 작동 방식**

파이썬의 가비지 컬렉션은 참조 카운팅과 세대별 컬렉션의 두 가지 메커니즘을 조합하여 작동한다.<br/>

#### **참조 카운팅**
- 각 객체는 자신을 참조하는 참조 수를 추적한다.
- 참조 카운트가 0이 되면 즉시 객체가 메모리에서 해제된다.
- `sys.getrefcount(obj)`로 참조 카운트를 확인할 수 있다.

#### **세대별 가비지 컬렉션**
- 새로 생성된 객체는 0세대에 속한다.
- 가비지 컬렉션 과정에서 살아남은 객체는 다음 세대로 승격된다(0→1→2).
- 각 세대는 별도의 임계값을 가지며, 낮은 세대는 더 자주 수집된다.
- 세대별 임계값은 `gc.get_threshold()`로 확인할 수 있다.

<br/>

---

## **3️⃣ 메모리 누수 방지**

파이썬 애플리케이션에서 메모리 누수를 방지하는 기법을 설명한다.<br/>

```python
from contextlib import contextmanager
import tracemalloc
import linecache
from typing import Generator, Any, List, Optional, Dict, Tuple
import time
import gc

@contextmanager
def memory_tracker() -> Generator[None, None, None]:
    """메모리 사용량을 추적하는 컨텍스트 매니저
    
    Yields:
        None
    """
    tracemalloc.start()
    start_time = time.time()
    yield
    current_snapshot = tracemalloc.take_snapshot()
    tracemalloc.stop()
    elapsed_time = time.time() - start_time
    
    top_stats = current_snapshot.statistics('lineno')
    print(f"[메모리 추적 결과] (실행 시간: {elapsed_time:.2f}초)")
    print("=" * 50)
    for index, stat in enumerate(top_stats[:10], 1):
        frame = stat.traceback[0]
        filename = frame.filename
        lineno = frame.lineno
        line = linecache.getline(filename, lineno).strip()
        print(f"#{index}: {filename}:{lineno}: {stat.size/1024:.1f} KB")
        print(f"    {line}")
    print("=" * 50)

def display_top_memory_usage(snapshot, key_type='lineno', limit=10) -> None:
    """메모리 사용량 상위 항목 표시
    
    Args:
        snapshot: 메모리 스냅샷
        key_type: 통계 집계 방식 ('lineno', 'filename', 'traceback')
        limit: 표시할 항목 수
    """
    snapshot = snapshot.filter_traces((
        tracemalloc.Filter(False, "<frozen importlib._bootstrap>"),
        tracemalloc.Filter(False, "<unknown>"),
    ))
    top_stats = snapshot.statistics(key_type)
    
    print(f"[상위 {limit}개 메모리 사용]")
    for index, stat in enumerate(top_stats[:limit], 1):
        frame = stat.traceback[0]
        print(f"#{index}: {frame.filename}:{frame.lineno}: {stat.size / 1024:.1f} KB")
        line = linecache.getline(frame.filename, frame.lineno).strip()
        if line:
            print(f"    {line}")

class ResourceManager:
    """리소스 관리를 위한 클래스"""
    
    def __init__(self):
        self._resources: List[Any] = []
    
    def acquire(self, resource: Any) -> None:
        """리소스 획득
        
        Args:
            resource: 관리할 리소스 객체
        """
        self._resources.append(resource)
    
    def release_all(self) -> None:
        """모든 리소스 해제"""
        while self._resources:
            resource = self._resources.pop()
            try:
                resource.close()
            except AttributeError:
                # close 메서드가 없는 경우
                try:
                    # __exit__ 메서드 호출 시도
                    resource.__exit__(None, None, None)
                except (AttributeError, TypeError):
                    pass
            except Exception as e:
                print(f"리소스 해제 중 오류 발생: {e}")
    
    def __enter__(self) -> 'ResourceManager':
        """컨텍스트 매니저 진입"""
        return self
    
    def __exit__(self, exc_type, exc_val, exc_tb) -> None:
        """컨텍스트 매니저 종료 시 모든 리소스 해제"""
        self.release_all()
        
    def __del__(self) -> None:
        """소멸자: 객체가 가비지 컬렉션될 때 리소스 해제"""
        self.release_all()
        
class MemoryLeakDetector:
    """메모리 누수 감지 도구"""
    
    def __init__(self):
        self.snapshots: List[Tuple[float, tracemalloc.Snapshot]] = []
    
    def start(self) -> None:
        """메모리 추적 시작"""
        if not tracemalloc.is_tracing():
            tracemalloc.start()
    
    def take_snapshot(self, label: Optional[str] = None) -> None:
        """현재 메모리 상태의 스냅샷 생성
        
        Args:
            label: 스냅샷 라벨 (선택사항)
        """
        snapshot = tracemalloc.take_snapshot()
        timestamp = time.time()
        self.snapshots.append((timestamp, snapshot))
        
        if label:
            print(f"스냅샷 생성: {label} ({len(self.snapshots)}번째)")
    
    def compare_snapshots(self, index1: int, index2: int) -> None:
        """두 스냅샷 비교
        
        Args:
            index1: 첫 번째 스냅샷 인덱스
            index2: 두 번째 스냅샷 인덱스
        """
        if index1 >= len(self.snapshots) or index2 >= len(self.snapshots):
            print("잘못된 스냅샷 인덱스")
            return
            
        snapshot1 = self.snapshots[index1][1]
        snapshot2 = self.snapshots[index2][1]
        
        time_diff = self.snapshots[index2][0] - self.snapshots[index1][0]
        
        print(f"스냅샷 비교: {index1} → {index2} (시간 간격: {time_diff:.2f}초)")
        
        stats = snapshot2.compare_to(snapshot1, 'lineno')
        for stat in stats[:10]:
            print(f"{stat.size_diff/1024:.1f} KB: {stat.traceback.format()[0]}")
    
    def stop(self) -> None:
        """메모리 추적 중지"""
        if tracemalloc.is_tracing():
            tracemalloc.stop()
            
    def clear_snapshots(self) -> None:
        """모든 스냅샷 삭제"""
        self.snapshots.clear()
```

<br/>

✅ **특징:**<br/>
- 메모리 추적
- 누수 감지
- 컨텍스트 관리
- 리소스 자동 해제
- 스냅샷 비교 분석
- 상세 사용량 보고

<br/>

### **메모리 누수의 주요 원인**

파이썬에서 메모리 누수가 발생하는 일반적인 원인이다.<br/>

1. **순환 참조**: 서로 참조하는 객체들이 참조 카운트가 0이 되지 않아 발생
2. **글로벌 변수**: 프로그램 종료 전까지 메모리를 계속 점유
3. **캐시와 메모이제이션**: 제한 없이 계속 증가하는 캐시
4. **이벤트 핸들러와 콜백**: 등록 후 해제되지 않는 콜백 함수
5. **C 확장 모듈**: 파이썬 가비지 컬렉터가 관리하지 않는 자원
6. **클로저와 함수 객체**: 불필요하게 큰 스코프를 포함하는 클로저
7. **스레드와 프로세스**: 명시적으로 정리되지 않는 스레드 리소스

<br/>

---

## **4️⃣ 메모리 프로파일링**

파이썬 애플리케이션의 메모리 사용량을 분석하는 방법을 설명한다.<br/>

```python
from memory_profiler import profile
import psutil
import os
from typing import Any, Dict, List, Tuple, Callable, Optional
import time
import functools

class MemoryProfiler:
    def __init__(self):
        """메모리 프로파일러 초기화"""
        self.process = psutil.Process(os.getpid())
        self.memory_samples: List[Tuple[float, float]] = []
        self.start_time = time.time()
    
    def get_memory_usage(self) -> float:
        """현재 메모리 사용량을 MB 단위로 반환
        
        Returns:
            float: MB 단위 메모리 사용량
        """
        return self.process.memory_info().rss / 1024 / 1024
    
    @profile
    def memory_intensive_operation(self, size: int) -> int:
        """메모리 사용량이 많은 작업
        
        Args:
            size: 생성할 데이터 크기
            
        Returns:
            int: 결과값
        """
        data = [i * i for i in range(size)]
        result = sum(data)
        return result
    
    def monitor_operation(self, func: Callable, *args, **kwargs) -> Any:
        """함수 실행 중 메모리 사용량 모니터링
        
        Args:
            func: 모니터링할 함수
            *args, **kwargs: 함수에 전달할 인자들
            
        Returns:
            Any: 함수의 반환값
        """
        gc.collect()  # 시작 전 가비지 컬렉션 실행
        
        initial_memory = self.get_memory_usage()
        start_time = time.time()
        
        result = func(*args, **kwargs)
        
        execution_time = time.time() - start_time
        final_memory = self.get_memory_usage()
        memory_increase = final_memory - initial_memory
        
        print(f"함수: {func.__name__}")
        print(f"실행 시간: {execution_time:.4f}초")
        print(f"메모리 증가량: {memory_increase:.2f} MB")
        print(f"최종 메모리 사용량: {final_memory:.2f} MB")
        
        return result
    
    def sample_memory(self, interval: float = 0.1, duration: float = None) -> None:
        """일정 간격으로 메모리 사용량 샘플링
        
        Args:
            interval: 샘플링 간격(초)
            duration: 총 샘플링 시간(초), None이면 무한 샘플링
        """
        start_t = time.time()
        self.memory_samples = []
        
        try:
            while True:
                current_t = time.time()
                elapsed = current_t - start_t
                
                if duration is not None and elapsed > duration:
                    break
                    
                memory = self.get_memory_usage()
                self.memory_samples.append((elapsed, memory))
                
                time.sleep(interval)
        except KeyboardInterrupt:
            print("샘플링 중단됨")
    
    def get_memory_stats(self) -> Dict[str, float]:
        """메모리 통계 정보 반환
        
        Returns:
            Dict[str, float]: 메모리 통계 정보
        """
        if not self.memory_samples:
            return {}
            
        values = [m for _, m in self.memory_samples]
        return {
            'min': min(values),
            'max': max(values),
            'avg': sum(values) / len(values),
            'start': self.memory_samples[0][1],
            'end': self.memory_samples[-1][1],
            'increase': self.memory_samples[-1][1] - self.memory_samples[0][1]
        }
    
    def print_report(self) -> None:
        """메모리 프로파일링 보고서 출력"""
        stats = self.get_memory_stats()
        if not stats:
            print("수집된 메모리 샘플이 없습니다")
            return
            
        print("\n===== 메모리 프로파일링 보고서 =====")
        print(f"샘플 수: {len(self.memory_samples)}")
        print(f"총 실행 시간: {self.memory_samples[-1][0]:.2f}초")
        print(f"초기 메모리: {stats['start']:.2f} MB")
        print(f"최종 메모리: {stats['end']:.2f} MB")
        print(f"최소 메모리: {stats['min']:.2f} MB")
        print(f"최대 메모리: {stats['max']:.2f} MB")
        print(f"평균 메모리: {stats['avg']:.2f} MB")
        print(f"메모리 증가량: {stats['increase']:.2f} MB")
        print("===================================")

def memory_profiled(func: Callable) -> Callable:
    """함수의 메모리 사용량을 측정하는 데코레이터
    
    Args:
        func: 프로파일링할 함수
        
    Returns:
        Callable: 래핑된 함수
    """
    @functools.wraps(func)
    def wrapper(*args, **kwargs):
        # 시작 전 가비지 컬렉션
        gc.collect()
        
        # 시작 메모리 측정
        process = psutil.Process(os.getpid())
        start_memory = process.memory_info().rss / 1024 / 1024
        
        # 함수 실행
        start_time = time.time()
        result = func(*args, **kwargs)
        elapsed = time.time() - start_time
        
        # 종료 메모리 측정
        gc.collect()
        end_memory = process.memory_info().rss / 1024 / 1024
        
        print(f"함수: {func.__name__}")
        print(f"인자: {args}, {kwargs}")
        print(f"실행 시간: {elapsed:.4f}초")
        print(f"메모리 사용량: {end_memory-start_memory:.2f} MB")
        
        return result
    return wrapper
```

<br/>

✅ **특징:**<br/>
- 사용량 모니터링
- 성능 분석
- 최적화 지원
- 시간-메모리 추적
- 통계 리포팅
- 데코레이터 지원

<br/>

### **효과적인 메모리 프로파일링 방법**

메모리 프로파일링을 위한 도구와 접근법이다.<br/>

1. **memory_profiler**: 라인별 메모리 사용량 분석
   ```
   python -m memory_profiler script.py
   ```

2. **tracemalloc**: 객체 할당 추적 및 스냅샷 비교
   ```python
   import tracemalloc
   tracemalloc.start()
   # 코드 실행
   snapshot = tracemalloc.take_snapshot()
   ```

3. **pympler**: 객체 크기 분석 및 메모리 누수 추적
   ```python
   from pympler import asizeof, tracker
   asizeof.asizeof(my_object)  # 정확한 객체 크기 측정
   ```

4. **psutil**: 프로세스 수준의 메모리 사용량 모니터링
   ```python
   import psutil
   psutil.Process().memory_info().rss  # 실제 메모리 사용량
   ```

5. **guppy / heapy**: 힙 메모리 분석
   ```python
   from guppy import hpy
   h = hpy()
   h.heap()  # 힙 분석 보고서
   ```

<br/>

---

## **5️⃣ 대용량 데이터 처리**

대용량 데이터를 메모리 효율적으로 처리하는 기법을 설명한다.<br/>

```python
from typing import Iterator, Generator, Dict, List, Any, BinaryIO
import mmap
import csv
import json
import os
from contextlib import contextmanager
import tempfile
import pickle

def process_large_file(filename: str) -> Generator[str, None, None]:
    """대용량 파일을 메모리 효율적으로 처리
    
    Args:
        filename: 처리할 파일 경로
        
    Yields:
        str: 파일의 각 라인
    """
    with open(filename, 'r') as f:
        for line in f:
            yield line.strip()

def memory_efficient_csv_reader(filename: str) -> Generator[Dict, None, None]:
    """CSV 파일을 메모리 효율적으로 읽기
    
    Args:
        filename: CSV 파일 경로
        
    Yields:
        Dict: CSV 각 행의 데이터
    """
    with open(filename, 'r') as f:
        reader = csv.DictReader(f)
        for row in reader:
            yield dict(row)  # 새 딕셔너리로 복사하여 반환

@contextmanager
def mmap_file(filename: str) -> Generator[mmap.mmap, None, None]:
    """메모리 매핑을 사용한 파일 액세스
    
    Args:
        filename: 매핑할 파일 경로
        
    Yields:
        mmap.mmap: 메모리 매핑 객체
    """
    with open(filename, 'rb') as f:
        with mmap.mmap(f.fileno(), 0, access=mmap.ACCESS_READ) as m:
            yield m

def process_json_stream(filename: str) -> Generator[Dict, None, None]:
    """대용량 JSON 파일을 스트리밍 방식으로 처리
    
    Args:
        filename: JSON 파일 경로
        
    Yields:
        Dict: JSON 객체
    """
    with open(filename, 'r') as f:
        # 한 줄에 하나의 JSON 객체가 있는 경우
        for line in f:
            if line.strip():
                yield json.loads(line)

class MemoryEfficientList:
    """메모리 효율적인 리스트 구현"""
    
    def __init__(self, filename: str = None, buffer_size: int = 1000):
        """초기화
        
        Args:
            filename: 저장 파일 경로 (None이면 임시 파일 사용)
            buffer_size: 메모리 버퍼 크기
        """
        self.filename = filename or tempfile.mktemp()
        self.buffer_size = buffer_size
        self.buffer: List = []
        self.length = 0
        self._file_position: List[int] = []
        
        # 파일이 존재하면 길이 계산
        if filename and os.path.exists(filename):
            with open(self.filename, 'r') as f:
                for _ in f:
                    self.length += 1
        
    def append(self, data: Any) -> None:
        """데이터 추가
        
        Args:
            data: 추가할 데이터
        """
        self.buffer.append(data)
        self.length += 1
        
        # 버퍼가 가득 차면 파일에 기록
        if len(self.buffer) >= self.buffer_size:
            self._flush_buffer()
    
    def _flush_buffer(self) -> None:
        """버퍼를 파일에 기록"""
        if not self.buffer:
            return
            
        with open(self.filename, 'a') as f:
            file_pos = f.tell()
            for item in self.buffer:
                serialized = pickle.dumps(item)
                f.write(f"{len(serialized)}\n")
                f.write(serialized.hex() + "\n")
                self._file_position.append(file_pos)
                file_pos = f.tell()
                
        self.buffer = []
    
    def __getitem__(self, index: int) -> Any:
        """인덱스로 데이터 접근
        
        Args:
            index: 접근할 인덱스
            
        Returns:
            Any: 저장된 데이터
            
        Raises:
            IndexError: 인덱스가 범위를 벗어나는 경우
        """
        if index < 0:
            index = self.length + index
            
        if index < 0 or index >= self.length:
            raise IndexError("인덱스가 범위를 벗어났습니다")
            
        # 버퍼에 있는 데이터 확인
        buffer_start = max(0, self.length - len(self.buffer))
        if index >= buffer_start:
            return self.buffer[index - buffer_start]
            
        # 파일에서 데이터 읽기
        with open(self.filename, 'r') as f:
            count = 0
            for _ in range(index + 1):
                size_line = f.readline().strip()
                if not size_line:
                    raise IndexError("파일 읽기 오류")
                    
                size = int(size_line)
                data_line = f.readline().strip()
                
                if count == index:
                    return pickle.loads(bytes.fromhex(data_line))
                count += 1
    
    def __iter__(self) -> Iterator[Any]:
        """이터레이터 구현
        
        Yields:
            Any: 저장된 각 데이터
        """
        # 파일 데이터 먼저 반환
        if os.path.exists(self.filename):
            with open(self.filename, 'r') as f:
                while True:
                    size_line = f.readline().strip()
                    if not size_line:
                        break
                        
                    size = int(size_line)
                    data_line = f.readline().strip()
                    yield pickle.loads(bytes.fromhex(data_line))
        
        # 버퍼 데이터 반환
        for item in self.buffer:
            yield item
    
    def __len__(self) -> int:
        """길이 반환
        
        Returns:
            int: 리스트 길이
        """
        return self.length
    
    def clear(self) -> None:
        """모든 데이터 삭제"""
        self.buffer = []
        if os.path.exists(self.filename):
            os.remove(self.filename)
        self.length = 0
        self._file_position = []
    
    def __del__(self) -> None:
        """소멸자"""
        self._flush_buffer()
```

<br/>

✅ **특징:**<br/>
- 스트리밍 처리
- 제너레이터 활용
- 파일 기반 처리
- 메모리 매핑
- 버퍼링 전략
- 대용량 데이터 지원

<br/>

### **대용량 데이터 처리 전략**

메모리 효율적인 데이터 처리를 위한 주요 전략이다.<br/>

1. **지연 평가(Lazy Evaluation)**: 필요할 때만 데이터 처리
   ```python
   # 즉시 평가 (비효율적)
   data = [process(x) for x in large_dataset]
   
   # 지연 평가 (효율적)
   data = (process(x) for x in large_dataset)
   ```

2. **청크 처리(Chunking)**: 데이터를 작은 청크로 나누어 처리
   ```python
   def process_in_chunks(data, chunk_size=1000):
       for i in range(0, len(data), chunk_size):
           yield data[i:i+chunk_size]
   ```

3. **메모리 매핑(Memory Mapping)**: 파일을 가상 메모리에 매핑
   ```python
   with open('large_file.bin', 'rb') as f:
       mm = mmap.mmap(f.fileno(), 0, access=mmap.ACCESS_READ)
       # mm을 파일처럼 사용
   ```

4. **임시 파일 사용**: 중간 결과를 디스크에 저장
   ```python
   with tempfile.NamedTemporaryFile() as tmp:
       # 중간 결과 저장
       tmp.write(intermediate_data)
       tmp.flush()
       
       # 다시 읽어 처리
       tmp.seek(0)
       process_results(tmp)
   ```

5. **외부 정렬(External Sort)**: 디스크 기반 정렬 알고리즘
   ```python
   def external_sort(filename, chunk_size=1000):
       # 파일을 청크로 나누어 정렬 후 임시 파일에 저장
       # 임시 파일들을 병합 정렬
   ```

<br/>

---

## **주요 팁**
✅ **모범 사례:**<br/>
- 제너레이터 활용: 대용량 데이터를 한 번에 메모리에 로드하지 않고 필요한 부분만 순차적으로 처리한다.
- 약한 참조 사용: 객체 수명 주기를 직접 제어하지 않고 참조만 필요한 경우 약한 참조를 사용한다.
- 순환 참조 방지: 객체 간 순환 참조를 피하고 필요한 경우 약한 참조로 대체한다.
- 메모리 모니터링: 주기적으로 메모리 사용량을 모니터링하여 누수와 성능 저하를 조기에 발견한다.
- 대용량 데이터 스트리밍: 대용량 파일은 스트리밍 방식으로 처리하여 메모리 사용량을 제한한다.
- 리소스 적절한 해제: 컨텍스트 관리자 패턴을 활용하여 리소스를 자동으로 정리한다.
- 캐시 크기 제한: 무제한 캐시는 메모리 누수를 초래하므로 최대 크기나 만료 시간을 설정한다.
- 메모리 프로파일링: 정기적으로 메모리 프로파일링을 수행하여 메모리 사용 패턴을 파악한다.
- 배치 처리 활용: 대량의 객체를 생성하거나 처리할 때 배치 처리 방식을 사용한다.
- 메모리 누수 추적: 가비지 컬렉션과 참조 카운팅을 이해하고 누수를 추적하는 도구를 활용한다.
- 지연 로딩 구현: 필요한 시점에만 객체를 메모리에 로드하여 초기 메모리 사용량을 최소화한다.
- 불변 객체 활용: 가능한 한 불변 객체를 사용하여 메모리 관리를 단순화한다.

<br/>

---