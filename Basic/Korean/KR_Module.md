# Python 모듈(Module) 개념 정리

---

## **1️⃣ 모듈(Module)이란?**

모듈은 파이썬 코드를 논리적으로 묶어놓은 단위로, 재사용 가능한 코드를 파일 단위로 관리할 수 있게 해준다.

```python
# mymath.py
def add(a, b):
    return a + b

def subtract(a, b):
    return a - b

PI = 3.14159
```

✅ **모듈의 주요 특징:**
- 코드 재사용성: 한번 작성한 코드를 여러 프로그램에서 활용
- 네임스페이스 관리: 이름 충돌 방지 및 코드 구조화
- 기능 분리: 관련 기능을 논리적으로 그룹화
- 유지보수 용이: 관련 코드를 독립적으로 관리

<br/>

---

## **2️⃣ 모듈 임포트**

```python
# 전체 모듈 임포트
import mymath

# 특정 함수/변수만 임포트
from mymath import add, PI

# 모든 요소 임포트 (권장하지 않음)
from mymath import *

# 별칭 사용
import mymath as mm
```

✅ **임포트 방식별 특징:**
- `import 모듈명`: 모듈 네임스페이스를 유지하며 접근 (예: `모듈명.함수()`)
- `from 모듈 import 이름`: 특정 이름만 현재 네임스페이스로 가져옴
- `import 모듈 as 별칭`: 모듈명을 더 짧거나 명확한 이름으로 사용
- `from 모듈 import *`: 모든 공개 이름을 가져오지만 네임스페이스 오염 위험

<br/>

---

## **3️⃣ if __name__ == "__main__"**

```python
# test_module.py
def main_function():
    print("메인 기능 실행")

if __name__ == "__main__":
    # 이 파일이 직접 실행될 때만 실행됨
    main_function()
```

✅ **주요 용도:**
- 모듈 테스트: 모듈 자체 실행 시 테스트 코드 실행
- 라이브러리/애플리케이션 이중 용도: 같은 코드를 라이브러리와 스크립트로 활용
- 스크립트 진입점: 모듈 직접 실행 시 시작점 지정
- 모듈 임포트 시 불필요한 코드 실행 방지

<br/>

---

## **4️⃣ 패키지(Package)**

```python
mypackage/
    __init__.py
    module1.py
    module2.py
    subpackage/
        __init__.py
        module3.py
```

✅ **패키지 특징:**
- 모듈의 계층적 구조화: 관련 모듈을 디렉터리로 구조화
- `__init__.py`: 디렉터리를 패키지로 인식하게 하는 파일 (Python 3.3+ 에서는 선택사항)
- 하위 패키지: 무제한 중첩 가능한 계층 구조
- 네임스페이스 패키지: Python 3.3+ 에서는 `__init__.py` 없이도 가능

<br/>

---

## **5️⃣ 모듈 검색 경로**

```python
import sys

# 현재 모듈 검색 경로 확인
print(sys.path)

# 검색 경로 추가
sys.path.append('/path/to/my/modules')
```

✅ **검색 경로 우선순위:**
1. 현재 실행 중인 스크립트의 디렉터리
2. `PYTHONPATH` 환경 변수에 지정된 디렉터리
3. Python 설치 시 기본 라이브러리 경로
4. 사이트 패키지 (pip 등으로 설치한 패키지)
5. `.pth` 파일에 지정된 경로

<br/>

---

## **6️⃣ 모듈 재로딩**

```python
import importlib

# 모듈 재로딩
importlib.reload(my_module)
```

✅ **재로딩 사용 시나리오:**
- 개발 중 모듈 수정 시 변경사항 적용
- 장시간 실행 애플리케이션에서 모듈 동적 업데이트
- 모듈 상태 초기화
- 디버깅 및 테스트

<br/>

---

## **7️⃣ 내장 모듈**

파이썬은 다양한 기능을 제공하는 표준 라이브러리 모듈을 포함한다.

```python
# 파일 시스템 작업
import os
print(os.getcwd())  # 현재 작업 디렉터리 출력

# 경로 조작
import os.path
print(os.path.join('folder', 'file.txt'))  # 'folder/file.txt' (Unix) 또는 'folder\\file.txt' (Windows)

# 정규 표현식
import re
result = re.search(r'\d+', 'abc123def')
print(result.group())  # '123'

# 시간 관련 기능
import time
print(time.time())  # 유닉스 타임스탬프 출력

# 날짜 및 시간 처리
import datetime
now = datetime.datetime.now()
print(now.strftime("%Y-%m-%d"))  # 오늘 날짜 출력

# JSON 처리
import json
data = json.dumps({'name': 'John', 'age': 30})
print(data)  # '{"name": "John", "age": 30}'

# 난수 생성
import random
print(random.randint(1, 10))  # 1부터 10 사이의 난수 출력
```

