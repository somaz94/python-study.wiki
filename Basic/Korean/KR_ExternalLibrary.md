# 파이썬 외부 라이브러리

## 1. pip 패키지 관리자

pip은 파이썬 패키지를 설치/관리하는 도구입니다.

### 기본 사용법
```bash
# 패키지 설치
pip install package_name

# 특정 버전 설치
pip install package_name==1.0.4

# 패키지 제거
pip install uninstall package_name

# 패키지 업그레이드
pip install --upgrade package_name

# 설치된 패키지 목록
pip list
```

## 2. 유용한 외부 라이브러리

### Faker - 테스트 데이터 생성
```python
from faker import Faker

# 한국어 데이터 생성기 생성
fake = Faker('ko_KR')

# 가짜 데이터 생성
name = fake.name()           # 이름
address = fake.address()     # 주소
email = fake.email()        # 이메일
phone = fake.phone_number() # 전화번호

# 여러 데이터 한번에 생성
test_data = [(fake.name(), fake.address()) 
             for _ in range(30)]
```

### SymPy - 수학 기호 연산
```python
import sympy
from fractions import Fraction

# 방정식 풀기
x = sympy.symbols("x")
eq = sympy.Eq(x**2, 1)  # x² = 1
result = sympy.solve(eq) # [-1, 1]

# 연립방정식
x, y = sympy.symbols('x y')
eq1 = sympy.Eq(x + y, 10)  # x + y = 10
eq2 = sympy.Eq(x - y, 4)   # x - y = 4
result = sympy.solve([eq1, eq2])
```

## 주요 팁
- pip 설치 전 가상환경 사용 권장
- requirements.txt로 의존성 관리
- Faker 사용시 seed 설정으로 재현 가능한 데이터 생성
- SymPy 사용시 Fraction으로 정확한 분수 계산
