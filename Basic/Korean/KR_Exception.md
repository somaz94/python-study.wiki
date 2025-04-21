# Python 예외 처리(Exception Handling) 개념 정리

---

## **1️⃣ 예외 처리(Exception Handling)**

예외 처리는 프로그램 실행 중 발생할 수 있는 오류를 처리하는 방법이다.

### **기본 구조**
```python
try:
    # 실행할 코드
    result = 10 / 0
except ZeroDivisionError as e:
    # 예외 발생시 실행할 코드
    print(f"에러 발생: {e}")
else:
    # 예외가 발생하지 않았을 때 실행할 코드
    print("성공!")
finally:
    # 예외 발생 여부와 관계없이 실행할 코드
    print("종료")
```

## **2️⃣ 주요 예외 유형**

```python
# 기본적인 내장 예외들
try:
    # IndexError
    list1 = [1, 2, 3]
    print(list1[4])
except IndexError:
    print("리스트 인덱스 범위 초과")

try:
    # KeyError
    dict1 = {"a": 1}
    print(dict1["b"])
except KeyError:
    print("존재하지 않는 키")

try:
    # ValueError
    int("abc")
except ValueError:
    print("잘못된 값 변환")
```

## **3️⃣ 사용자 정의 예외**

```python
class CustomError(Exception):
    def __init__(self, message):
        self.message = message
    
    def __str__(self):
        return self.message

def validate_age(age):
    if age < 0:
        raise CustomError("나이는 음수일 수 없습니다")
    return age
```

## **4️⃣ 예외 처리 패턴**

```python
# 여러 예외 처리
try:
    # 코드
    pass
except (TypeError, ValueError) as e이
    # 여러 예외를 한번에 처리
    print(f"타입 또는 값 에러: {e}")
except Exception as e:
    # 모든 예외 처리
    print(f"기타 에러: {e}")

# 예외 회피
try:
    # 코드
    pass
except Exception:
    pass  # 예외 무시
```

## **5️⃣ 컨텍스트 매니저**

```python
# with 문을 사용한 자원 관리
with open('file.txt', 'r') as f:
    content = f.read()
    # 파일이 자동으로 닫힘
```

✅ **예외 처리 Tip:**
- 구체적인 예외 처리하기
- 예외 계층 구조 활용
- 최소한의 코드만 try 블록에 포함
- 예외 문서화하기
- 예외 로깅 활용

<br/>

---