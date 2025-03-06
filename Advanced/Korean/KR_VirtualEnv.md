# 파이썬 가상환경

## 1. 가상환경 기초
파이썬 가상환경의 기본 개념과 사용법입니다.

```bash
# venv 생성
python -m venv myenv

# 가상환경 활성화
# Windows
myenv\Scripts\activate
# Linux/Mac
source myenv/bin/activate

# 가상환경 비활성화
deactivate

# 현재 설치된 패키지 확인
pip list

# 패키지 설치
pip install package_name

# 요구사항 파일 생성
pip freeze > requirements.txt

# 요구사항 파일로부터 설치
pip install -r requirements.txt
```

## 2. virtualenvwrapper 사용

```bash
# virtualenvwrapper 설치
pip install virtualenvwrapper
# Windows의 경우
pip install virtualenvwrapper-win

# 환경 변수 설정 (.bashrc 또는 .zshrc에 추가)
export WORKON_HOME=$HOME/.virtualenvs
export PROJECT_HOME=$HOME/projects
source /usr/local/bin/virtualenvwrapper.sh

# 새 가상환경 생성
mkvirtualenv myproject

# 가상환경 목록 보기
workon

# 특정 가상환경으로 전환
workon myproject

# 가상환경 삭제
rmvirtualenv myproject

# 프로젝트 디렉토리와 가상환경 연결
mkproject myproject
```

## 3. Poetry 사용하기

```bash
# Poetry 설치
curl -sSL https://install.python-poetry.org | python3 -

# 새 프로젝트 생성
poetry new myproject

# 기존 프로젝트에 Poetry 초기화
poetry init

# 의존성 추가
poetry add requests
poetry add pytest --dev

# 의존성 설치
poetry install

# 가상환경 실행
poetry shell

# 스크립트 실행
poetry run python script.py

# pyproject.toml 예시
"""
[tool.poetry]
name = "myproject"
version = "0.1.0"
description = ""
authors = ["Your Name <your.email@example.com>"]

[tool.poetry.dependencies]
python = "^3.8"
requests = "^2.25.1"

[tool.poetry.dev-dependencies]
pytest = "^6.2.5"
black = "^21.5b2"

[build-system]
requires = ["poetry-core>=1.0.0"]
build-backend = "poetry.core.masonry.api"
"""
```

## 4. Pipenv 사용하기

```bash
# Pipenv 설치
pip install pipenv

# 새 가상환경 생성 및 패키지 설치
pipenv install requests

# 개발 의존성 설치
pipenv install pytest --dev

# 가상환경 실행
pipenv shell

# 스크립트 실행
pipenv run python script.py

# 의존성 잠금
pipenv lock

# Pipfile 예시
"""
[[source]]
url = "https://pypi.org/simple"
verify_ssl = true
name = "pypi"

[packages]
requests = "*"
flask = "*"

[dev-packages]
pytest = "*"
black = "*"

[requires]
python_version = "3.8"
"""
```

## 5. Conda 환경 관리

```bash
# Conda 환경 생성
conda create --name myenv python=3.8

# 환경 활성화
conda activate myenv

# 환경 비활성화
conda deactivate

# 패키지 설치
conda install numpy pandas

# 환경 내보내기
conda env export > environment.yml

# 환경 가져오기
conda env create -f environment.yml

# environment.yml 예시
"""
name: myenv
channels:
  - conda-forge
  - defaults
dependencies:
  - python=3.8
  - numpy
  - pandas
  - pip:
    - requests
    - flask
"""
```

## 6. 실용적인 예제

### 프로젝트별 환경 관리
```bash
# 프로젝트 구조
"""
projects/
├── project1/
│   ├── .venv/
│   ├── requirements.txt
│   └── src/
├── project2/
│   ├── .venv/
│   ├── Pipfile
│   └── src/
└── project3/
    ├── poetry.lock
    ├── pyproject.toml
    └── src/
"""

# 환경 설정 스크립트
#!/bin/bash
function setup_project() {
    cd "$1"
    python -m venv .venv
    source .venv/bin/activate
    pip install -r requirements.txt
    echo "Project environment setup complete"
}
```

### 개발/운영 환경 분리
```bash
# requirements/
requirements/
├── base.txt
├── development.txt
└── production.txt

# base.txt
"""
flask==2.0.1
sqlalchemy==1.4.23
"""

# development.txt
"""
-r base.txt
pytest==6.2.5
black==21.5b2
"""

# production.txt
"""
-r base.txt
gunicorn==20.1.0
"""

# 설치 스크립트
if [ "$ENV" = "production" ]; then
    pip install -r requirements/production.txt
else
    pip install -r requirements/development.txt
fi
```

### Docker와 가상환경 통합
```dockerfile
# Dockerfile
FROM python:3.8-slim

# Poetry 설치
RUN pip install poetry

# 의존성 파일 복사
COPY pyproject.toml poetry.lock ./

# 의존성 설치
RUN poetry config virtualenvs.create false \
    && poetry install --no-dev --no-interaction --no-ansi

# 애플리케이션 코드 복사
COPY . .

CMD ["python", "app.py"]
```

## 7. 주요 팁
- 프로젝트별 독립 환경 유지
- 의존성 버전 명시
- 개발/운영 환경 분리
- 가상환경 도구 선택 기준
- 버전 충돌 방지
- 환경 재현성 보장
- 자동화 스크립트 활용
- 문서화 철저
