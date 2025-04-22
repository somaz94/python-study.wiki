# Python 가상환경 개념 정리

---

## **1️⃣ 가상환경 기초**

파이썬 가상환경은 프로젝트별로 독립된 파이썬 환경을 구성할 수 있게 해주는 도구이다. 서로 다른 프로젝트에서 필요한 패키지 버전이 충돌할 때 특히 유용하다.<br/>

가상환경의 주요 목적은 다음과 같다:
- 프로젝트별 의존성 격리
- 시스템 파이썬 환경 보호
- 재현 가능한 개발 환경 제공
- 배포 환경과의 일관성 유지<br/>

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

# 특정 버전 설치
pip install package_name==1.0.0

# 패키지 업그레이드
pip install --upgrade package_name

# 요구사항 파일 생성
pip freeze > requirements.txt

# 요구사항 파일로부터 설치
pip install -r requirements.txt

# 패키지 제거
pip uninstall package_name
```

✅ **특징:**<br/>
- 독립된 파이썬 인터프리터 환경 제공
- 프로젝트별 패키지 관리로 의존성 충돌 방지
- 시스템 파이썬 환경 오염 방지
- 패키지 버전 명시를 통한 재현 가능한 환경 구성
- 프로젝트 이식성 향상

<br/>

---

## **2️⃣ virtualenvwrapper 사용**

virtualenvwrapper는 여러 가상환경을 편리하게 관리할 수 있는 도구이다. 가상환경 생성, 삭제, 전환 등의 작업을 간소화해준다.<br/>

```bash
# virtualenvwrapper 설치
pip install virtualenvwrapper
# Windows의 경우
pip install virtualenvwrapper-win

# 환경 변수 설정 (.bashrc 또는 .zshrc에 추가)
export WORKON_HOME=$HOME/.virtualenvs  # 가상환경 저장 위치
export PROJECT_HOME=$HOME/projects     # 프로젝트 저장 위치
source /usr/local/bin/virtualenvwrapper.sh

# 새 가상환경 생성
mkvirtualenv myproject

# 특정 파이썬 버전으로 가상환경 생성
mkvirtualenv -p python3.8 myproject

# 가상환경 목록 보기
workon

# 특정 가상환경으로 전환
workon myproject

# 가상환경 삭제
rmvirtualenv myproject

# 프로젝트 디렉토리와 가상환경 연결
mkproject newproject

# 현재 디렉토리를 프로젝트로 설정
setvirtualenvproject

# 가상환경 복제
cpvirtualenv source_env target_env
```

✅ **특징:**<br/>
- 중앙 집중식 가상환경 관리
- 환경 간 빠른 전환 기능 제공
- 프로젝트 디렉토리와 가상환경 연동
- 환경 설정 자동화 (postactivate, predeactivate 훅)
- 환경 목록 관리 및 탐색 용이
- 탭 완성 지원으로 명령어 입력 편의성 향상

<br/>

---

## **3️⃣ Poetry 사용하기**

Poetry는 현대적인 파이썬 의존성 관리 및 패키징 도구이다. 패키지 버전 해결, 의존성 관리, 프로젝트 빌드에 이르는 전체 워크플로우를 지원한다.<br/>

Poetry의 핵심 특징은 다음과 같다:
- 정확한 의존성 해결 알고리즘
- 개발과 프로덕션 의존성 구분
- 락 파일을 통한 의존성 잠금
- 파이썬 패키지 빌드 및 배포 기능<br/>

```bash
# Poetry 설치
curl -sSL https://install.python-poetry.org | python3 -

# 새 프로젝트 생성
poetry new myproject

# 기존 프로젝트에 Poetry 초기화
poetry init

# 의존성 추가
poetry add requests

# 개발 의존성 추가
poetry add pytest --dev

# 의존성 설치
poetry install

# 프로덕션 의존성만 설치
poetry install --no-dev

# 가상환경 실행
poetry shell

# 스크립트 실행
poetry run python script.py

