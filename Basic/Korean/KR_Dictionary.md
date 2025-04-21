# Python 딕셔너리(Dictionary) 개념 정리

---

## **1️⃣ 딕셔너리(Dictionary)란?**

딕셔너리는 키(Key)와 값(Value)의 쌍으로 이루어진 자료형이다. 실생활의 사전과 비슷하게 단어(키)와 그 의미(값)가 연결되어 있는 형태이다.

```python
# 딕셔너리 생성 방법
empty = {}                                    # 빈 딕셔너리
person = {'name': 'John', 'age': 30}          # 기본적인 딕셔너리
scores = dict(math=90, english=85)            # dict() 함수로 생성
mixed = {
    'str': 'hello',                           # 문자열 값
    'list': [1, 2, 3],                        # 리스트 값
    'tuple': (4, 5, 6)                        # 튜플 값
}
```

✅ **Tip:** 
- 키(Key)는 변경 불가능한 자료형만 가능
- 값(Value)은 모든 자료형 가능
- 중괄호 `{}`로 표현

<br/>

---

## **2️⃣ 딕셔너리 수정과 삭제**

```python
# 딕셔너리 수정
person = {'name': 'John', 'age': 30}
person['age'] = 31                    # 값 수정
person['city'] = 'Seoul'              # 새로운 쌍 추가

# 딕셔너리 삭제
del person['age']                     # 특정 키-값 쌍 삭제
person.clear()                        # 모든 항목 삭제
```

✅ **주의사항:** 
- 존재하지 않는 키로 접근하면 KeyError 발생
- 같은 키가 중복되면 마지막 값만 유효
- 키로 리스트는 사용할 수 없음 (튜플은 가능)

<br/>

---

## **3️⃣ 딕셔너리 관련 메서드**

```python
person = {
    'name': 'John',
    'age': 30,
    'city': 'Seoul'
}

# 키 목록 얻기
keys = person.keys()                  # dict_keys 객체 반환
key_list = list(person.keys())        # 리스트로 변환

# 값 목록 얻기
values = person.values()              # dict_values 객체 반환
value_list = list(person.values())    # 리스트로 변환

# 키-값 쌍 얻기
items = person.items()                # dict_items 객체 반환
item_list = list(person.items())      # 리스트로 변환

# 키로 값 얻기
age = person.get('age')               # 키가 있으면 값 반환
age = person.get('height', 0)         # 키가 없으면 기본값 반환

# 키 존재 여부 확인
'name' in person                      # True
'email' in person                     # False

# 항목 추가/수정
person.update({'email': 'john@example.com', 'age': 31})  # 여러 항목 한번에 추가/수정

# 항목 제거
removed_value = person.pop('age')     # 키에 해당하는 항목 제거 후 값 반환
random_item = person.popitem()        # 마지막 항목 제거 후 (키, 값) 튜플 반환

# 딕셔너리 복사
person_copy = person.copy()           # 얕은 복사
```

✅ **주요 메서드:**
- `keys()`: 모든 키를 dict_keys 객체로 반환
- `values()`: 모든 값을 dict_values 객체로 반환
- `items()`: 모든 키-값 쌍을 dict_items 객체로 반환
- `get()`: 키로 값을 안전하게 가져오기
- `clear()`: 모든 항목 삭제
- `update()`: 다른 딕셔너리의 내용을 추가
- `pop()`: 키에 해당하는 항목 제거 후 값 반환
- `popitem()`: 마지막 항목 제거 후 (키, 값) 튜플 반환
- `copy()`: 딕셔너리 얕은 복사

<br/>

---

## **4️⃣ 딕셔너리 활용**

```python
# 중첩 딕셔너리
users = {
    'user1': {
        'name': 'John',
        'age': 30,
        'scores': {'math': 90, 'english': 85}
    },
    'user2': {
        'name': 'Jane',
        'age': 25,
        'scores': {'math': 95, 'english': 90}
    }
}

# 딕셔너리 순회
for key in users:
    print(key, users[key])

for key, value in users.items():
    print(key, value)

# 딕셔너리 병합
dict1 = {'a': 1, 'b': 2}
dict2 = {'c': 3, 'd': 4}
merged = {**dict1, **dict2}          # Python 3.5+

# Python 3.9 이상에서 지원하는 간단한 병합 연산자
# merged = dict1 | dict2              # Python 3.9+
```

