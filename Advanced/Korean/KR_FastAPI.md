# Python FastAPI 개념 정리

---

## **1️⃣ FastAPI 기초**

FastAPI는 현대적이고 빠른 웹 프레임워크입니다.

```python
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel

app = FastAPI()

class User(BaseModel):
    id: int
    name: str
    email: str

# 기본 라우트
@app.get("/")
async def root():
    return {"message": "Hello World"}

# 경로 매개변수
@app.get("/users/{user_id}")
async def get_user(user_id: int):
    if user_id not in users_db:
        raise HTTPException(status_code=404, detail="사용자를 찾을 수 없습니다")
    return users_db[user_id]

# 요청 본문
@app.post("/users/")
async def create_user(user: User):
    users_db[user.id] = user
    return user
```

✅ **특징:**
- 빠른 성능
- 자동 API 문서화
- 타입 힌트 지원

<br/>

---

## **2️⃣ 의존성 주입**

```python
from fastapi import Depends, HTTPException
from typing import Optional

async def get_db():
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()

class UserService:
    def __init__(self, db: Session = Depends(get_db)):
        self.db = db
    
    def get_user(self, user_id: int):
        user = self.db.query(UserModel).filter(
            UserModel.id == user_id
        ).first()
        if not user:
            raise HTTPException(
                status_code=404, 
                detail="사용자를 찾을 수 없습니다"
            )
        return user

@app.get("/users/{user_id}")
async def get_user(
    user_id: int,
    user_service: UserService = Depends()
):
    return user_service.get_user(user_id)
```

✅ **특징:**
- 의존성 관리
- 데이터베이스 세션
- 서비스 계층 분리

<br/>

---

## **3️⃣ 미들웨어와 보안**

```python
from fastapi import Security
from fastapi.security import OAuth2PasswordBearer
from jose import JWTError, jwt

oauth2_scheme = OAuth2PasswordBearer(tokenUrl="token")

# 미들웨어
@app.middleware("http")
async def add_process_time_header(request, call_next):
    start_time = time.time()
    response = await call_next(request)
    process_time = time.time() - start_time
    response.headers["X-Process-Time"] = str(process_time)
    return response

# 인증
async def get_current_user(
    token: str = Depends(oauth2_scheme)
):
    credentials_exception = HTTPException(
        status_code=401,
        detail="인증할 수 없습니다",
        headers={"WWW-Authenticate": "Bearer"},
    )
    try:
        payload = jwt.decode(
            token, 
            SECRET_KEY, 
            algorithms=[ALGORITHM]
        )
        username: str = payload.get("sub")
        if username is None:
            raise credentials_exception
    except JWTError:
        raise credentials_exception
    
    user = get_user(username)
    if user is None:
        raise credentials_exception
    return user
```

✅ **특징:**
- JWT 인증
- 미들웨어 처리
- 보안 설정

<br/>

---

## **4️⃣ 비동기 처리**

```python
import asyncio
from fastapi import BackgroundTasks

# 백그라운드 작업
def write_log(message: str):
    with open("log.txt", mode="a") as log:
        log.write(message)

@app.post("/send-notification/{email}")
async def send_notification(
    email: str, 
    background_tasks: BackgroundTasks
):
    background_tasks.add_task(write_log, f"알림 전송: {email}")
    return {"message": "알림이 전송되었습니다"}

# 비동기 데이터베이스 작업
async def get_user_async(user_id: int):
    async with async_session() as session:
        result = await session.execute(
            select(User).where(User.id == user_id)
        )
        return result.scalar_one_or_none()

@app.get("/users/{user_id}")
async def get_user(user_id: int):
    user = await get_user_async(user_id)
    if not user:
        raise HTTPException(status_code=404)
    return user
```

✅ **특징:**
- 비동기 처리
- 백그라운드 작업
- 성능 최적화

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 타입 힌트 활용
- 의존성 주입 활용
- 비동기 처리 최적화
- 문서화 자동화
- 테스트 코드 작성
- 에러 처리 표준화
- 캐싱 전략 수립
- 보안 설정 확인

<br/>

---