✅ **자주 사용되는 내장 모듈:**
- `os`, `sys`: 운영체제 인터페이스, 시스템 관련 기능
- `datetime`, `time`: 날짜 및 시간 처리
- `math`, `random`: 수학 함수, 난수 생성
- `json`, `csv`, `xml`: 데이터 형식 처리
- `re`: 정규 표현식
- `collections`: 특수 컨테이너 자료형
- `itertools`, `functools`: 반복 및 함수형 도구
- `urllib`, `http`: 네트워크 및 웹 관련 기능

<br/>

---

## **8️⃣ 모듈과 네임스페이스**

```python
# module_a.py
var = "모듈 A의 변수"

# module_b.py
var = "모듈 B의 변수"

# main.py
import module_a
import module_b

print(module_a.var)  # "모듈 A의 변수"
print(module_b.var)  # "모듈 B의 변수"

var = "메인의 변수"
print(var)  # "메인의 변수"
```

✅ **네임스페이스 관리:**
- 모듈 네임스페이스: 각 모듈은 독립적인 이름 공간 제공
- 이름 충돌 방지: 동일한 이름의 객체도 모듈별로 구분
- 심볼 가시성: `_`로 시작하는 이름은 비공개 심볼로 간주
- 글로벌 네임스페이스: 메인 프로그램의 최상위 이름 공간

<br/>

---

## **9️⃣ 모듈 속성**

모듈도 객체로서 다양한 속성을 가진다.

```python
# module_info.py
"""
이 모듈은 모듈 속성을 설명하기 위한 예제 모듈입니다.
"""

def example_function():
    return "함수 실행 결과"

class ExampleClass:
    pass

CONSTANT = 42

# 다른 파일에서:
import module_info

# 모듈 문서열(docstring) 접근
print(module_info.__doc__)

# 모듈 파일 경로
print(module_info.__file__)

# 모듈 이름
print(module_info.__name__)

# 모듈 내 정의된 이름 목록
print(dir(module_info))

# 모듈의 특정 속성 확인
print(hasattr(module_info, 'example_function'))
```

✅ **주요 모듈 속성:**
- `__doc__`: 모듈 문서열(docstring)
- `__file__`: 모듈 파일의 경로
- `__name__`: 모듈의 이름 (직접 실행 시 "__main__")
- `__package__`: 모듈이 속한 패키지 이름
- `__dict__`: 모듈의 심볼 테이블 (네임스페이스)
- `__loader__`: 모듈을 로드한 로더 객체
- `__spec__`: 모듈의 명세 정보

<br/>

---

## **🔟 모듈 디자인 패턴**

### 1. 팩토리 패턴

```python
# factory_module.py
def create_adder(increment):
    def add(x):
        return x + increment
    return add

def create_multiplier(factor):
    def multiply(x):
        return x * factor
    return multiply

# 사용 예:
from factory_module import create_adder, create_multiplier

add_five = create_adder(5)
double = create_multiplier(2)

print(add_five(10))     # 15
print(double(10))       # 20
```

### 2. 싱글톤 패턴

```python
# singleton_module.py
class Singleton:
    _instance = None
    
    @classmethod
    def get_instance(cls):
        if cls._instance is None:
            cls._instance = cls()
        return cls._instance
    
    def __init__(self):
        if self.__class__._instance is not None:
            raise RuntimeError("이 클래스는 싱글톤입니다!")
        self.value = 0

# 사용 예:
from singleton_module import Singleton

instance1 = Singleton.get_instance()
instance2 = Singleton.get_instance()

print(instance1 is instance2)  # True
```

### 3. 플러그인 패턴

```python
# plugin_manager.py
class PluginManager:
    def __init__(self):
        self.plugins = {}
    
    def register_plugin(self, name, plugin):
        self.plugins[name] = plugin
    
    def get_plugin(self, name):
        return self.plugins.get(name)

# plugin1.py
def process(data):
    return f"플러그인 1: {data.upper()}"

# plugin2.py
def process(data):
    return f"플러그인 2: {data.lower()}"

# main.py
from plugin_manager import PluginManager
import plugin1
import plugin2

manager = PluginManager()
manager.register_plugin("upper", plugin1.process)
manager.register_plugin("lower", plugin2.process)

text = "Hello World"
print(manager.get_plugin("upper")(text))  # 플러그인 1: HELLO WORLD
print(manager.get_plugin("lower")(text))  # 플러그인 2: hello world
```

✅ **모듈 디자인 패턴 활용:**
- 팩토리 패턴: 객체 생성 로직 캡슐화
- 싱글톤 패턴: 전역 상태 관리 및 리소스 공유
- 플러그인 패턴: 기능 확장 및 동적 로드
- 퍼사드 패턴: 복잡한 하위 시스템에 단순한 인터페이스 제공
- 어댑터 패턴: 호환되지 않는 인터페이스를 연결

<br/>

---

## **1️⃣1️⃣ 모듈 캐싱 및 성능**

파이썬은 모듈을 최초 임포트 시 캐싱하여 성능을 최적화한다.