✅ **활용 Tip:** 
- 데이터를 구조화할 때 유용
- JSON 형식과 호환성이 좋음
- 키-값 쌍으로 빠른 검색 가능
- 중첩 구조로 복잡한 데이터 표현 가능

<br/>

---

## **5️⃣ 딕셔너리 컴프리헨션**

딕셔너리 컴프리헨션(Dictionary Comprehension)은 리스트 컴프리헨션과 유사하게 간결한 구문으로 딕셔너리를 생성하는 방법이다.

```python
# 기본 형식
squares = {x: x**2 for x in range(6)}
# {0: 0, 1: 1, 2: 4, 3: 9, 4: 16, 5: 25}

# 조건식 추가
even_squares = {x: x**2 for x in range(6) if x % 2 == 0}
# {0: 0, 2: 4, 4: 16}

# 키-값 변환
original = {'a': 1, 'b': 2, 'c': 3}
swapped = {v: k for k, v in original.items()}
# {1: 'a', 2: 'b', 3: 'c'}

# 중첩 루프 사용
matrix = {(i, j): i*j for i in range(3) for j in range(3)}
# {(0, 0): 0, (0, 1): 0, (0, 2): 0, (1, 0): 0, (1, 1): 1, (1, 2): 2, (2, 0): 0, (2, 1): 2, (2, 2): 4}

# if-else 사용
status = {x: 'even' if x % 2 == 0 else 'odd' for x in range(6)}
# {0: 'even', 1: 'odd', 2: 'even', 3: 'odd', 4: 'even', 5: 'odd'}

# 문자열 처리
word = "hello"
char_count = {char: word.count(char) for char in word}
# {'h': 1, 'e': 1, 'l': 2, 'o': 1}
```

✅ **딕셔너리 컴프리헨션 Tip:**
- 가독성을 위해 너무 복잡한 컴프리헨션은 피하는 것이 좋다
- 기존 딕셔너리를 변환하거나 필터링할 때 유용하다
- 조건문을 추가할 때는 if 절을 for 절 뒤에 위치시킨다
- 변환 로직이 복잡할 때는 일반 반복문이 더 명확할 수 있다

<br/>

---

## **6️⃣ 고급 딕셔너리 기능**

### 1. 불변 딕셔너리 (MappingProxyType)

Python 3.3 이상에서는 `types` 모듈의 `MappingProxyType`을 사용하여 읽기 전용 딕셔너리를 생성할 수 있다.

```python
from types import MappingProxyType

original = {'a': 1, 'b': 2}
read_only = MappingProxyType(original)

# 읽기는 가능
print(read_only['a'])  # 1

# 수정 시도는 오류 발생
try:
    read_only['c'] = 3
except TypeError as e:
    print(e)  # 'mappingproxy' object does not support item assignment

# 원본 수정 시 읽기 전용 뷰에도 반영됨
original['a'] = 100
print(read_only['a'])  # 100
```

<br/>

### 2. defaultdict

키가 없을 때 기본값을 제공하는 딕셔너리이다. `collections` 모듈에서 제공한다.

```python
from collections import defaultdict

# 기본값으로 정수 0 사용
int_dict = defaultdict(int)
print(int_dict['non_existent_key'])  # 0

# 기본값으로 리스트 사용
list_dict = defaultdict(list)
list_dict['fruits'].append('apple')
list_dict['fruits'].append('banana')
print(list_dict['fruits'])  # ['apple', 'banana']

# 기본값으로 사용할 함수 정의
def default_factory():
    return 'default value'

custom_dict = defaultdict(default_factory)
print(custom_dict['key'])  # 'default value'

# 단어 빈도수 세기
text = "hello world hello python world python"
word_count = defaultdict(int)
for word in text.split():
    word_count[word] += 1
print(dict(word_count))  # {'hello': 2, 'world': 2, 'python': 2}
```

