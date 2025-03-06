# NumPy

## 1. NumPy 기초

```python
import numpy as np

# 배열 생성
arr1 = np.array([1, 2, 3, 4, 5])
arr2 = np.zeros((3, 3))  # 3x3 영행렬
arr3 = np.ones((2, 4))   # 2x4 1행렬
arr4 = np.arange(0, 10, 2)  # 0부터 10까지 2간격
arr5 = np.linspace(0, 1, 5)  # 0부터 1까지 5개 균등 분할

# 배열 형태 조작
matrix = np.array([[1, 2, 3], [4, 5, 6]])
reshaped = matrix.reshape(3, 2)  # 형태 변경
flattened = matrix.flatten()     # 1차원으로 평탄화

# 기본 연산
arr = np.array([1, 2, 3])
print(arr * 2)        # 모든 원소 2배
print(arr + 5)        # 모든 원소에 5 더하기
print(np.sqrt(arr))   # 제곱근
print(np.exp(arr))    # 지수함수
```

## 2. 행렬 연산

```python
# 행렬 생성
A = np.array([[1, 2], [3, 4]])
B = np.array([[5, 6], [7, 8]])

# 기본 행렬 연산
print(A + B)          # 행렬 덧셈
print(A - B)          # 행렬 뺄셈
print(A.dot(B))       # 행렬 곱셈
print(np.multiply(A, B))  # 요소별 곱셈

# 선형대수 연산
print(np.linalg.inv(A))    # 역행렬
print(np.linalg.det(A))    # 행렬식
eigenvals, eigenvecs = np.linalg.eig(A)  # 고유값과 고유벡터
```

## 3. 인덱싱과 슬라이싱

```python
# 다차원 배열 생성
arr = np.array([[1, 2, 3, 4],
                [5, 6, 7, 8],
                [9, 10, 11, 12]])

# 인덱싱
print(arr[0, 0])     # 첫 번째 원소
print(arr[1, 2])     # 2행 3열 원소

# 슬라이싱
print(arr[:2])       # 처음 두 행
print(arr[:, 1:3])   # 모든 행의 2~3열
print(arr[1:, :2])   # 2행부터의 처음 두 열

# 불리언 인덱싱
mask = arr > 5
print(arr[mask])     # 5보다 큰 원소들
```

## 4. 통계와 집계

```python
arr = np.array([[1, 2, 3],
                [4, 5, 6],
                [7, 8, 9]])

# 기본 통계
print(np.mean(arr))        # 평균
print(np.median(arr))      # 중앙값
print(np.std(arr))         # 표준편차
print(np.var(arr))         # 분산

# 축별 연산
print(np.sum(arr, axis=0))  # 열별 합
print(np.mean(arr, axis=1)) # 행별 평균

# 최대/최소
print(np.max(arr))         # 최대값
print(np.min(arr))         # 최소값
print(np.argmax(arr))      # 최대값 인덱스
```

## 5. 브로드캐스팅

```python
# 브로드캐스팅 예제
arr = np.array([[1, 2, 3],
                [4, 5, 6]])
                
# 스칼라 연산
print(arr + 2)        # 모든 원소에 2 더하기

# 벡터와 행렬 연산
vec = np.array([1, 0, 1])
print(arr + vec)      # 각 행에 벡터 더하기

# 차원 다른 배열 연산
a = np.array([[1], [2], [3]])
b = np.array([4, 5, 6])
print(a + b)          # 브로드캐스팅으로 확장
```

## 6. 실용적인 예제

### 데이터 처리
```python
# 시계열 데이터 생성
dates = np.arange('2023-01', '2024-01', dtype='datetime64[M]')
values = np.random.randn(12)

# 이동 평균 계산
def moving_average(data, window):
    weights = np.ones(window) / window
    return np.convolve(data, weights, mode='valid')

ma = moving_average(values, 3)

# 데이터 정규화
def normalize(data):
    return (data - np.mean(data)) / np.std(data)

normalized = normalize(values)
```

### 이미지 처리
```python
# 이미지 처리 예제
def process_image(image):
    # 그레이스케일 변환
    if len(image.shape) == 3:
        gray = np.mean(image, axis=2)
    else:
        gray = image
    
    # 노이즈 제거 (가우시안 필터)
    kernel = np.ones((3,3)) / 9
    filtered = np.correlate(gray, kernel, mode='same')
    
    # 이미지 정규화
    normalized = (filtered - filtered.min()) / (filtered.max() - filtered.min())
    
    return normalized

# 예시 이미지 생성 및 처리
sample_image = np.random.rand(100, 100, 3)
processed = process_image(sample_image)
```

## 7. 주요 팁
- 벡터화 연산 활용
- 메모리 효율성 고려
- 브로드캐스팅 이해
- 축(axis) 개념 숙지
- 데이터 타입 최적화
- 뷰와 복사 구분
- 인덱싱 최적화
- 선형대수 활용
- 난수 생성 제어
- 성능 모니터링
