# Python 내장 함수(Built-in Functions) 개념 정리

---

## **1️⃣ 파이썬 내장 함수**

파이썬은 기본적으로 사용할 수 있는 다양한 내장 함수를 제공한다.

<br/>

### **기본 함수**
```python
# 수학 관련
abs(-3)         # 절댓값: 3
round(3.7)      # 반올림: 4
round(3.14159, 2)  # 소수점 2자리까지 반올림: 3.14
max([1,2,3])    # 최댓값: 3
min([1,2,3])    # 최솟값: 1
sum([1,2,3])    # 합계: 6
pow(2, 3)       # 거듭제곱: 8
divmod(7, 3)    # 몫과 나머지: (2, 1)

# 형변환
int("3")        # 정수로 변환: 3
int("FF", 16)   # 16진수 문자열을 정수로: 255
float("3.14")   # 실수로 변환: 3.14
str(123)        # 문자열로 변환: "123"
list("abc")     # 리스트로 변환: ['a','b','c']
tuple([1,2,3])  # 튜플로 변환: (1,2,3)
set([1,2,2,3])  # 집합으로 변환: {1,2,3}
dict(a=1, b=2)  # 딕셔너리로 변환: {'a':1, 'b':2}
```

✅ **기본 함수 활용 팁:**
- `round()`는 은행가 반올림(Banker's rounding) 방식을 사용한다 - 정확히 가운데 값(예: 2.5)은 짝수로 반올림된다
- `max()`와 `min()`은 `key` 매개변수를 사용해 비교 기준을 지정할 수 있다: `max([1,-5,3], key=abs)` → 3 대신 -5 반환
- 형변환 함수는 적절한 입력이 아닐 경우 `ValueError` 같은 예외를 발생시킨다
- `divmod()`는 특히 큰 수의 나눗셈에서 몫과 나머지를 한 번에 구할 때 유용하다

<br/>

---

### **시퀀스/반복 관련**
```python
# 길이와 범위
len([1,2,3])    # 길이: 3
range(5)        # 범위: 0,1,2,3,4
range(1, 10, 2) # 시작, 종료, 스텝: 1,3,5,7,9

# 반복 처리
enumerate(['a','b'])     # 인덱스-값 쌍: (0,'a'),(1,'b')
enumerate(['a','b'], 1)  # 시작 인덱스 지정: (1,'a'),(2,'b')
zip([1,2], [3,4])        # 쌍으로 묶기: (1,3),(2,4)
zip(*[[1,3], [2,4]])     # 언패킹으로 전치: (1,2),(3,4)

# 데이터 처리
list(filter(lambda x: x>0, [-1,0,1]))  # 필터링: [1]
list(map(lambda x: x*2, [1,2,3]))      # 변환: [2,4,6]
from functools import reduce
reduce(lambda x,y: x+y, [1,2,3])  # 누적 연산: 6

# 컬렉션 생성
all([True, True, False])  # 모두 참인지: False
any([True, False, False]) # 하나라도 참인지: True
```

✅ **시퀀스/반복 함수 활용 팁:**
- `range()`는 값을 미리 만들지 않는 지연 시퀀스(range 객체)를 반환한다 - 큰 범위도 적은 메모리로 처리
- `enumerate()`는 인덱스가 필요한 for 루프에서 매우 유용하다: `for i, val in enumerate(items):`
- `zip()`은 여러 시퀀스를 병렬로 처리할 때 사용한다 - 길이가 다른 경우 가장 짧은 시퀀스에 맞춰진다
- `filter()`와 `map()`은 지연 평가(lazy evaluation) 이터레이터를 반환한다 - 필요할 때만 계산
- `all()`과 `any()`는 빈 시퀀스에 대해 각각 `True`와 `False`를 반환한다

<br/>

---

### **타입/속성 관련**
```python
# 타입 확인
type(123)               # 타입 확인: <class 'int'>
isinstance(123, int)    # 타입 검사: True
isinstance(123, (int, float))  # 여러 타입 중 하나인지: True
issubclass(bool, int)   # 상속 관계 확인: True

# 속성/메서드 확인
dir([])                 # 객체의 속성/메서드 목록
hasattr(obj, 'attr')    # 속성 존재 여부
getattr(obj, 'attr')    # 속성 값 가져오기
setattr(obj, 'attr', value)  # 속성 값 설정
delattr(obj, 'attr')    # 속성 삭제

# 속성 이름/값
vars(obj)               # 객체의 __dict__ 반환
globals()              # 전역 심볼 테이블
locals()               # 지역 심볼 테이블
```

✅ **타입/속성 함수 활용 팁:**
- `isinstance()`는 `type()` 비교보다 상속을 고려하므로 더 안전하다
- `dir()`에 인자 없이 호출하면 현재 범위의 이름 목록을 반환한다
- `getattr()`는 기본값을 지정할 수 있다: `getattr(obj, 'attr', default_value)`
- `vars()`는 네임스페이스 딕셔너리에 직접 접근하므로 디버깅에 유용하다
- `globals()`와 `locals()`는 동적 코드 생성이나 내부 검사에 활용된다

<br/>

---

### **입출력/시스템**
```python
# 입출력
print("Hello")           # 출력
print("A", "B", sep=",") # 구분자 지정: "A,B"
print("End", end="")     # 끝문자 지정 (줄바꿈 방지)
input("입력: ")          # 입력 받기

# 파일
open('file.txt', 'r')    # 파일 열기
with open('file.txt', 'r') as f:  # 컨텍스트 관리자 사용
    data = f.read()

# 시스템
id(obj)                 # 객체의 고유 ID
hash(obj)               # 해시값
help(print)             # 도움말 표시
exit()                  # 프로그램 종료
__import__('math')      # 동적 모듈 임포트

# 메모리 관리
repr(obj)               # 객체의 문자열 표현
format(12.3, '.2f')     # 형식 지정: "12.30"
```

✅ **입출력/시스템 함수 활용 팁:**
- `print()`는 다양한 옵션(`sep`, `end`, `file`)으로 출력 형식을 지정할 수 있다
- 파일을 열 때는 항상 `with` 구문을 사용하여 자동으로 닫히도록 하는 것이 좋다
- `hash()`는 해시 가능한(hashable) 객체에만 쓸 수 있다 - 딕셔너리 키로 사용 가능 여부 확인
- `repr()`은 `eval(repr(obj)) == obj`가 가능한 문자열을 반환하는 것이 이상적이다
- `help()`는 대화형 환경에서 함수나 모듈의 문서를 확인할 때 유용하다

<br/>

---

### **객체 및 클래스 관련**
```python
# 객체 변환 및 검사
ascii('한글')           # ASCII로 표현: '\ud55c\uae00'
ord('A')               # 문자의 유니코드 코드포인트: 65
chr(65)                # 코드포인트에 해당하는 문자: 'A'
callable(func)         # 호출 가능 여부 확인: True/False

# 클래스 관련
@classmethod           # 클래스 메서드 데코레이터
@staticmethod          # 정적 메서드 데코레이터
@property              # 속성 데코레이터
super()                # 부모 클래스 참조
```

✅ **객체/클래스 함수 활용 팁:**
- `ord()`와 `chr()`은 문자와 코드포인트 간 변환에 유용하다
- `callable()`은 함수인지 확인할 때보다 `__call__` 메서드 구현 여부를 확인할 때 더 유용하다
- 데코레이터는 메서드의 동작을 변경하는 강력한 도구이다
- `super()`는 메서드 오버라이딩 시 부모 클래스의 구현을 호출할 때 사용한다

<br/>

---

### **기타 유용한 함수**
```python
# 평가/실행
eval("1 + 2")           # 문자열 수식 계산: 3
exec("x = 1")           # 문자열 코드 실행
compile("x+y", "<string>", "eval")  # 코드 컴파일

# 정렬
sorted([3,1,2])         # 정렬: [1,2,3]
sorted([3,1,2], reverse=True)  # 역순 정렬: [3,2,1]
sorted([(1,'b'), (2,'a')], key=lambda x: x[1])  # 키 기준: [(2,'a'), (1,'b')]

# 진법 변환
bin(42)                 # 2진수: '0b101010'
oct(42)                 # 8진수: '0o52'
hex(42)                 # 16진수: '0x2a'
int('0b101010', 2)      # 2진수 문자열에서 정수로: 42

# 복소수
complex(1, 2)           # 복소수 생성: (1+2j)
abs(3+4j)               # 복소수 절댓값(크기): 5.0

# 이터레이터
iter([1, 2, 3])         # 이터레이터 생성
next(iterator)          # 다음 항목 가져오기
```

✅ **기타 함수 활용 팁:**
- `eval()`과 `exec()`는 사용자 입력으로부터 직접 실행할 경우 보안 위험이 있다
- `sorted()`는 원본을 변경하지 않고 새 리스트를 반환한다 (반면 `list.sort()`는 원본 변경)
- 진법 변환 함수는 접두어(`0b`, `0o`, `0x`)가 포함된 문자열을 반환한다
- `iter()`는 callable과 센티널 값을 받을 수도 있다: `iter(callable, sentinel)`
- `next()`는 기본값을 제공할 수 있다: `next(iterator, default)`

<br/>

---

## **2️⃣ 고급 내장 함수 사용법**

### **객체 상호작용 함수**
```python
# 슬라이싱과 인덱싱
slice(1, 10, 2)         # 슬라이스 객체 생성
array[slice(1, 10, 2)]  # [1:10:2]와 동일

# 비교 함수
cmp_to_key(func)        # 비교 함수를 키 함수로 변환
sorted([3,1,2], key=cmp_to_key(lambda a, b: a - b))

# 함수형 프로그래밍
from functools import partial
add5 = partial(lambda x, y: x + y, 5)  # 부분 적용: add5(3) == 8
```

### **메모리 및 성능 최적화**
```python
# 메모리 뷰
memoryview(bytes(10))   # 메모리 효율적인 바이트 조작

# 객체 크기
import sys
sys.getsizeof([1, 2, 3])  # 객체 메모리 사용량 (바이트)

# 성능 측정
from timeit import timeit
timeit("'-'.join(str(n) for n in range(100))", number=10000)
```

### **내장 함수 조합 사용**
```python
# 데이터 처리 파이프라인
data = [1, -2, 3, -4, 5]
result = sum(map(abs, filter(lambda x: x % 2 == 1, data)))
print(result)  # 홀수 값들의 절댓값 합: 9

# 사전의 키-값 교체
inverted_dict = dict(map(reversed, original_dict.items()))

# 중첩 리스트 평탄화
nested = [[1, 2], [3, 4]]
flattened = list(sum(nested, []))  # [1, 2, 3, 4]
# 더 효율적인 방법 (itertools 사용)
from itertools import chain
flattened = list(chain.from_iterable(nested))
```

✅ **고급 활용 팁:**
- 내장 함수를 조합하면 간결하고 효율적인 코드를 작성할 수 있다
- 하지만 너무 많은 조합은 가독성을 해칠 수 있으므로 적절한 균형이 필요하다
- 메모리나 성능 최적화가 필요한 경우 `memoryview`나 `itertools` 모듈을 고려한다
- 특수 목적의 최적화는 파이썬 내장 함수만으로는 한계가 있어 NumPy 같은 외부 라이브러리가 유용할 수 있다

<br/>

---

## **3️⃣ 파이썬 버전별 추가된 내장 함수**

### **Python 3.x에 추가된 함수**
```python
# Python 3.8+
breakpoint()           # 디버거 진입점
# Python 3.7+
from time import time_ns
time_ns()              # 나노초 단위 시간 측정
# Python 3.5+
from math import isclose
isclose(1.0, 1.0001, rel_tol=1e-3)  # 부동소수점 근사 비교: True
```

✅ **버전별 함수 활용 팁:**
- 최신 파이썬 버전의 내장 함수를 활용하면 코드가 더 간결해질 수 있다
- 하지만 코드의 호환성이 중요하다면 특정 버전에만 있는 함수 사용에 주의해야 한다
- 이전 버전 지원이 필요하면 폴백(fallback) 구현을 고려한다

<br/>

---

## **4️⃣ 고성능 처리를 위한 내장 함수 최적화**

### **효율적인 데이터 처리**
```python
# 큰 파일 효율적으로 읽기
with open('large_file.txt', 'r') as f:
    # 한 번에 모두 읽는 대신 라인 단위로 처리
    for line in f:
        process(line.strip())

# 대용량 리스트 생성 시 리스트 컴프리헨션 활용
squares = [x**2 for x in range(1000)]  # map() 함수보다 빠를 수 있음

# 딕셔너리 컴프리헨션
word_lengths = {word: len(word) for word in words}
```

### **지연 평가(Lazy Evaluation) 활용**
```python
# 불필요한 전체 리스트 생성 방지
def process_large_data():
    data = get_data_source()  # 이터레이터 반환
    filtered = filter(is_valid, data)
    transformed = map(transform, filtered)
    
    # 필요한 부분만 계산(처음 10개만)
    for i, item in enumerate(transformed):
        if i >= 10:
            break
        process_item(item)
```

✅ **성능 최적화 팁:**
- 내장 함수는 C로 구현되어 있어 일반적으로 순수 파이썬 구현보다 빠르다
- `map()`과 `filter()`는 지연 평가를 통해 메모리 효율성을 제공한다
- 큰 데이터셋을 처리할 때는 제너레이터 표현식이나 이터레이터를 활용한다
- 핫스팟(성능 병목)이 있는 코드는 프로파일링 후 최적화한다
- 정말 성능이 중요한 부분은 NumPy, Pandas 같은 최적화된 라이브러리를 고려한다

<br/>

---

## **5️⃣ 커스텀 객체와 내장 함수 통합**

### **매직 메서드로 동작 정의**
```python
class CustomCollection:
    def __init__(self, items):
        self.items = items
    
    def __len__(self):
        return len(self.items)
    
    def __iter__(self):
        return iter(self.items)
    
    def __contains__(self, item):
        return item in self.items
    
    def __bool__(self):
        return bool(self.items)
    
    def __getitem__(self, idx):
        return self.items[idx]

# 내장 함수와 연동
collection = CustomCollection([1, 2, 3])
print(len(collection))  # 3
print(2 in collection)  # True
print(bool(collection)) # True
print(list(collection)) # [1, 2, 3]
```

✅ **커스텀 객체 통합 팁:**
- 자신만의 객체를 만들 때 적절한 매직 메서드를 구현하면 내장 함수와 자연스럽게 동작한다
- `__len__`, `__iter__`, `__contains__` 등은 시퀀스나 컬렉션 동작에 중요하다
- `__bool__`을 구현하면 `if obj:` 같은 불리언 컨텍스트에서 동작을 제어할 수 있다
- `__getitem__`을 구현하면 인덱싱과 슬라이싱을 지원할 수 있다

<br/>

---

## **주요 팁**
✅ **내장 함수 사용 시 주의사항:**
- 형변환 시 예외 처리 필요: 잘못된 입력에 대한 `ValueError` 등 처리
- map/filter는 iterator 반환: 필요 시 `list()` 등으로 구체화 필요
- eval/exec 사용 시 보안 주의: 신뢰할 수 없는 입력에 적용하면 보안 위험
- open 후 close 필수: `with` 구문으로 자동 관리 권장
- dir()로 사용 가능한 메서드 확인: 객체의 가능한 연산 탐색에 유용
- 내장 함수 오버라이딩 주의: 변수명으로 `sum`, `max` 등 사용 시 원본 함수 접근 불가
- 파이썬 버전 호환성 고려: 버전에 따라 사용 가능한 함수 달라짐
- 성능 최적화는 측정 후 진행: 실제 병목 지점 파악 후 최적화

<br/>

---