<br/>

### 3. Counter

요소의 개수를 세는 특화된 딕셔너리이다. 역시 `collections` 모듈에서 제공한다.

```python
from collections import Counter

# 문자열에서 문자 빈도 세기
char_count = Counter("hello world")
print(char_count)  # Counter({'l': 3, 'o': 2, ' ': 1, 'h': 1, 'e': 1, 'w': 1, 'r': 1, 'd': 1})

# 리스트에서 요소 빈도 세기
fruit_basket = ['apple', 'orange', 'apple', 'banana', 'orange', 'apple']
fruit_count = Counter(fruit_basket)
print(fruit_count)  # Counter({'apple': 3, 'orange': 2, 'banana': 1})

# 가장 흔한 요소 찾기
print(fruit_count.most_common(2))  # [('apple', 3), ('orange', 2)]

# 산술 연산
counter1 = Counter(['a', 'b', 'c', 'a'])
counter2 = Counter(['a', 'd', 'e'])
print(counter1 + counter2)  # Counter({'a': 3, 'b': 1, 'c': 1, 'd': 1, 'e': 1})
print(counter1 - counter2)  # Counter({'b': 1, 'c': 1, 'a': 1})
```

<br/>

### 4. OrderedDict

Python 3.7 이전 버전에서 딕셔너리 순서를 보장하기 위해 사용했던 클래스이다. 3.7 이후로는 일반 딕셔너리도 순서가 보장되지만, 추가 기능이 필요할 때 여전히 유용하다.

```python
from collections import OrderedDict

# 순서가 있는 딕셔너리 생성
ordered = OrderedDict([('a', 1), ('b', 2), ('c', 3)])

# 항목 이동
ordered.move_to_end('a')
print(ordered)  # OrderedDict([('b', 2), ('c', 3), ('a', 1)])

# 마지막 항목 제거
last_item = ordered.popitem()
print(last_item)  # ('a', 1)

# 순서 비교
od1 = OrderedDict([('a', 1), ('b', 2)])
od2 = OrderedDict([('b', 2), ('a', 1)])
print(od1 == od2)  # False - 순서가 다름

# 일반 딕셔너리에서는 순서가 중요하지 않음
d1 = {'a': 1, 'b': 2}
d2 = {'b': 2, 'a': 1}
print(d1 == d2)  # True - 순서가 달라도 같음
```

<br/>

---

## **7️⃣ 딕셔너리 복사와 깊은 복사**

```python
import copy

# 얕은 복사
original = {'name': 'John', 'hobbies': ['reading', 'swimming']}
shallow_copy = original.copy()  # 또는 dict(original)

# 내부 가변 객체는 참조 공유
shallow_copy['hobbies'].append('running')
print(original['hobbies'])  # ['reading', 'swimming', 'running'] - 원본도 변경됨

# 깊은 복사
original = {'name': 'John', 'hobbies': ['reading', 'swimming']}
deep_copy = copy.deepcopy(original)

# 내부 가변 객체도 복사
deep_copy['hobbies'].append('running')
print(original['hobbies'])  # ['reading', 'swimming'] - 원본은 변경되지 않음
print(deep_copy['hobbies'])  # ['reading', 'swimming', 'running']
```

✅ **복사 관련 Tip:**
- 딕셔너리가 중첩 구조를 가지지 않으면 `copy()` 메서드로 충분하다
- 내부에 리스트, 딕셔너리 같은 가변 객체를 포함한다면 `copy.deepcopy()` 사용
- 깊은 복사는 모든 중첩 객체를 재귀적으로 복사하기 때문에 성능 비용이 더 높다

<br/>

---

## **8️⃣ 딕셔너리의 성능 특성**

딕셔너리는 해시 테이블로 구현되어 있어 빠른 검색, 삽입, 삭제가 가능하다.