# 의존성 업데이트
poetry update

# 현재 의존성 보기
poetry show

# 취약점 검사
poetry check

# 패키지 빌드
poetry build

# 패키지 게시
poetry publish
```

✅ **특징:**<br/>
- `pyproject.toml` 파일을 사용한 표준화된 구성
- 의존성 버전 충돌 자동 해결
- 정확하고 결정적인 잠금 파일 생성
- 통합 빌드 시스템으로 패키지 배포 간소화
- 환경 격리 관리와 가상환경 자동 생성
- 의존성 그래프 시각화 지원
- 구조화된 프로젝트 템플릿 제공

<br/>

---

## **4️⃣ Pipenv 사용하기**

Pipenv는 pip와 virtualenv를 결합하여 프로젝트별 의존성 관리를 단순화한 도구이다. Pipfile과 Pipfile.lock을 사용하여 의존성을 명시하고 추적한다.<br/>

Pipenv의 주요 기능은 다음과 같다:
- 자동 가상환경 생성 및 관리
- 패키지 설치 및 제거 시 Pipfile 자동 업데이트
- 하위 의존성을 포함한 모든 패키지의 해시 검증
- 의존성 그래프 시각화<br/>

```bash
# Pipenv 설치
pip install pipenv

# 새 가상환경 생성 및 패키지 설치
pipenv install requests

# 개발 의존성 설치
pipenv install pytest --dev

# 특정 버전 설치
pipenv install requests==2.25.1

# 가상환경 실행
pipenv shell

# 스크립트 실행
pipenv run python script.py

# 의존성 잠금
pipenv lock

# 의존성 그래프 확인
pipenv graph

# 취약점 검사
pipenv check

# 가상환경 위치 확인
pipenv --venv

# 가상환경 제거
pipenv --rm
```

✅ **특징:**<br/>
- Pipfile과 Pipfile.lock으로 의존성 명확히 문서화
- 개발 및 프로덕션 의존성 분리
- 보안 취약점 자동 검사 기능
- 유연한 환경 변수 관리 (.env 파일 자동 로딩)
- 하위 의존성 해시 검증으로 안전한 패키지 설치
- pip와 virtualenv 기능 통합으로 일관된 워크플로우
- 의존성 추가/제거 시 의존성 트리 자동 업데이트

<br/>

---

## **5️⃣ Conda 환경 관리**

Conda는 오픈소스 패키지 및 환경 관리 시스템으로, 데이터 과학 및 과학 컴퓨팅 분야에서 널리 사용된다. 다양한 언어(Python, R 등)의 패키지를 관리할 수 있다.<br/>

Conda의 주요 장점은 다음과 같다:
- 바이너리 패키지 배포로 복잡한 과학 라이브러리 간편 설치
- 다양한 프로그래밍 언어 지원
- 플랫폼 간 일관된 환경 구성
- 커뮤니티 채널을 통한 다양한 패키지 제공<br/>

```bash
# Conda 설치 (Miniconda 또는 Anaconda)
# https://docs.conda.io/en/latest/miniconda.html

# Conda 환경 생성
conda create --name myenv python=3.8

# 환경 활성화
conda activate myenv

# 환경 비활성화
conda deactivate

# 패키지 설치
conda install numpy pandas

# 특정 채널에서 패키지 설치
conda install -c conda-forge matplotlib

# 패키지 업데이트
conda update numpy

# 환경 내 모든 패키지 업데이트
conda update --all

# 환경 목록 확인
conda env list

# 패키지 목록 확인
conda list

# 환경 내보내기
conda env export > environment.yml

# 환경 가져오기
conda env create -f environment.yml

# 환경 복제
conda create --name clone_env --clone myenv

# 환경 제거
conda env remove --name myenv

