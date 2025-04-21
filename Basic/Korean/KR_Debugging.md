# Python 디버깅 개념 정리

---

## **1️⃣ print 디버깅**

가장 기본적인 디버깅 방법입니다.

```python
def calculate_total(items):
    total = 0
    for item in items:
        print(f"현재 아이템: {item}")  # 디버깅용 출력
        total += item
        print(f"현재 합계: {total}")   # 디버깅용 출력
    return total

# 실행
items = [1, 2, 3, 4, 5]
result = calculate_total(items)
print(f"최종 결과: {result}")
```

✅ **특징:**
- 간단한 구현
- 즉각적인 확인
- 코드 흐름 추적

---

## **2️⃣ pdb 사용하기**

```python
import pdb

def complex_function(data):
    result = []
    for item in data:
        # 브레이크포인트 설정
        pdb.set_trace()
        processed = item * 2
        result.append(processed)
    return result

# pdb 명령어
"""
n(next): 다음 줄 실행
s(step): 함수 내부로 들어가기
c(continue): 다음 브레이크포인트까지 실행
p variable: 변수 출력
l(list): 현재 위치 주변 코드 출력
w(where): 콜스택 출력
q(quit): 디버거 종료
"""
```

✅ **특징:**
- 대화형 디버깅
- 상태 검사
- 단계별 실행

---

## **3️⃣ IDE 디버거 사용**

```python
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age
    
    def get_info(self):
        # IDE에서 브레이크포인트 설정
        info = f"이름: {self.name}, 나이: {self.age}"
        processed_info = self.process_info(info)
        return processed_info
    
    def process_info(self, info):
        # 여기서도 브레이크포인트 설정 가능
        return info.upper()
```

✅ **특징:**
- 시각적 디버깅
- 변수 감시
- 콜스택 확인

---

## **4️⃣ logging을 통한 디버깅**

```python
import logging

# 로깅 설정
logging.basicConfig(
    level=logging.DEBUG,
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s',
    filename='debug.log'
)

logger = logging.getLogger(__name__)

def process_data(data):
    logger.debug(f"데이터 처리 시작: {data}")
    try:
        result = data * 2
        logger.info(f"데이터 처리 완료: {result}")
        return result
    except Exception as e:
        logger.error(f"에러 발생: {str(e)}")
        raise
```

✅ **특징:**
- 영구적인 기록
- 레벨별 로깅
- 파일 출력 지원

---

## **5️⃣ 디버깅 도구들**

```python
# Python Debugger (ipdb)
"""
pip install ipdb
import ipdb; ipdb.set_trace()
"""

# pudb (시각적 디버거)
"""
pip install pudb
import pudb; pudb.set_trace()
"""

# 변수 검사
from pprint import pprint

def inspect_object(obj):
    print("\n== 객체 정보 ==")
    pprint(vars(obj))
    print("\n== 타입 정보 ==")
    pprint(dir(obj))
```

✅ **특징:**
- 다양한 도구 지원
- 상세한 객체 검사
- 시각화 기능

---

## **주요 팁**
✅ **모범 사례:**
- 체계적인 로깅 전략 수립
- 디버거 단축키 숙지
- 조건부 브레이크포인트 활용
- 변수 감시 기능 활용
- 스택 트레이스 분석
- 로그 레벨 적절히 사용
- 프로덕션 환경 고려
- 성능 영향 고려

<br/>

---