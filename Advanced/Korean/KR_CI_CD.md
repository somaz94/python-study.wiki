# Python CI/CD 개념 정리

---

## **1️⃣ GitHub Actions**

GitHub Actions를 사용한 CI/CD 파이프라인 구성입니다.

```yaml
# .github/workflows/python-app.yml
name: Python application

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  build:
    runs-on: ubuntu-latest

    steps:
    - uses: actions/checkout@v2
    
    - name: Set up Python
      uses: actions/setup-python@v2
      with:
        python-version: '3.9'
    
    - name: Install dependencies
      run: |
        python -m pip install --upgrade pip
        pip install flake8 pytest
        if [ -f requirements.txt ]; then pip install -r requirements.txt; fi
    
    - name: Lint with flake8
      run: |
        flake8 . --count --select=E9,F63,F7,F82 --show-source --statistics
    
    - name: Test with pytest
      run: |
        pytest
```

✅ **특징:**
- 자동화된 테스트
- 코드 품질 검사
- 의존성 관리

<br/>

---

## **2️⃣ Jenkins 파이프라인**

```groovy
// Jenkinsfile
pipeline {
    agent any
    
    environment {
        PYTHON_VERSION = '3.9'
    }
    
    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }
        
        stage('Setup Python') {
            steps {
                sh """
                    pyenv install ${PYTHON_VERSION}
                    pyenv global ${PYTHON_VERSION}
                    python -m pip install --upgrade pip
                """
            }
        }
        
        stage('Install Dependencies') {
            steps {
                sh 'pip install -r requirements.txt'
            }
        }
        
        stage('Run Tests') {
            steps {
                sh 'pytest --junitxml=test-results.xml'
            }
            post {
                always {
                    junit 'test-results.xml'
                }
            }
        }
        
        stage('Build and Deploy') {
            when {
                branch 'main'
            }
            steps {
                sh '''
                    docker build -t myapp:${BUILD_NUMBER} .
                    docker push myapp:${BUILD_NUMBER}
                '''
            }
        }
    }
}
```

✅ **특징:**
- 단계별 파이프라인
- 환경 설정 관리
- 테스트 결과 보고

<br/>

---

## **3️⃣ GitLab CI/CD**

```yaml
# .gitlab-ci.yml
image: python:3.9

stages:
  - test
  - build
  - deploy

variables:
  PIP_CACHE_DIR: "$CI_PROJECT_DIR/.pip-cache"

cache:
  paths:
    - .pip-cache/

before_script:
  - python -V
  - pip install -r requirements.txt

test:
  stage: test
  script:
    - pytest --cov=.
  coverage: '/TOTAL.+ ([0-9]{1,3}%)/'
  artifacts:
    reports:
      coverage_report:
        coverage_format: cobertura
        path: coverage.xml
```

✅ **특징:**
- 멀티 스테이지 파이프라인
- 캐시 관리
- 커버리지 리포트

<br/>

---

## **4️⃣ Docker 기반 배포**

```yaml
# docker-compose.ci.yml
version: '3.8'

services:
  test:
    build:
      context: .
      dockerfile: Dockerfile.test
    volumes:
      - .:/app
    command: pytest

  build:
    build:
      context: .
      dockerfile: Dockerfile
    image: ${CI_REGISTRY_IMAGE}:${CI_COMMIT_SHA}
```

✅ **특징:**
- 컨테이너화된 테스트
- 일관된 환경
- 버전 관리

<br/>

---

## **5️⃣ 자동화된 테스트와 배포**

```yaml
# .github/workflows/automated-testing.yml
name: Automated Testing

on:
  push:
    branches: [ main, develop ]
  pull_request:
    branches: [ main, develop ]

jobs:
  test:
    runs-on: ubuntu-latest
    strategy:
      matrix:
        python-version: [3.8, 3.9]

    steps:
    - uses: actions/checkout@v2
    
    - name: Set up Python ${{ matrix.python-version }}
      uses: actions/setup-python@v2
      with:
        python-version: ${{ matrix.python-version }}
    
    - name: Run tests
      run: |
        pytest --cov=./ --cov-report=xml
    
    - name: Upload coverage
      uses: codecov/codecov-action@v2
      with:
        file: ./coverage.xml
        fail_ci_if_error: true
```

✅ **특징:**
- 매트릭스 테스트
- 커버리지 분석
- 자동 배포

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 환경 변수 관리
- 보안 설정 주의
- 테스트 자동화
- 배포 전략 수립
- 모니터링 구축
- 롤백 계획 수립
- 문서화 유지
- 성능 최적화

<br/>

---