# 파이썬 정규표현식

## 1. 기본 패턴
정규표현식의 기본 패턴들입니다.

```python
import re

# 기본 매칭
text = "Hello, World!"
match = re.search(r"World", text)
print(match.group())  # World

# 메타문자 사용
pattern = r"\d+"  # 하나 이상의 숫자
text = "There are 123 apples"
match = re.search(pattern, text)
print(match.group())  # 123
```

## 2. 자주 사용되는 패턴

### 기본 패턴
```python
# \d: 숫자
# \w: 문자 또는 숫자
# \s: 공백문자
# .: 임의의 문자
# ^: 문자열 시작
# $: 문자열 끝

text = "abc123 def456"
numbers = re.findall(r"\d+", text)
print(numbers)  # ['123', '456']
```

### 반복 패턴
```python
# *: 0회 이상
# +: 1회 이상
# ?: 0회 또는 1회
# {n}: n회
# {n,}: n회 이상
# {n,m}: n회 이상 m회 이하

pattern = r"ca{2,4}t"
print(re.match(pattern, "cat"))     # None
print(re.match(pattern, "caat"))    # Match
print(re.match(pattern, "caaat"))   # Match
```

## 3. 그룹과 참조

```python
# 그룹 만들기
pattern = r"(\w+),(\w+)"
text = "Smith,John"
match = re.match(pattern, text)
print(match.group(1))  # Smith
print(match.group(2))  # John

# 이름 있는 그룹
pattern = r"(?P<last>\w+),(?P<first>\w+)"
match = re.match(pattern, text)
print(match.group('last'))   # Smith
print(match.group('first'))  # John
```

## 4. 주요 함수들

```python
# re.match(): 문자열 시작부터 매칭
# re.search(): 문자열 전체에서 첫 매칭
# re.findall(): 모든 매칭을 리스트로
# re.finditer(): 모든 매칭을 이터레이터로
# re.sub(): 패턴 대체

text = "The price is $23.45"

# 패턴 찾기
price = re.search(r"\$(\d+\.\d+)", text)
print(price.group(1))  # 23.45

# 모든 숫자 찾기
numbers = re.findall(r"\d+", text)
print(numbers)  # ['23', '45']

# 패턴 대체
new_text = re.sub(r"\$", "USD ", text)
print(new_text)  # The price is USD 23.45
```

## 5. 실용적인 예제

### 이메일 검증
```python
def is_valid_email(email):
    pattern = r'^[\w\.-]+@[\w\.-]+\.\w+$'
    return bool(re.match(pattern, email))

print(is_valid_email("user@example.com"))  # True
print(is_valid_email("invalid.email"))     # False
```

### 전화번호 형식화
```python
def format_phone(number):
    pattern = r'(\d{3})(\d{4})(\d{4})'
    return re.sub(pattern, r'\1-\2-\3', number)

print(format_phone("01012345678"))  # 010-1234-5678
```

## 주요 팁
- 패턴은 r"" (raw string) 사용
- 복잡한 패턴은 주석 달기
- re.compile()로 패턴 재사용
- 과도하게 복잡한 패턴은 피하기
- 테스트 케이스 작성 권장
