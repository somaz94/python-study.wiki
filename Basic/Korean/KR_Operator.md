# 파이썬 연산자

## 1. 산술 연산자
기본적인 수학 연산을 수행합니다.

```python
# 기본 산술 연산자
x = 10
y = 3

print(x + y)    # 13  (덧셈)
print(x - y)    # 7   (뺄셈)
print(x * y)    # 30  (곱셈)
print(x / y)    # 3.333... (나눗셈)
print(x // y)   # 3   (몫)
print(x % y)    # 1   (나머지)
print(x ** y)   # 1000 (거듭제곱)
```

## 2. 비교 연산자
두 값을 비교하여 True/False를 반환합니다.

```python
x = 5
y = 3

print(x == y)   # False (같음)
print(x != y)   # True  (다름)
print(x > y)    # True  (크다)
print(x < y)    # False (작다)
print(x >= y)   # True  (크거나 같다)
print(x <= y)   # False (작거나 같다)
```

## 3. 논리 연산자
불리언 값들을 조합합니다.

```python
x = True
y = False

print(x and y)  # False (논리곱)
print(x or y)   # True  (논리합)
print(not x)    # False (논리부정)
```

## 4. 할당 연산자
변수에 값을 할당합니다.

```python
x = 10          # 기본 할당
x += 5          # x = x + 5
x -= 3          # x = x - 3
x *= 2          # x = x * 2
x /= 4          # x = x / 4
x //= 2         # x = x // 2
x %= 3          # x = x % 3
x **= 2         # x = x ** 2
```

## 5. 비트 연산자
비트 단위의 연산을 수행합니다.

```python
x = 60  # 0011 1100
y = 13  # 0000 1101

print(x & y)    # 12  (AND)
print(x | y)    # 61  (OR)
print(x ^ y)    # 49  (XOR)
print(~x)       # -61 (NOT)
print(x << 2)   # 240 (왼쪽 시프트)
print(x >> 2)   # 15  (오른쪽 시프트)
```

## 6. 멤버십 연산자
시퀀스 내의 포함 여부를 확인합니다.

```python
lst = [1, 2, 3, 4, 5]

print(3 in lst)     # True
print(6 not in lst) # True
```

## 7. 연산자 우선순위
1. **  (거듭제곱)
2. +x, -x  (단항 연산자)
3. *, /, //, %  (곱셈, 나눗셈)
4. +, -  (덧셈, 뺄셈)
5. 비교 연산자
6. not
7. and
8. or
