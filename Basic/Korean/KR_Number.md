# Python 숫자형(Number) 개념 정리

---

## **1️⃣ 숫자형이란?**
숫자형은 숫자 형태로 이루어진 자료형이다. 우리가 흔히 사용하는 123과 같은 정수, 12.34와 같은 실수, 8진수나 16진수가 포함된다.

| 종류 | Python 사용 예 | 설명 |
|------|---------------|------|
| 정수 | 123, -345, 0 | 양의 정수, 음의 정수, 0 (크기 제한 없음) |
| 실수 | 123.45, -1234.5, 3.4e10 | 소수점이 포함된 숫자 |
| 2진수 | 0b1010, 0b111 | 0b 접두어로 시작하는 2진수 |
| 8진수 | 0o34, 0o25 | 0o 접두어로 시작하는 8진수 |
| 16진수 | 0x2A, 0xFF | 0x 접두어로 시작하는 16진수 |
| 복소수 | 3+4j | 실수부와 허수부로 구성된 복소수 |
| 특수값 | float('inf'), float('nan') | 무한대, 숫자가 아닌 값 |

<br/>

---

## **2️⃣ 숫자형은 어떻게 만들고 사용할까?**

### 정수형
정수형(integer)은 말 그대로 정수를 뜻하는 자료형이다. Python3에서는 정수의 크기에 제한이 없다.

```python
a = 123      # 양의 정수
a = -178     # 음의 정수
a = 0        # 0
a = 999999999999999999  # 큰 수도 처리 가능

# 정수의 메모리 사용량 확인
import sys
print(sys.getsizeof(0))            # 일반적으로 24 바이트
print(sys.getsizeof(999999999999)) # 더 큰 숫자는 더 많은 메모리 사용
```

✅ **Tip:**
- Python2에서는 `int`와 `long`이 구분되었지만, Python3에서는 통합됨
- 메모리가 허용하는 한 아무리 큰 정수도 저장할 수 있음
- 큰 정수의 경우 필요에 따라 메모리가 동적으로 할당됨

<br/>

### 실수형
실수형(floating-point)은 소수점이 포함된 숫자를 말한다.

```python
a = 1.2      # 일반적인 실수
a = -3.45    # 음의 실수
a = 0.0      # 0.0

# 컴퓨터식 지수 표현
a = 4.24E10  # 42400000000.0
a = 4.24e-10 # 0.000000000424

# 실수형의 오차
print(0.1 + 0.2 == 0.3)  # False
print(round(0.1 + 0.2, 1) == 0.3)  # True

# 특수한 실수 값
pos_inf = float('inf')   # 양의 무한대
neg_inf = float('-inf')  # 음의 무한대
not_a_num = float('nan') # NaN (Not a Number)

print(1 < pos_inf)       # True - 모든 숫자는 무한대보다 작다
print(neg_inf < -999999) # True - 음의 무한대는 모든 수보다 작다
print(not_a_num == not_a_num) # False - NaN은 자기 자신과도 같지 않다

# NaN 확인
import math
print(math.isnan(not_a_num))  # True
print(math.isinf(pos_inf))    # True
```

✅ **Tip:**
- 실수형은 부동소수점 방식을 사용하므로 계산 시 오차가 발생할 수 있음
- 정확한 계산이 필요할 때는 `decimal` 모듈 사용 권장
- 부동소수점 숫자는 IEEE 754 표준을 따르며, 특수값(inf, nan)도 표현 가능

<br/>

### 2진수, 8진수, 16진수
```python
# 2진수 (0b로 시작)
a = 0b1010   # 10
a = 0b1111   # 15

# 8진수 (0o로 시작)
a = 0o177    # 127 (1*8^2 + 7*8^1 + 7*8^0 = 127)

# 16진수 (0x로 시작)
a = 0x8ff    # 2303
b = 0xABC    # 2748 (A:10, B:11, C:12)

# 진수 변환 함수
print(bin(42))    # '0b101010' (2진수)
print(oct(42))    # '0o52' (8진수)
print(hex(42))    # '0x2a' (16진수)

# 다양한 진법으로 정수 생성
print(int('101010', 2))   # 42 (2진수 문자열을 10진수로)
print(int('52', 8))       # 42 (8진수 문자열을 10진수로)
print(int('2a', 16))      # 42 (16진수 문자열을 10진수로)
print(int('42', 10))      # 42 (10진수 문자열을 10진수로)

# 서식화된 출력 (접두어 없이)
print(format(42, 'b'))    # '101010' (접두어 없는 2진수)
print(format(42, 'o'))    # '52' (접두어 없는 8진수)
print(format(42, 'x'))    # '2a' (접두어 없는 16진수)
print(format(42, 'X'))    # '2A' (대문자 16진수)
```

<br/>

### 복소수
```python
a = 3 + 4j      # 실수부 3, 허수부 4인 복소수
b = complex(3, 4)  # 위와 동일

print(a.real)    # 3.0 (실수부)
print(a.imag)    # 4.0 (허수부)
print(abs(a))    # 5.0 (복소수의 크기)
print(a.conjugate())  # (3-4j) (켤레 복소수)

# 복소수 연산
c = 1 + 2j
d = 2 + 3j
print(c + d)     # (3+5j)
print(c * d)     # (-4+7j)
print(c / d)     # (0.46153846153846156+0.07692307692307693j)
```

