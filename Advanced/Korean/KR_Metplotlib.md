# Matplotlib

## 1. 기본 그래프 그리기

```python
import matplotlib.pyplot as plt
import numpy as np

# 기본 선 그래프
x = np.linspace(0, 10, 100)
y = np.sin(x)

plt.figure(figsize=(10, 6))
plt.plot(x, y, 'b-', label='sin(x)')
plt.title('기본 사인 그래프')
plt.xlabel('x 축')
plt.ylabel('y 축')
plt.legend()
plt.grid(True)
plt.show()

# 여러 그래프 그리기
plt.figure(figsize=(12, 4))
plt.subplot(1, 2, 1)
plt.plot(x, np.sin(x), 'r-')
plt.title('사인 함수')

plt.subplot(1, 2, 2)
plt.plot(x, np.cos(x), 'b-')
plt.title('코사인 함수')

plt.tight_layout()
plt.show()
```

## 2. 다양한 그래프 유형

```python
# 산점도
x = np.random.randn(100)
y = np.random.randn(100)

plt.figure(figsize=(10, 6))
plt.scatter(x, y, c='blue', alpha=0.5)
plt.title('산점도')
plt.show()

# 막대 그래프
categories = ['A', 'B', 'C', 'D']
values = [4, 3, 2, 1]

plt.figure(figsize=(8, 6))
plt.bar(categories, values)
plt.title('막대 그래프')
plt.show()

# 파이 차트
sizes = [30, 20, 25, 15, 10]
labels = ['A', 'B', 'C', 'D', 'E']

plt.figure(figsize=(8, 8))
plt.pie(sizes, labels=labels, autopct='%1.1f%%')
plt.title('파이 차트')
plt.show()
```

## 3. 스타일과 색상

```python
# 스타일 설정
plt.style.use('seaborn')

# 색상 맵 사용
x = np.random.randn(1000)
y = np.random.randn(1000)
colors = np.random.rand(1000)

plt.figure(figsize=(10, 6))
plt.scatter(x, y, c=colors, cmap='viridis')
plt.colorbar()
plt.title('컬러맵을 사용한 산점도')
plt.show()

# 커스텀 스타일
plt.figure(figsize=(10, 6))
plt.plot(x, y, 'r--', linewidth=2, markersize=10)
plt.grid(True, linestyle='--', alpha=0.7)
plt.title('커스텀 스타일 그래프', fontsize=15)
plt.show()
```

## 4. 서브플롯과 레이아웃

```python
# 복잡한 서브플롯
fig, axes = plt.subplots(2, 2, figsize=(12, 10))

# 첫 번째 그래프
axes[0, 0].plot(x, np.sin(x))
axes[0, 0].set_title('사인 함수')

# 두 번째 그래프
axes[0, 1].scatter(x[:30], y[:30])
axes[0, 1].set_title('산점도')

# 세 번째 그래프
axes[1, 0].bar(categories, values)
axes[1, 0].set_title('막대 그래프')

# 네 번째 그래프
axes[1, 1].hist(x, bins=30)
axes[1, 1].set_title('히스토그램')

plt.tight_layout()
plt.show()
```

## 5. 고급 기능

```python
# 3D 그래프
from mpl_toolkits.mplot3d import Axes3D

fig = plt.figure(figsize=(10, 7))
ax = fig.add_subplot(111, projection='3d')

# 데이터 생성
x = np.linspace(-5, 5, 100)
y = np.linspace(-5, 5, 100)
X, Y = np.meshgrid(x, y)
Z = np.sin(np.sqrt(X**2 + Y**2))

# 서피스 플롯
surface = ax.plot_surface(X, Y, Z, cmap='viridis')
fig.colorbar(surface)
plt.show()

# 애니메이션
import matplotlib.animation as animation

fig, ax = plt.subplots()
x = np.linspace(0, 2*np.pi, 100)
line, = ax.plot(x, np.sin(x))

def animate(i):
    line.set_ydata(np.sin(x + i/10.0))
    return line,

ani = animation.FuncAnimation(
    fig, animate, interval=20, blit=True, save_count=50)
plt.show()
```

## 6. 실용적인 예제

### 데이터 시각화
```python
import pandas as pd

class DataVisualizer:
    def __init__(self, data):
        self.data = data
    
    def plot_distribution(self, column):
        plt.figure(figsize=(10, 6))
        plt.hist(self.data[column], bins=30, edgecolor='black')
        plt.title(f'{column} 분포')
        plt.xlabel(column)
        plt.ylabel('빈도')
        plt.show()
    
    def plot_correlation_matrix(self):
        corr = self.data.corr()
        plt.figure(figsize=(10, 8))
        plt.imshow(corr, cmap='coolwarm')
        plt.colorbar()
        plt.xticks(range(len(corr.columns)), corr.columns, rotation=45)
        plt.yticks(range(len(corr.columns)), corr.columns)
        plt.title('상관관계 매트릭스')
        plt.tight_layout()
        plt.show()
```

### 시계열 데이터 시각화
```python
def plot_time_series(data, date_column, value_column):
    plt.figure(figsize=(15, 6))
    plt.plot(data[date_column], data[value_column])
    plt.title('시계열 데이터 시각화')
    plt.xlabel('날짜')
    plt.ylabel('값')
    plt.xticks(rotation=45)
    plt.grid(True)
    plt.tight_layout()
    plt.show()

def plot_multiple_series(data, date_column, value_columns):
    plt.figure(figsize=(15, 6))
    for column in value_columns:
        plt.plot(data[date_column], data[column], label=column)
    plt.title('다중 시계열 데이터 비교')
    plt.xlabel('날짜')
    plt.ylabel('값')
    plt.legend()
    plt.xticks(rotation=45)
    plt.grid(True)
    plt.tight_layout()
    plt.show()
```

## 7. 주요 팁
- 그래프 크기 조정
- 레이아웃 최적화
- 스타일 일관성 유지
- 컬러맵 선택
- 가독성 고려
- 저장 포맷 선택
- 메모리 관리
- 인터랙티브 기능 활용
- 레이블링 명확화
- 그리드 활용
