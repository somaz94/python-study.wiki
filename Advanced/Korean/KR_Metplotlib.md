# Python Matplotlib 개념 정리

---

## **1️⃣ 기본 그래프 그리기**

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
```

✅ **특징:**
- 그래프 크기 설정
- 축 레이블 지정
- 범례 추가

<br/>

---

## **2️⃣ 다양한 그래프 유형**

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
```

✅ **특징:**
- 다양한 그래프 유형
- 투명도 조절
- 데이터 시각화

<br/>

---

## **3️⃣ 스타일과 색상**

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
```

✅ **특징:**
- 스타일 테마
- 컬러맵 활용
- 시각적 효과

<br/>

---

## **4️⃣ 서브플롯과 레이아웃**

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

✅ **특징:**
- 다중 그래프
- 레이아웃 조정
- 그래프 배치

<br/>

---

## **5️⃣ 고급 기능**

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
```

✅ **특징:**
- 3D 시각화
- 복잡한 데이터 표현
- 인터랙티브 기능

<br/>

---

## **주요 팁**
✅ **모범 사례:**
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

<br/>

---