<br/>

---

## **3️⃣ 숫자형을 활용하기 위한 연산자**

### 사칙 연산
```python
a = 3
b = 4

print(a + b)  # 7  (덧셈)
print(a - b)  # -1 (뺄셈)
print(a * b)  # 12 (곱셈)
print(a / b)  # 0.75 (나눗셈)

# 여러 연산자 함께 사용
result = (a + b) * 3 - 2  # 연산자 우선순위 적용
```

### x의 y제곱을 나타내는 ** 연산자
```python
a = 3
b = 4
print(a ** b)  # 81 (3의 4제곱)
print(2 ** 3)  # 8 (2의 3제곱)
print(9 ** 0.5)  # 3.0 (제곱근)
```

### 나눗셈 관련 연산자
```python
print(7 % 3)   # 1 (나머지)
print(3 % 7)   # 3 (나머지)
print(7 / 4)   # 1.75 (일반 나눗셈)
print(7 // 4)  # 1 (몫)
print(-7 // 4) # -2 (음수 나눗셈의 몫)
```

### 비트 연산자
```python
a = 60      # 0b111100
b = 13      # 0b1101

# 비트 AND 연산
print(a & b)   # 12 (0b1100)

# 비트 OR 연산
print(a | b)   # 61 (0b111101)

# 비트 XOR 연산
print(a ^ b)   # 49 (0b110001)

# 비트 NOT 연산
print(~a)      # -61

# 비트 시프트 연산
print(a << 2)  # 240 (0b11110000) - 왼쪽으로 2비트 이동
print(a >> 2)  # 15 (0b1111) - 오른쪽으로 2비트 이동

# 비트 연산 활용
def is_even(num):
    return num & 1 == 0  # 비트 AND 연산으로 홀짝 판단

print(is_even(42))  # True
print(is_even(43))  # False
```

<br/>

---

## **4️⃣ 복합 연산자**
복합 연산자는 산술 연산자와 대입 연산자(=)를 합쳐 놓은 것이다.

```python
a = 1

# 기본적인 증가
a = a + 1     # 2

# 복합 연산자 사용
a += 1        # a = a + 1 과 동일
a -= 1        # a = a - 1 과 동일
a *= 2        # a = a * 2 와 동일
a /= 2        # a = a / 2 와 동일
a //= 2       # a = a // 2 와 동일
a %= 2        # a = a % 2 와 동일
a **= 2       # a = a ** 2 와 동일

# 비트 연산 복합 연산자
a &= b        # a = a & b 와 동일
a |= b        # a = a | b 와 동일
a ^= b        # a = a ^ b 와 동일
a <<= 2       # a = a << 2 와 동일
a >>= 2       # a = a >> 2 와 동일
```

<br/>

---

## **5️⃣ 유용한 내장 함수**

```python
# 절대값
print(abs(-3))      # 3

# 반올림, 올림, 내림
print(round(3.14))  # 3
print(round(3.14, 1))  # 3.1
import math
print(math.ceil(3.14))   # 4 (올림)
print(math.floor(3.14))  # 3 (내림)
print(math.trunc(3.14))  # 3 (소수점 버림)

# 최대값, 최소값
print(max(1, 2, 3))  # 3
print(min(1, 2, 3))  # 1

# 합계, 곱
print(sum([1, 2, 3]))  # 6
import math
print(math.prod([1, 2, 3, 4]))  # 24 (Python 3.8 이상)

# 거듭제곱
print(pow(2, 3))     # 8 (2의 3제곱)
print(pow(2, 3, 5))  # 3 (2의 3제곱을 5로 나눈 나머지)
```

✅ **Tip:**
- 수학 관련 고급 함수는 `math` 모듈 사용
- 정밀한 십진 연산이 필요할 때는 `decimal` 모듈 사용
- 복잡한 수학 계산은 `numpy` 라이브러리 권장

<br/>

---

## **6️⃣ 정밀한 수치 계산**

### decimal 모듈의 Decimal
`decimal` 모듈은 부동소수점 오차 없이 정확한 십진 연산을 제공한다.

```python
from decimal import Decimal, getcontext

# 일반 부동소수점 계산 (오차 발생)
print(0.1 + 0.2)  # 0.30000000000000004

# Decimal 사용 (정확한 계산)
print(Decimal('0.1') + Decimal('0.2'))  # 0.3

# 정밀도 설정
getcontext().prec = 28  # 28자리 정밀도
print(Decimal(1) / Decimal(7))  # 0.1428571428571428571428571429

# 반올림 모드 설정
getcontext().rounding = 'ROUND_HALF_UP'
print(Decimal('1.5').quantize(Decimal('1')))  # 2

# 금융 계산
price = Decimal('19.99')
tax_rate = Decimal('0.075')
tax = price * tax_rate
total = price + tax
print(f"세금: {tax}, 총액: {total}")  # 정확한 금융 계산
```

<br/>