# 사용하지 않는 패키지 정리
conda clean --all
```

✅ **특징:**<br/>
- 과학 계산 및 데이터 분석 라이브러리 최적화
- Python 외 다른 언어 패키지 통합 관리
- 바이너리 호환성 문제 자동 해결
- 컴파일러나 외부 라이브러리 의존성 자동 처리
- 크로스 플랫폼 환경 일관성 보장
- conda-forge 등 커뮤니티 채널 활용 가능
- 가상환경의 완전한 격리로 시스템 보호

<br/>

---

## **6️⃣ pyenv를 통한 다중 파이썬 버전 관리**

pyenv는 여러 버전의 파이썬을 시스템에 설치하고 전환할 수 있게 해주는 도구이다. 프로젝트별로 다른 파이썬 버전이 필요할 때 유용하다.<br/>

pyenv의 주요 기능은 다음과 같다:
- 다양한 버전의 파이썬 설치 및 관리
- 전역 또는 디렉토리별 파이썬 버전 지정
- virtualenv와의 통합<br/>

```bash
# pyenv 설치 (Linux/macOS)
# https://github.com/pyenv/pyenv#installation

# 설치 가능한 파이썬 버전 확인
pyenv install --list

# 특정 버전 설치
pyenv install 3.9.7

# 설치된 버전 목록 확인
pyenv versions

# 전역 파이썬 버전 설정
pyenv global 3.9.7

# 디렉토리별 파이썬 버전 설정
pyenv local 3.8.12

# 현재 세션의 파이썬 버전 설정
pyenv shell 3.7.12

# pyenv-virtualenv 플러그인을 통한 가상환경 생성
pyenv virtualenv 3.9.7 myproject

# 가상환경 활성화
pyenv activate myproject

# 가상환경 비활성화
pyenv deactivate

# 가상환경 삭제
pyenv uninstall myproject
```

✅ **특징:**<br/>
- 여러 파이썬 버전의 쉬운 전환 및 관리
- 프로젝트별 파이썬 버전 자동 전환 (.python-version 파일)
- 시스템 파이썬 변경 없이 다양한 버전 사용 가능
- 빌드 옵션 커스터마이징 지원
- 플러그인 시스템을 통한 기능 확장
- 레거시 프로젝트 지원을 위한 이전 버전 파이썬 유지 가능
- 파이썬 개발 버전 및 포크 버전 설치 지원

<br/>

---

## **주요 팁**
✅ **모범 사례:**<br/>

1. **프로젝트별 독립 환경 구성**: 모든 프로젝트에 독립된 가상환경을 사용하여 의존성 충돌을 방지하자.

2. **의존성 버전 명시**: 모든 패키지의 버전을 명확히 지정하여 재현 가능한 환경을 구성하자.

3. **개발/운영 환경 분리**: 개발 도구는 개발 의존성으로 분리하여 프로덕션 환경에 불필요한 패키지가 설치되지 않도록 하자.

4. **프로젝트에 맞는 도구 선택**: 
   - 단순한 프로젝트: `venv`
   - 여러 프로젝트 관리: `virtualenvwrapper`
   - 과학/데이터 프로젝트: `conda`
   - 패키지 배포 필요: `poetry`
   - 의존성 관리 중심: `pipenv`

5. **버전 컨트롤에 환경 정의 파일 포함**: `requirements.txt`, `Pipfile`, `pyproject.toml`, `environment.yml` 등을 버전 관리에 포함하자.

6. **가상환경 디렉토리 제외**: 가상환경 자체는 `.gitignore`에 포함시켜 버전 관리에서 제외하자.

7. **CI/CD 파이프라인 활용**: 배포 시 동일한 환경 구성 명령을 CI/CD 파이프라인에 통합하자.

8. **주기적인 의존성 검사**: 보안 취약점 및 업데이트가 필요한 패키지를 정기적으로 확인하자.

9. **프로젝트 문서에 환경 설정 방법 포함**: README 파일에 환경 설정 단계를 명확히 기술하여 협업을 용이하게 하자.

10. **환경 변수 분리**: 민감한 정보는 `.env` 파일이나 환경 변수로 분리하고 버전 관리에서 제외하자.

<br/>

---