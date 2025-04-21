# Python 날짜와 시간 개념 정리

---

## **1️⃣ datetime 모듈**

가장 일반적으로 사용되는 날짜/시간 처리 모듈입니다.

```python
from datetime import datetime, date, time, timedelta

# 현재 날짜와 시간
now = datetime.now()
print(now)  # 2024-01-20 15:30:00.123456

# 특정 날짜/시간 생성
dt = datetime(2024, 1, 20, 15, 30)
print(dt)  # 2024-01-20 15:30:00

# 날짜 분리
print(dt.year)    # 2024
print(dt.month)   # 1
print(dt.day)     # 20
print(dt.hour)    # 15
print(dt.minute)  # 30
```

✅ **특징:**
- 날짜/시간 생성
- 속성 접근
- 현재 시간 조회

<br/>

---

## **2️⃣ 날짜/시간 연산**

```python
# timedelta 사용
now = datetime.now()
tomorrow = now + timedelta(days=1)
next_week = now + timedelta(weeks=1)
two_hours_later = now + timedelta(hours=2)

# 날짜 차이 계산
date1 = date(2024, 1, 1)
date2 = date(2024, 12, 31)
diff = date2 - date1
print(diff.days)  # 365
```

✅ **특징:**
- 날짜 간 연산
- 시간 간격 계산
- timedelta 활용

<br/>

---

## **3️⃣ 형식화와 파싱**

```python
# 날짜/시간 형식화
now = datetime.now()
formatted = now.strftime("%Y-%m-%d %H:%M:%S")
print(formatted)  # 2024-01-20 15:30:00

# 문자열을 날짜/시간으로 파싱
date_string = "2024-01-20 15:30:00"
parsed = datetime.strptime(date_string, "%Y-%m-%d %H:%M:%S")

# 주요 형식 지정자
# %Y: 연도 (2024)
# %m: 월 (01-12)
# %d: 일 (01-31)
# %H: 시간 (00-23)
# %M: 분 (00-59)
# %S: 초 (00-59)
# %A: 요일 이름
# %B: 월 이름
```

✅ **특징:**
- 다양한 형식 지원
- 문자열 변환
- 유연한 파싱

<br/>

---

## **4️⃣ 시간대 처리**

```python
from datetime import datetime
import pytz

# 시간대 목록
print(pytz.all_timezones)

# 특정 시간대의 현재 시간
seoul_tz = pytz.timezone('Asia/Seoul')
seoul_time = datetime.now(seoul_tz)
print(seoul_time)

# 시간대 변환
utc_time = datetime.now(pytz.UTC)
local_time = utc_time.astimezone(seoul_tz)
```

✅ **특징:**
- 시간대 변환
- UTC 지원
- pytz 활용

<br/>

---

## **5️⃣ 실용적인 예제**

```python
def calculate_age(birthdate):
    today = date.today()
    age = today.year - birthdate.year
    if today.month < birthdate.month or \
       (today.month == birthdate.month and today.day < birthdate.day):
        age -= 1
    return age

birthdate = date(1990, 6, 15)
age = calculate_age(birthdate)
print(f"나이: {age}세")
```

✅ **특징:**
- 나이 계산
- 날짜 비교
- 실제 활용 사례

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- UTC 사용 권장
- ISO 형식 활용
- 시간대 변환 시 pytz 사용
- 날짜 비교는 date 객체 사용
- 시간 측정은 time.perf_counter() 고려

<br/>

---