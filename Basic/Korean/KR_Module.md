### 📌 Python 모듈(Module) 개념 정리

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

## **3️⃣ if __name__ == "__main__"**

```python
# test_module.py
def main_function():
    print("메인 기능 실행")

if __name__ == "__main__":
    # 이 파일이 직접 실행될 때만 실행됨
    main_function()
```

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

## **5️⃣ 모듈 검색 경로**

```python
import sys

# 현재 모듈 검색 경로 확인
print(sys.path)

# 검색 경로 추가
sys.path.append('/path/to/my/modules')
```

## **6️⃣ 모듈 재로딩**

```python
import importlib

# 모듈 재로딩
importlib.reload(my_module)
```

✅ **모듈 사용 Tip:**
- 모듈명은 소문자와 언더스코어 사용
- 순환 임포트 피하기
- 필요한 것만 임포트하기
- 상대 경로 임포트 주의
- `__init__.py` 활용하기
준