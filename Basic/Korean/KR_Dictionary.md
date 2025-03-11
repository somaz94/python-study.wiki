### 📌 Python 딕셔너리(Dictionary) 개념 정리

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
```

✅ **주요 메서드:**
- `keys()`: 모든 키를 dict_keys 객체로 반환
- `values()`: 모든 값을 dict_values 객체로 반환
- `items()`: 모든 키-값 쌍을 dict_items 객체로 반환
- `get()`: 키로 값을 안전하게 가져오기
- `clear()`: 모든 항목 삭제
- `update()`: 다른 딕셔너리의 내용을 추가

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
```

✅ **활용 Tip:** 
- 데이터를 구조화할 때 유용
- JSON 형식과 호환성이 좋음
- 키-값 쌍으로 빠른 검색 가능
- 중첩 구조로 복잡한 데이터 표현 가능
