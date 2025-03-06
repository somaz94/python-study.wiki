# Pandas

## 1. Pandas 기초

```python
import pandas as pd
import numpy as np

# DataFrame 생성
df = pd.DataFrame({
    'A': [1, 2, 3, 4, 5],
    'B': ['a', 'b', 'c', 'd', 'e'],
    'C': [1.1, 2.2, 3.3, 4.4, 5.5],
    'D': [True, False, True, True, False]
})

# Series 생성
s = pd.Series([1, 2, 3, 4, 5], index=['a', 'b', 'c', 'd', 'e'])

# CSV 파일 읽기/쓰기
df.to_csv('data.csv', index=False)
df_read = pd.read_csv('data.csv')

# Excel 파일 읽기/쓰기
df.to_excel('data.xlsx', sheet_name='Sheet1')
df_excel = pd.read_excel('data.xlsx')
```

## 2. 데이터 조작

```python
# 데이터 선택
print(df['A'])                # 단일 열 선택
print(df[['A', 'B']])        # 복수 열 선택
print(df.loc[0])             # 단일 행 선택
print(df.iloc[0:2])          # 인덱스로 행 선택

# 데이터 필터링
filtered = df[df['A'] > 3]    # 조건에 따른 필터링
complex_filter = df[(df['A'] > 2) & (df['C'] < 5.0)]

# 새로운 열 추가
df['E'] = df['A'] * 2
df['F'] = df['A'].apply(lambda x: x**2)

# 결측치 처리
df.fillna(0)                  # 결측치를 0으로 채우기
df.dropna()                   # 결측치가 있는 행 제거
```

## 3. 데이터 분석

```python
# 기본 통계
print(df.describe())          # 수치형 열의 기본 통계
print(df['A'].mean())        # 평균
print(df['A'].median())      # 중앙값
print(df['A'].std())         # 표준편차

# 그룹화 연산
grouped = df.groupby('B')
print(grouped['A'].mean())    # B별 A의 평균
print(grouped.agg({
    'A': 'mean',
    'C': ['min', 'max']
}))

# 피벗 테이블
pivot = df.pivot_table(
    values='A',
    index='B',
    columns='D',
    aggfunc='mean'
)
```

## 4. 데이터 정제

```python
# 중복 제거
df.drop_duplicates()

# 데이터 타입 변환
df['A'] = df['A'].astype(float)

# 문자열 처리
df['B'] = df['B'].str.upper()
df['B'] = df['B'].str.strip()

# 시계열 데이터 처리
df['date'] = pd.to_datetime(df['date'])
df.set_index('date', inplace=True)
df.resample('D').mean()      # 일별 평균

# 이상치 처리
def remove_outliers(df, column, n_std):
    mean = df[column].mean()
    std = df[column].std()
    return df[(df[column] >= mean - n_std * std) & 
             (df[column] <= mean + n_std * std)]
```

## 5. 데이터 병합

```python
# 데이터프레임 병합
df1 = pd.DataFrame({'key': ['A', 'B', 'C'], 'value': [1, 2, 3]})
df2 = pd.DataFrame({'key': ['A', 'B', 'D'], 'value2': [4, 5, 6]})

# 다양한 조인 방법
merged = pd.merge(df1, df2, on='key', how='inner')
merged_outer = pd.merge(df1, df2, on='key', how='outer')
merged_left = pd.merge(df1, df2, on='key', how='left')

# 데이터프레임 연결
concatenated = pd.concat([df1, df2], axis=0)  # 수직 연결
concatenated_h = pd.concat([df1, df2], axis=1)  # 수평 연결
```

## 6. 실용적인 예제

### 시계열 데이터 분석
```python
# 시계열 데이터 생성
dates = pd.date_range('2023-01-01', periods=100, freq='D')
ts = pd.Series(np.random.randn(100), index=dates)

# 이동평균 계산
rolling_mean = ts.rolling(window=7).mean()

# 시계열 리샘플링
monthly = ts.resample('M').mean()
weekly = ts.resample('W').sum()

# 시계열 시프트
lagged = ts.shift(1)  # 1일 지연
pct_change = ts.pct_change()  # 변화율
```

### 데이터 전처리 파이프라인
```python
class DataPreprocessor:
    def __init__(self):
        self.data = None
    
    def load_data(self, file_path):
        self.data = pd.read_csv(file_path)
        return self
    
    def clean_data(self):
        # 결측치 처리
        self.data = self.data.fillna(self.data.mean())
        
        # 중복 제거
        self.data = self.data.drop_duplicates()
        
        # 이상치 제거
        numeric_columns = self.data.select_dtypes(include=[np.number]).columns
        for col in numeric_columns:
            self.data = remove_outliers(self.data, col, 3)
        
        return self
    
    def transform_features(self):
        # 범주형 변수 인코딩
        categorical_columns = self.data.select_dtypes(include=['object']).columns
        self.data = pd.get_dummies(self.data, columns=categorical_columns)
        
        # 수치형 변수 정규화
        numeric_columns = self.data.select_dtypes(include=[np.number]).columns
        self.data[numeric_columns] = (self.data[numeric_columns] - 
                                    self.data[numeric_columns].mean()) / \
                                    self.data[numeric_columns].std()
        
        return self
```

## 7. 주요 팁
- 체이닝 연산 활용
- 복사본 vs 뷰 이해
- 인덱싱 최적화
- 메모리 사용량 관리
- 벡터화 연산 활용
- 멀티인덱싱 활용
- 성능 최적화
- 데이터 타입 최적화
- 결측치 처리 전략
- 그룹화 연산 활용