```python
import time
import timeit

# 딕셔너리 vs 리스트 검색 성능 비교
def dict_lookup(dictionary, key):
    return dictionary.get(key)

def list_lookup(item_list, key):
    for k, v in item_list:
        if k == key:
            return v
    return None

# 데이터 준비
size = 10000
dict_data = {str(i): i for i in range(size)}
list_data = [(str(i), i) for i in range(size)]

# 검색 시간 측정
dict_time = timeit.timeit(
    lambda: dict_lookup(dict_data, str(size-1)),
    number=10000
)
list_time = timeit.timeit(
    lambda: list_lookup(list_data, str(size-1)),
    number=10000
)

print(f"딕셔너리 검색 시간: {dict_time:.6f}초")
print(f"리스트 검색 시간: {list_time:.6f}초")
print(f"딕셔너리가 약 {list_time/dict_time:.1f}배 빠름")
```

<br/>

딕셔너리 연산의 시간 복잡도는 다음과 같다:

| 연산 | 평균 시간 복잡도 | 최악 시간 복잡도 |
|-----|------------|------------|
| 키 조회 | O(1) | O(n) |
| 키 삽입 | O(1) | O(n) |
| 키 삭제 | O(1) | O(n) |
| 키 존재 여부 확인 | O(1) | O(n) |
| 모든 항목 순회 | O(n) | O(n) |

✅ **성능 관련 Tip:**
- 딕셔너리는 해시 충돌이 적을 때 가장 효율적이다
- 키로 불변 객체(문자열, 숫자, 튜플)를 사용해야 해시 값이 일관적으로 유지된다
- Python 3.6부터 메모리 사용량이 최적화되어 이전 버전보다 약 20-25% 더 효율적이다
- 많은 데이터를 처리할 때는 제너레이터 표현식을 사용하는 것이 메모리 효율적이다

<br/>

---

## **9️⃣ 실제 활용 예제**

### 1. 데이터 캐싱

```python
def get_user_data(user_id, cache={}):
    if user_id in cache:
        print(f"캐시에서 사용자 {user_id} 정보 가져오기")
        return cache[user_id]
    
    print(f"데이터베이스에서 사용자 {user_id} 정보 가져오기")
    # 여기서는 실제 DB 조회 대신 시뮬레이션
    data = {'id': user_id, 'name': f'User {user_id}', 'age': 20 + (user_id % 10)}
    cache[user_id] = data
    return data

# 첫 번째 호출은 "데이터베이스"에서 가져옴
print(get_user_data(1))
# 두 번째 호출은 캐시에서 가져옴
print(get_user_data(1))
```

<br/>

### 2. 그래프 표현

```python
# 인접 리스트로 그래프 표현
graph = {
    'A': ['B', 'C'],
    'B': ['A', 'D', 'E'],
    'C': ['A', 'F'],
    'D': ['B'],
    'E': ['B', 'F'],
    'F': ['C', 'E']
}

# 깊이 우선 탐색(DFS)
def dfs(graph, start, visited=None):
    if visited is None:
        visited = set()
    visited.add(start)
    print(start, end=' ')
    
    for neighbor in graph[start]:
        if neighbor not in visited:
            dfs(graph, neighbor, visited)
    
    return visited

print("DFS 탐색 결과:", end=' ')
dfs(graph, 'A')  # A B D E F C
```

<br/>

### 3. 빈도수 계산

```python
def word_frequency(text):
    # 문자 단위로 분리하고 소문자로 변환
    words = text.lower().split()
    # 단어 빈도수 계산
    frequency = {}
    for word in words:
        # 구두점 제거
        word = word.strip('.,!?;:()[]{}""\'')
        if word:
            frequency[word] = frequency.get(word, 0) + 1
    return frequency

text = "Python is amazing. Python is a great programming language."
print(word_frequency(text))
# {'python': 2, 'is': 2, 'amazing.': 1, 'a': 1, 'great': 1, 'programming': 1, 'language.': 1}
```

✅ **활용 사례:**
- 메모이제이션(이전 계산 결과 저장)
- 설정/환경 변수 관리
- 객체 속성 저장
- 데이터베이스 레코드 표현
- 그래프, 트리 등 자료구조 구현
- JSON 데이터 처리
- 캐싱 메커니즘
- 상태 관리

<br/>

---
