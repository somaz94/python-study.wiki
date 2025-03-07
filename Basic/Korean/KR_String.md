### 📌 Python 문자열(String) 개념 정리

---

## **1️⃣ 문자열이란?**
문자열(String)은 연속된 문자들의 나열을 말한다. 파이썬에서는 작은따옴표(')나 큰따옴표(")로 둘러싸인 문자들의 집합을 의미한다.

```python
"Life is too short, You need Python"
"a"
"123"  # 숫자도 따옴표로 둘러싸이면 문자열
```

---

## **2️⃣ 문자열 만드는 방법**

### 1. 따옴표로 둘러싸기
```python
# 1. 큰따옴표
str1 = "Hello World"

# 2. 작은따옴표
str2 = 'Python is fun'

# 3. 큰따옴표 3개
str3 = """Life is too short,
You need python"""

# 4. 작은따옴표 3개
str4 = '''Life is too short,
You need python'''
```

### 2. 따옴표 포함하기
```python
# 1. 작은따옴표 포함하기
food = "Python's favorite food is perl"

# 2. 큰따옴표 포함하기
say = '"Python is very easy." he says.'

# 3. 역슬래시를 사용하여 포함하기
food = 'Python\'s favorite food is perl'
say = "\"Python is very easy.\" he says."
```

✅ **Tip:**
- 문자열 안에 작은따옴표가 있다면 큰따옴표로 둘러싸기
- 문자열 안에 큰따옴표가 있다면 작은따옴표로 둘러싸기
- 역슬래시(`\`)를 사용하면 따옴표를 문자 그대로 표현 가능

### 3. 여러 줄인 문자열 만들기
```python
# 1. 이스케이프 코드 사용
multiline = "Life is too short\nYou need python"

# 2. 따옴표 3개 사용
multiline = """
Life is too short
You need python
"""
```

---

## **3️⃣ 이스케이프 코드**

| 코드 | 설명 |
|------|------|
| `\n` | 줄바꿈 |
| `\t` | 탭 |
| `\\` | 문자 `\` |
| `\'` | 작은따옴표 |
| `\"` | 큰따옴표 |
| `\r` | 캐리지 리턴 |
| `\f` | 폼 피드 |
| `\a` | 벨 소리 |
| `\b` | 백스페이스 |
| `\000` | 널문자 |

✅ **Tip:**
- 가장 많이 사용되는 것은 `\n`, `\t`, `\\`, `\'`, `\"`
- 문자열 내에서 특수한 기능을 하는 문자들을 표현할 때 사용

## **4️⃣ 문자열 연산**

### 1. 문자열 더하기 (연결)
```python
head = "Python"
tail = " is fun!"
head + tail    # 'Python is fun!'
```

### 2. 문자열 곱하기 (반복)
```python
a = "python"
a * 2          # 'pythonpython'

# 응용
print("=" * 50) # 50개의 등호를 출력
print("My Program")
```

### 3. 문자열 길이 구하기
```python
a = "Life is too short"
len(a)         # 17 - 문자열의 길이를 반환
```

---

## **5️⃣ 문자열 인덱싱과 슬라이싱**

### 1. 문자열 인덱싱
```python
a = "Life is too short, You need Python"
a[3]     # 'e' (왼쪽에서 4번째 문자)
a[-1]    # 'n' (오른쪽에서 첫 번째 문자)
```

✅ **Tip:**
- 인덱스는 0부터 시작
- 음수 인덱스는 뒤에서부터 접근 (-1부터 시작)

### 2. 문자열 슬라이싱
```python
a = "Life is too short, You need Python"
a[0:4]   # 'Life' - 0번째부터 4번째 글자 직전까지
a[19:]   # 'You need Python' - 19번째부터 끝까지
a[:17]   # 'Life is too short' - 처음부터 17번째 글자 직전까지
a[:]     # 전체 문자열
a[19:-7] # 'You need' - 19번째부터 끝에서 7번째 글자 직전까지
```

✅ **Tip:**
- `a[시작:끝]` 형식으로 사용
- 끝 번호는 포함되지 않음
- 시작 번호 생략 시 처음부터
- 끝 번호 생략 시 끝까지

---

## **6️⃣ 문자열 포맷팅**
| 지정자 | 설명 | 예시 |
|--------|------|------|
| %d | 정수(decimal) | `print("%d" % 10) → "10"` |
| %f | 실수(float) | `print("%.2f" % 3.14) → "3.14"` |
| %s | 문자열(string) | `print("%s" % "hello") → "hello"` |
| %r | repr() 결과 | `print("%r" % "hello") → "'hello'"` |
| %c | 문자 하나 | `print("%c" % 'A') → "A"` |
| %% | % 문자 자체 | `print("%%") → "%"` |


### 1. % 연산자 사용
```python
# 숫자 대입
"I eat %d apples." % 3 # 'I eat 3 apples.'

# 문자열 대입
"I eat %s apples." % "five" # 'I eat five apples.'

# 여러 값 대입
number = 10
day = "three"
"I ate %d apples. so I was sick for %s days." % (number, day) # 'I ate 10 apples. so I was sick for three days.'
```

### 2. format() 메서드 사용
```python
# 기본 사용
"I eat {0} apples".format(3) # 'I eat 3 apples'

# 이름으로 넣기
"I ate {number} apples. so I was sick for {day} days.".format(number=10, day=3) # 'I ate 10 apples. so I was sick for three days.'

# 정렬
"{0:<10}".format("hi")  # 왼쪽 정렬
"{0:>10}".format("hi")  # 오른쪽 정렬
"{0:^10}".format("hi")  # 가운데 정렬
```

### 3. f-문자열 사용 (Python 3.6+)
```python
name = '홍길동'
age = 30
f'나의 이름은 {name}입니다. 나이는 {age}입니다.' # '나의 이름은 홍길동입니다. 나이는 30입니다.'

# 표현식 사용
age = 30
f'나는 내년이면 {age+1}살이 된다.' # '나는 내년이면 31살이 된다.'

# 정렬
f'{"hi":<10}'  # 왼쪽 정렬
f'{"hi":>10}'  # 오른쪽 정렬
f'{"hi":^10}'  # 가운데 정렬
```

✅ **Tip:**
- Python 3.6 이상에서는 f-문자열 방식을 권장
- f-문자열은 변수를 직접 참조할 수 있어 가독성이 좋음
- 표현식도 사용 가능

## **7️⃣ 문자열 관련 함수들**

### 1. 문자 개수 세기 (count)
```python
a = "hobby"
a.count('b')  # 2 - 문자열 내 'b'의 개수 반환
```

### 2. 위치 찾기 (find, index)
```python
a = "Python is the best choice"
a.find('b')    # 14 - 'b'의 위치 반환, 없으면 -1 반환
a.index('b')   # 14 - 'b'의 위치 반환, 없으면 오류 발생
```

### 3. 문자열 삽입 (join)
```python
",".join('abcd')                    # 'a,b,c,d'
",".join(['a', 'b', 'c', 'd'])     # 'a,b,c,d'
```

### 4. 대소문자 변환
```python
a = "hi"
a.upper()      # 'HI' - 대문자로 변환
a.lower()      # 'hi' - 소문자로 변환
```

### 5. 공백 제거
```python
a = " hi "
a.lstrip()     # 'hi ' - 왼쪽 공백 제거
a.rstrip()     # ' hi' - 오른쪽 공백 제거
a.strip()      # 'hi' - 양쪽 공백 제거
```

### 6. 문자열 바꾸기 (replace)
```python
a = "Life is too short"
a.replace("Life", "Your leg")  # 'Your leg is too short'
```

### 7. 문자열 나누기 (split)
```python
a = "Life is too short"
a.split()        # ['Life', 'is', 'too', 'short']

b = "a:b:c:d"
b.split(':')     # ['a', 'b', 'c', 'd']
```

✅ **주의사항:**
- 문자열은 immutable(변경 불가능한) 자료형
- 문자열 함수들은 원본을 변경하지 않고 새로운 문자열을 반환
- 원본 변경을 위해서는 반환값을 다시 변수에 할당해야 함

```python
# 잘못된 사용
a = "hi"
a.upper()      # a는 여전히 "hi"

# 올바른 사용
a = "hi"
a = a.upper()  # a는 이제 "HI"
```

✅ **자주 사용되는 함수 정리:**
1. `count()`: 특정 문자의 개수 세기
2. `find()/index()`: 위치 찾기
3. `join()`: 문자열 삽입
4. `upper()/lower()`: 대소문자 변환
5. `strip()`: 공백 제거
6. `replace()`: 문자열 치환
7. `split()`: 문자열 분리