```python
# 모듈 캐싱 확인
import sys

# 이미 로드된 모듈 확인
print('math' in sys.modules)  # False (아직 로드되지 않음)

import math
print('math' in sys.modules)  # True (이제 로드됨)

# 캐시된 모듈 참조
math_cached = sys.modules['math']
print(math is math_cached)  # True (동일한 객체)

# 모듈 로드 시간 측정
import time
import importlib

# 캐시 비우기 (실제로는 권장하지 않음)
if 'random' in sys.modules:
    del sys.modules['random']

# 첫 번째 로드 시간 측정
start = time.time()
import random
first_load = time.time() - start

# 두 번째 로드 시간 측정
if 'random' in sys.modules:
    del sys.modules['random']

start = time.time()
import random
second_load = time.time() - start

print(f"첫 번째 로드: {first_load:.6f}초")
print(f"두 번째 로드: {second_load:.6f}초")
```

✅ **모듈 캐싱 특징:**
- `sys.modules`: 이미 로드된 모듈을 캐싱하는 딕셔너리
- 반복 임포트 최적화: 동일 모듈의 중복 로드 방지
- 메모리 효율성: 모듈 코드의 중복 없이 재사용
- 모듈 식별: 동일 모듈은 객체 ID가 같음
- 순환 임포트 문제 해결에 도움

<br/>

---

## **1️⃣2️⃣ 고급 모듈 기법**

### 1. 동적 임포트

```python
# 런타임에 모듈 이름 결정
def dynamic_import(module_name):
    try:
        module = __import__(module_name)
        print(f"{module_name} 모듈을 성공적으로 임포트했습니다.")
        return module
    except ImportError:
        print(f"{module_name} 모듈을 찾을 수 없습니다.")
        return None

# 예제:
math = dynamic_import('math')
if math:
    print(math.pi)

# 더 현대적인 방법 (Python 3.4+)
import importlib

def modern_dynamic_import(module_name):
    try:
        module = importlib.import_module(module_name)
        print(f"{module_name} 모듈을 성공적으로 임포트했습니다.")
        return module
    except ImportError:
        print(f"{module_name} 모듈을 찾을 수 없습니다.")
        return None
```

### 2. 모듈 자동 탐색 및 로드

```python
# plugins/ 디렉터리의 모든 모듈 자동 로드
import os
import importlib

def load_plugins(plugin_dir='plugins'):
    plugins = {}
    
    # 플러그인 디렉터리가 존재하는지 확인
    if not os.path.exists(plugin_dir):
        return plugins
    
    # 플러그인 디렉터리의 모든 Python 파일 탐색
    for filename in os.listdir(plugin_dir):
        if filename.endswith('.py') and not filename.startswith('__'):
            module_name = filename[:-3]  # .py 확장자 제거
            
            # 모듈 로드
            module_path = f"{plugin_dir}.{module_name}"
            try:
                module = importlib.import_module(module_path)
                
                # 모듈이 올바른 인터페이스를 가지고 있는지 확인
                if hasattr(module, 'run'):
                    plugins[module_name] = module
                    print(f"플러그인 '{module_name}' 로드됨")
            except ImportError as e:
                print(f"플러그인 '{module_name}' 로드 실패: {e}")
    
    return plugins
```

### 3. 모듈 속성 인트로스펙션

```python
# 모듈의 모든 함수 목록 출력
import inspect

def list_module_functions(module):
    functions = []
    for name, obj in inspect.getmembers(module, inspect.isfunction):
        # 해당 모듈에 직접 정의된 함수만 필터링
        if obj.__module__ == module.__name__:
            functions.append(name)
    return functions

# 예제:
import math
print(list_module_functions(math))

# 모듈 클래스 검사
def list_module_classes(module):
    classes = []
    for name, obj in inspect.getmembers(module, inspect.isclass):
        if obj.__module__ == module.__name__:
            classes.append(name)
    return classes

# 함수 시그니처 검사
def get_function_info(func):
    sig = inspect.signature(func)
    return {
        'name': func.__name__,
        'doc': func.__doc__,
        'parameters': list(sig.parameters.keys()),
        'return_annotation': sig.return_annotation
    }
```

✅ **고급 모듈 기법 활용:**
- 동적 임포트: 런타임에 필요한 모듈 결정 및 로드
- 모듈 자동 발견: 플러그인 구조 구현
- 인트로스펙션: 모듈 구조와 내용 동적 분석
- 메타프로그래밍: 모듈을 활용한 코드 생성 및 변형
- 지연 임포트: 성능 향상을 위한 필요 시점에 임포트

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 모듈명은 소문자와 언더스코어 사용: 가독성 높은 이름 선택
- 순환 임포트 피하기: 모듈 간 상호 의존성 제거
- 필요한 것만 임포트하기: `from module import *` 지양
- 상대 경로 임포트 주의: 명확한 경로 지정으로 혼란 방지
- `__init__.py` 활용하기: 패키지 초기화 및 공개 API 정의
- 모듈 문서화: 각 모듈에 적절한 docstring 추가
- 의존성 최소화: 필요한 최소한의 외부 모듈만 사용
- 테스트 가능한 설계: 모듈이 독립적으로 테스트 가능하도록 구성

<br/>

---