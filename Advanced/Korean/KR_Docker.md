# Python Docker 개념 정리

---

## **1️⃣ 도커 기초**

파이썬 애플리케이션을 위한 도커 설정입니다.

```dockerfile
# 기본 Dockerfile
FROM python:3.9-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

CMD ["python", "app.py"]
```

✅ **특징:**
- 경량 베이스 이미지
- 의존성 관리
- 작업 디렉토리 설정

<br/>

---

## **2️⃣ 개발 환경 설정**

```dockerfile
# 개발용 Dockerfile
FROM python:3.9-slim

WORKDIR /app

# 개발 도구 설치
RUN apt-get update && apt-get install -y \
    git \
    curl \
    && rm -rf /var/lib/apt/lists/*

# 의존성 설치
COPY requirements.txt requirements-dev.txt ./
RUN pip install --no-cache-dir -r requirements.txt -r requirements-dev.txt

# 소스 코드 복사
COPY . .

# 개발 서버 실행
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]
```

✅ **특징:**
- 개발 도구 포함
- 핫 리로딩
- 디버깅 지원

<br/>

---

## **3️⃣ Docker Compose 설정**

```yaml
# docker-compose.yml
version: '3.8'

services:
  web:
    build: .
    ports:
      - "8000:8000"
    volumes:
      - .:/app
    environment:
      - FLASK_ENV=development
      - DATABASE_URL=postgresql://user:password@db:5432/dbname
    depends_on:
      - db
  
  db:
    image: postgres:13
    environment:
      - POSTGRES_USER=user
      - POSTGRES_PASSWORD=password
      - POSTGRES_DB=dbname
    volumes:
      - postgres_data:/var/lib/postgresql/data

volumes:
  postgres_data:
```

✅ **특징:**
- 서비스 정의
- 환경 변수 관리
- 볼륨 마운트

<br/>

---

## **4️⃣ 멀티스테이지 빌드**

```dockerfile
# 멀티스테이지 Dockerfile
# 빌드 스테이지
FROM python:3.9-slim as builder

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 최종 스테이지
FROM python:3.9-slim

WORKDIR /app

# 빌드 스테이지에서 필요한 파일만 복사
COPY --from=builder /usr/local/lib/python3.9/site-packages /usr/local/lib/python3.9/site-packages
COPY . .

CMD ["python", "app.py"]
```

✅ **특징:**
- 이미지 크기 최적화
- 빌드 캐시 활용
- 보안성 향상

<br/>

---

## **5️⃣ 도커 최적화**

```dockerfile
# 최적화된 Dockerfile
FROM python:3.9-slim

# 환경 변수 설정
ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    PIP_NO_CACHE_DIR=off \
    PIP_DISABLE_PIP_VERSION_CHECK=on \
    PIP_DEFAULT_TIMEOUT=100

# 작업 디렉토리 설정
WORKDIR /app

# 시스템 의존성 설치
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        gcc \
        postgresql-client \
    && rm -rf /var/lib/apt/lists/*

# 파이썬 의존성 설치
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 소스 코드 복사
COPY . .

# 포트 설정
EXPOSE 8000

# 실행 명령
CMD ["gunicorn", "app:app", "-w", "4", "-b", "0.0.0.0:8000"]
```

✅ **특징:**
- 성능 최적화
- 캐시 레이어 관리
- 보안 설정

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 레이어 최소화
- 캐시 활용
- 보안 고려사항 준수
- 환경 변수 활용
- 볼륨 마운트 전략
- 네트워크 설정
- 로깅 설정
- 모니터링 구성
- CI/CD 통합
- 컨테이너 오케스트레이션

<br/>

---