# Python 가상환경 개념 정리

---

## **1️⃣ 가상환경 기초**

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

✅ **특징:**
- 독립된 환경 구성
- 패키지 관리
- 프로젝트별 의존성

<br/>

---

## **2️⃣ virtualenvwrapper 사용**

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
```

✅ **특징:**
- 편리한 관리 도구
- 프로젝트 연동
- 환경 전환 용이

<br/>

---

## **3️⃣ Poetry 사용하기**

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
```

✅ **특징:**
- 의존성 관리
- 빌드 도구 통합
- 패키지 게시 지원

<br/>

---

## **4️⃣ Pipenv 사용하기**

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
```

✅ **특징:**
- Pipfile 사용
- 개발/운영 분리
- 보안 기능

<br/>

---

## **5️⃣ Conda 환경 관리**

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
```

✅ **특징:**
- 과학 계산 지원
- 패키지 관리
- 크로스 플랫폼

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 프로젝트별 독립 환경 유지
- 의존성 버전 명시
- 개발/운영 환경 분리
- 가상환경 도구 선택 기준
- 버전 충돌 방지
- 환경 재현성 보장
- 자동화 스크립트 활용
- 문서화 철저

<br/>

---