### fractions 모듈의 Fraction
`fractions` 모듈은 분수 연산을 지원한다.

```python
from fractions import Fraction

# 분수 생성
f1 = Fraction(1, 3)  # 1/3
f2 = Fraction('2.5')  # 5/2
f3 = Fraction('0.25')  # 1/4

print(f1)  # 1/3
print(f2)  # 5/2
print(f3)  # 1/4

# 분수 연산
print(f1 + f2)  # 17/6
print(f1 * f3)  # 1/12
print(f2 / f3)  # 10

# 분자, 분모 접근
print(f1.numerator)    # 1 (분자)
print(f1.denominator)  # 3 (분모)

# 실수 변환
print(float(f1))  # 0.3333333333333333
```

<br/>

---

## **7️⃣ 수학 라이브러리**

### math 모듈
`math` 모듈은 기본적인 수학 함수들을 제공한다.

```python
import math

# 상수
print(math.pi)     # 3.141592653589793 (파이)
print(math.e)      # 2.718281828459045 (자연 상수)
print(math.inf)    # 무한대
print(math.nan)    # Not a Number

# 삼각함수 (라디안 단위)
print(math.sin(math.pi/2))  # 1.0
print(math.cos(math.pi))    # -1.0
print(math.tan(math.pi/4))  # 0.9999999999999999

# 각도 변환
print(math.degrees(math.pi))  # 180.0 (라디안 -> 각도)
print(math.radians(180))      # 3.141592653589793 (각도 -> 라디안)

# 로그 함수
print(math.log(10))      # 2.302585092994046 (자연 로그)
print(math.log10(100))   # 2.0 (밑이 10인 로그)
print(math.log2(8))      # 3.0 (밑이 2인 로그)
print(math.exp(2))       # 7.38905609893065 (e^2)

# 제곱근과 지수
print(math.sqrt(16))     # 4.0 (제곱근)
print(math.pow(2, 3))    # 8.0 (거듭제곱)

# 기타 함수
print(math.factorial(5))  # 120 (팩토리얼)
print(math.gcd(12, 18))   # 6 (최대공약수)
print(math.isclose(0.1 + 0.2, 0.3, rel_tol=1e-9))  # False
```

<br/>

### numpy 라이브러리
`numpy`는 수치 계산을 위한 강력한 라이브러리다. (별도 설치 필요: `pip install numpy`)

```python
import numpy as np

# 배열 생성
arr = np.array([1, 2, 3, 4, 5])
print(arr)  # [1 2 3 4 5]

# 벡터화 연산
print(arr * 2)       # [2 4 6 8 10]
print(arr ** 2)      # [1 4 9 16 25]
print(np.sqrt(arr))  # [1. 1.41421356 1.73205081 2. 2.23606798]

# 통계 함수
print(np.mean(arr))   # 3.0 (평균)
print(np.median(arr)) # 3.0 (중앙값)
print(np.std(arr))    # 1.4142135623730951 (표준편차)

# 선형대수
matrix = np.array([[1, 2], [3, 4]])
print(np.linalg.det(matrix))  # -2.0 (행렬식)
print(np.linalg.inv(matrix))  # [[-2.   1. ] [ 1.5 -0.5]] (역행렬)

# 삼각함수 (벡터화)
angles = np.array([0, np.pi/4, np.pi/2])
print(np.sin(angles))  # [0.         0.70710678 1.        ]

# 난수 생성
print(np.random.rand(3))     # 3개의 0~1 사이 균등분포 난수
print(np.random.randn(3))    # 3개의 표준정규분포 난수
print(np.random.randint(1, 10, 5))  # 1~9 사이 5개 정수 난수
```

<br/>

---

## **8️⃣ 컴퓨터에서의 숫자 표현**

### 부동소수점과 이진 표현

```python
# IEEE 754 부동소수점 표현 이해하기
import struct

def float_to_bin(num):
    """float 값을 이진 표현으로 변환"""
    # IEEE 754 표준에 따라 float를 비트 패턴으로 변환
    bits = struct.unpack('!I', struct.pack('!f', num))[0]
    return bin(bits)[2:].zfill(32)

# 0.1의 이진 표현
print(float_to_bin(0.1))  # IEEE 754 부동소수점 이진 표현
print(0.1.hex())  # 0x1.999999999999ap-4 (16진수 표현)

# 부동소수점 정밀도 확인
print(sys.float_info.dig)  # 일반적으로 15 (10진 정밀도)
print(sys.float_info.epsilon)  # 2.220446049250313e-16 (기계 엡실론)

# 정수 표현 범위
print(sys.maxsize)  # 일반적으로 9223372036854775807 (64비트 시스템)
```

✅ **숫자형의 메모리 관련 특징:**
- 정수: Python은 임의 정밀도 정수를 사용하여 메모리가 허용하는 한 큰 정수 처리 가능
- 실수: IEEE 754 배정밀도 부동소수점 사용 (일반적으로 64비트)
- 실수 표현의 한계로 인해 정밀한 계산에는 `decimal` 모듈 사용 권장
- 복소수는 실수부와 허수부에 각각 부동소수점 사용

<br/>

---