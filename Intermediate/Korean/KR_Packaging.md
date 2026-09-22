# Python 패키징 개념 정리

---

## **1️⃣ 패키지 구조 설정**

기본적인 파이썬 패키지 구조이다.<br/>

```
my_package/
├── setup.py            # 설치 스크립트
├── setup.cfg           # 설정 파일
├── pyproject.toml      # 빌드 시스템 설정 (PEP 517/518)
├── README.md           # 프로젝트 설명
├── LICENSE             # 라이선스 정보
├── MANIFEST.in         # 추가 파일 포함 설정
├── requirements.txt    # 의존성 목록
├── docs/               # 문서 디렉토리
│   ├── conf.py
│   └── index.rst
├── my_package/         # 실제 패키지 코드
│   ├── __init__.py     # 패키지 초기화 파일
│   ├── module1.py      # 모듈 1
│   ├── module2.py      # 모듈 2
│   ├── data/           # 데이터 파일 디렉토리
│   │   └── sample.json
│   └── subpackage/     # 하위 패키지
│       ├── __init__.py
│       └── module3.py
└── tests/              # 테스트 코드
    ├── __init__.py
    ├── conftest.py     # pytest 공통 설정
    ├── test_module1.py
    └── test_module2.py
```

✅ **특징:**<br/>
- 모듈화된 구조로 코드 관리
- 패키지 메타데이터 분리
- 문서화 및 테스트 포함
- 빌드 시스템 설정
- 설치 및 배포 구성
- 버전 관리 용이
- 의존성 관리 방법
- 하위 패키지 구성 지원

<br/>

---

## **2️⃣ setup.py 설정**

파이썬 패키지의 설치 스크립트로 메타데이터와 의존성을 정의한다.<br/>

```python
from setuptools import setup, find_packages
import os
import re

# 버전 정보 가져오기
with open('my_package/__init__.py', 'r') as f:
    version_match = re.search(r"^__version__ = ['\"]([^'\"]*)['\"]", f.read(), re.M)
    if version_match:
        version = version_match.group(1)
    else:
        version = '0.1.0'

# README 파일 읽기
with open("README.md", "r", encoding="utf-8") as fh:
    long_description = fh.read()

setup(
    name="my-package",
    version=version,
    author="Your Name",
    author_email="your.email@example.com",
    description="A short description of your package",
    long_description=long_description,
    long_description_content_type="text/markdown",
    url="https://github.com/username/my-package",
    project_urls={
        "Bug Tracker": "https://github.com/username/my-package/issues",
        "Documentation": "https://my-package.readthedocs.io/",
        "Source Code": "https://github.com/username/my-package",
    },
    packages=find_packages(exclude=["tests", "tests.*"]),
    package_data={
        "my_package": ["data/*.json", "data/*.yaml"],
    },
    include_package_data=True,  # MANIFEST.in 파일에 지정된 추가 파일 포함
    classifiers=[
        "Development Status :: 4 - Beta",
        "Intended Audience :: Developers",
        "Programming Language :: Python :: 3",
        "Programming Language :: Python :: 3.7",
        "Programming Language :: Python :: 3.8",
        "Programming Language :: Python :: 3.9",
        "License :: OSI Approved :: MIT License",
        "Operating System :: OS Independent",
        "Topic :: Software Development :: Libraries :: Python Modules",
    ],
    python_requires=">=3.7",
    install_requires=[
        "requests>=2.25.1",
        "pandas>=1.2.0",
        "numpy>=1.20.0",
        "pyyaml>=5.4.1",
    ],
    extras_require={
        'dev': [
            'pytest>=6.0',
            'pytest-cov>=2.0',
            'flake8>=3.9.0',
            'black>=21.5b2',
            'isort>=5.9.1',
            'mypy>=0.812',
            'sphinx>=4.0.2',
        ],
        'test': [
            'pytest>=6.0',
            'pytest-cov>=2.0',
        ],
        'docs': [
            'sphinx>=4.0.2',
            'sphinx-rtd-theme>=0.5.2',
        ],
    },
    entry_points={
        'console_scripts': [
            'my-command=my_package.cli:main',
        ],
    },
    zip_safe=False,  # 압축되지 않은 상태로 설치
)
```

✅ **특징:**<br/>
- 패키지 메타데이터 정의
- 자동 버전 감지
- 의존성 관리 및 선택적 의존성
- 패키지 데이터 파일 포함
- 명령줄 진입점 설정
- 배포 구성 설정
- 호환성 정보 제공
- 프로젝트 링크 관리

<br/>

---

## **3️⃣ setup.cfg 설정**

패키지 빌드 및 설치와 관련된 설정을 선언적으로 관리한다.<br/>

```ini
[metadata]
name = my-package
version = attr: my_package.__version__
author = Your Name
author_email = your.email@example.com
description = A short description of your package
long_description = file: README.md
long_description_content_type = text/markdown
url = https://github.com/username/my-package
project_urls =
    Bug Tracker = https://github.com/username/my-package/issues
    Documentation = https://my-package.readthedocs.io/
    Source Code = https://github.com/username/my-package
classifiers =
    Development Status :: 4 - Beta
    Intended Audience :: Developers
    Programming Language :: Python :: 3
    Programming Language :: Python :: 3.7
    Programming Language :: Python :: 3.8
    Programming Language :: Python :: 3.9
    License :: OSI Approved :: MIT License
    Operating System :: OS Independent
    Topic :: Software Development :: Libraries :: Python Modules
license = MIT
license_files = LICENSE

[options]
packages = find:
package_dir =
    = .
python_requires = >=3.7
install_requires =
    requests>=2.25.1
    pandas>=1.2.0
    numpy>=1.20.0
    pyyaml>=5.4.1
include_package_data = True
zip_safe = False

[options.packages.find]
exclude =
    tests
    tests.*
    docs
    docs.*
    examples
    examples.*

[options.package_data]
my_package =
    data/*.json
    data/*.yaml
    py.typed

[options.extras_require]
dev =
    pytest>=6.0
    pytest-cov>=2.0
    flake8>=3.9.0
    black>=21.5b2
    isort>=5.9.1
    mypy>=0.812
    sphinx>=4.0.2
test =
    pytest>=6.0
    pytest-cov>=2.0
docs =
    sphinx>=4.0.2
    sphinx-rtd-theme>=0.5.2

[options.entry_points]
console_scripts =
    my-command = my_package.cli:main

[bdist_wheel]
universal = 0  # Python 2와 3 호환성 여부 (1=호환, 0=Python 3 전용)

[flake8]
max-line-length = 88
extend-ignore = E203
exclude = .git,__pycache__,build,dist
per-file-ignores =
    __init__.py: F401

[mypy]
python_version = 3.7
warn_return_any = True
warn_unused_configs = True
disallow_untyped_defs = True
disallow_incomplete_defs = True

[mypy.plugins.numpy.ndarray]
plugin_is_synopsis = True

[tool:pytest]
testpaths = tests
python_files = test_*.py
python_classes = Test*
python_functions = test_*
filterwarnings =
    ignore::DeprecationWarning:distutils.*:
    ignore::DeprecationWarning:site.*:
```

✅ **특징:**<br/>
- 설정 중앙화로 가독성 향상
- 여러 도구 설정 통합
- setup.py와 중복 제거
- 코드 스타일 및 포맷 설정
- 테스트 설정 관리
- 정적 분석 도구 설정
- 빌드 옵션 구성
- 선언적 메타데이터 관리

<br/>

---

## **4️⃣ pyproject.toml 설정**

PEP 517/518에 기반한 현대적인 파이썬 패키지 빌드 시스템 설정 파일이다.<br/>

```toml
[build-system]
requires = ["setuptools>=42", "wheel", "setuptools_scm>=6.2"]
build-backend = "setuptools.build_meta"

[tool.setuptools_scm]
# 자동 버전 관리 설정
write_to = "my_package/_version.py"
version_scheme = "post-release"
local_scheme = "node-and-date"

[tool.black]
line-length = 88
target-version = ["py37", "py38", "py39"]
include = '\.pyi?$'
exclude = '''
/(
    \.git
  | \.hg
  | \.mypy_cache
  | \.tox
  | \.venv
  | _build
  | buck-out
  | build
  | dist
)/
'''

[tool.isort]
profile = "black"
multi_line_output = 3
include_trailing_comma = true
force_grid_wrap = 0
use_parentheses = true
ensure_newline_before_comments = true
line_length = 88

[tool.pytest.ini_options]
minversion = "6.0"
addopts = "-ra -q --cov=my_package --cov-report=xml --cov-report=term"
testpaths = [
    "tests",
]
python_files = "test_*.py"
python_classes = "Test*"
python_functions = "test_*"

[tool.mypy]
python_version = "3.7"
warn_return_any = true
warn_unused_configs = true
disallow_untyped_defs = true
disallow_incomplete_defs = true
check_untyped_defs = true
disallow_untyped_decorators = true
no_implicit_optional = true
strict_optional = true
warn_redundant_casts = true
warn_unused_ignores = true
warn_no_return = true
warn_unreachable = true

[[tool.mypy.overrides]]
module = "tests.*"
disallow_untyped_defs = false
disallow_incomplete_defs = false

[tool.coverage.run]
source = ["my_package"]
omit = ["tests/*", "my_package/_version.py"]

[tool.coverage.report]
exclude_lines = [
    "pragma: no cover",
    "def __repr__",
    "if self.debug:",
    "raise NotImplementedError",
    "if __name__ == .__main__.:",
    "pass",
    "raise ImportError",
]
ignore_errors = true

[tool.coverage.html]
directory = "coverage_html_report"

[tool.tox]
legacy_tox_ini = """
[tox]
isolated_build = True
envlist = py37, py38, py39, lint, docs

[testenv]
deps =
    pytest>=6.0
    pytest-cov>=2.0
commands =
    pytest {posargs:tests}

[testenv:lint]
deps =
    flake8>=3.9.0
    black>=21.5b2
    isort>=5.9.1
    mypy>=0.812
commands =
    flake8 my_package tests
    black --check my_package tests
    isort --check my_package tests
    mypy my_package

[testenv:docs]
deps =
    sphinx>=4.0.2
    sphinx-rtd-theme>=0.5.2
commands =
    sphinx-build -b html docs docs/_build/html
"""
```

✅ **특징:**<br/>
- 현대적 빌드 시스템 정의
- 다양한 도구 통합 설정
- 자동 버전 관리 지원
- 코드 스타일 및 포맷터 설정
- 테스트 프레임워크 구성
- 정적 타입 검사 설정
- 코드 커버리지 분석 설정
- 다중 환경 테스트 구성

<br/>

---

## **5️⃣ 배포 준비**

패키지를 PyPI에 배포하기 위한 준비 과정이다.<br/>

```python
# my_package/__init__.py
__version__ = "0.1.0"  # 정적 버전 정의

# 또는 동적 버전 정보 (setuptools_scm 사용)
try:
    from ._version import version as __version__
except ImportError:
    __version__ = "0.1.0+unknown"

# 공개 API 명시적 정의
from .module1 import Class1, function1
from .module2 import Class2
from .subpackage import module3

__all__ = ['Class1', 'function1', 'Class2', 'module3']

# 버전 정보 접근 함수
def get_version():
    """Return the package version as a string."""
    return __version__

# MANIFEST.in 파일 - 추가 파일 포함 설정
"""
include LICENSE
include README.md
include requirements.txt
include pyproject.toml

recursive-include my_package/data *.json *.yaml
recursive-include docs *.rst *.py *.bat *.txt *.html *.css
recursive-include tests *.py

prune docs/_build
prune .github
prune .vscode
"""

# 배포 스크립트 예시 (publish.py)
import os
import sys
import shutil
import subprocess

def clean_previous_builds():
    """이전 빌드 파일 정리"""
    for dir_name in ["dist", "build", "my_package.egg-info"]:
        if os.path.exists(dir_name):
            shutil.rmtree(dir_name)
    print("이전 빌드 파일 정리 완료")

def build_package():
    """패키지 빌드"""
    subprocess.check_call([sys.executable, "-m", "build"])
    print("패키지 빌드 완료")

def publish_package():
    """PyPI에 패키지 배포"""
    subprocess.check_call([
        sys.executable, "-m", "twine", "upload", "dist/*"
    ])
    print("패키지 업로드 완료")

if __name__ == "__main__":
    clean_previous_builds()
    build_package()
    
    # 배포 확인
    confirm = input("PyPI에 배포하시겠습니까? (y/n): ")
    if confirm.lower() == 'y':
        publish_package()
    else:
        print("배포가 취소되었습니다.")
```

✅ **특징:**<br/>
- 버전 관리 전략 구현
- 공개 API 명시적 정의
- 배포 파일 포함 제어
- 패키지 빌드 자동화
- PyPI 업로드 프로세스
- 배포 전 검증 단계
- 메타데이터 접근 제공
- 사용자용 유틸리티 함수 제공

<br/>

---

## **6️⃣ CI/CD 구성**

지속적 통합 및 배포 파이프라인 설정이다.<br/>

```yaml
# GitHub Actions 설정 (.github/workflows/python-package.yml)
name: Python Package

on:
  push:
    branches: [ main ]
    tags: [ 'v*' ]
  pull_request:
    branches: [ main ]

jobs:
  test:
    runs-on: ubuntu-latest
    strategy:
      matrix:
        python-version: [3.7, 3.8, 3.9]

    steps:
    - uses: actions/checkout@v2
      with:
        fetch-depth: 0  # setuptools_scm에 필요한 전체 이력 가져오기
    
    - name: Set up Python ${{ matrix.python-version }}
      uses: actions/setup-python@v2
      with:
        python-version: ${{ matrix.python-version }}
    
    - name: Install dependencies
      run: |
        python -m pip install --upgrade pip
        python -m pip install tox tox-gh-actions
    
    - name: Test with tox
      run: tox
    
    - name: Upload coverage report
      uses: codecov/codecov-action@v1
      with:
        file: ./coverage.xml
        fail_ci_if_error: true

  lint:
    runs-on: ubuntu-latest
    steps:
    - uses: actions/checkout@v2
    - name: Set up Python
      uses: actions/setup-python@v2
      with:
        python-version: 3.9
    
    - name: Install dependencies
      run: |
        python -m pip install --upgrade pip
        python -m pip install tox
    
    - name: Lint with tox
      run: tox -e lint

  docs:
    runs-on: ubuntu-latest
    steps:
    - uses: actions/checkout@v2
    - name: Set up Python
      uses: actions/setup-python@v2
      with:
        python-version: 3.9
    
    - name: Install dependencies
      run: |
        python -m pip install --upgrade pip
        python -m pip install tox
    
    - name: Build docs
      run: tox -e docs
    
    - name: Deploy to GitHub Pages
      if: github.event_name == 'push' && github.ref == 'refs/heads/main'
      uses: peaceiris/actions-gh-pages@v3
      with:
        github_token: ${{ secrets.GITHUB_TOKEN }}
        publish_dir: ./docs/_build/html

  deploy:
    needs: [test, lint, docs]
    if: github.event_name == 'push' && startsWith(github.ref, 'refs/tags/v')
    runs-on: ubuntu-latest
    steps:
    - uses: actions/checkout@v2
      with:
        fetch-depth: 0
    
    - name: Set up Python
      uses: actions/setup-python@v2
      with:
        python-version: 3.9
    
    - name: Install dependencies
      run: |
        python -m pip install --upgrade pip
        pip install build twine
    
    - name: Build and publish
      env:
        TWINE_USERNAME: ${{ secrets.PYPI_USERNAME }}
        TWINE_PASSWORD: ${{ secrets.PYPI_PASSWORD }}
      run: |
        python -m build
        twine upload dist/*
```

✅ **특징:**<br/>
- 자동화된 테스트 실행
- 다양한 Python 버전 검증
- 코드 품질 검사 자동화
- 문서 자동 생성 및 배포
- 태그 기반 자동 릴리스
- 코드 커버리지 보고
- 통합 테스트 환경 구성
- 보안 인증 정보 관리

<br/>

---

## **7️⃣ 패키지 문서화**

프로젝트 문서화 설정 및 방법이다.<br/>

```python
# docs/conf.py (Sphinx 설정)
import os
import sys
import datetime

# 소스 코드 디렉토리 추가
sys.path.insert(0, os.path.abspath('..'))

# 프로젝트 정보
project = 'My Package'
copyright = f'{datetime.datetime.now().year}, Your Name'
author = 'Your Name'

# 패키지에서 버전 가져오기
import my_package
version = my_package.__version__
release = version

# 확장 모듈
extensions = [
    'sphinx.ext.autodoc',       # 자동 문서화
    'sphinx.ext.viewcode',      # 소스 코드 링크
    'sphinx.ext.napoleon',      # NumPy/Google 스타일 문서 지원
    'sphinx.ext.intersphinx',   # 외부 문서 참조
    'sphinx.ext.autosummary',   # 요약 테이블 생성
    'sphinx_rtd_theme',         # ReadTheDocs 테마
    'myst_parser',              # Markdown 지원
]

# 테마 설정
html_theme = 'sphinx_rtd_theme'
html_theme_options = {
    'navigation_depth': 4,
    'collapse_navigation': False,
}

# 문서 템플릿
templates_path = ['_templates']
exclude_patterns = ['_build', 'Thumbs.db', '.DS_Store']

# 언어 설정
language = 'ko'

# 인터스핑크스 설정
intersphinx_mapping = {
    'python': ('https://docs.python.org/3', None),
    'numpy': ('https://numpy.org/doc/stable', None),
    'pandas': ('https://pandas.pydata.org/docs', None),
}

# docstring 스타일
napoleon_google_docstring = True
napoleon_numpy_docstring = True
napoleon_use_param = True
napoleon_use_rtype = True

# docs/index.rst (메인 문서)
"""
Welcome to My Package's documentation!
=====================================

.. toctree::
   :maxdepth: 2
   :caption: Contents:

   installation
   usage
   api
   examples
   contributing
   changelog
   
Indices and tables
==================

* :ref:`genindex`
* :ref:`modindex`
* :ref:`search`
"""

# docs/installation.rst (설치 문서)
"""
Installation
===========

From PyPI
--------

.. code-block:: bash

    pip install my-package

From Source
----------

.. code-block:: bash

    git clone https://github.com/username/my-package.git
    cd my-package
    pip install -e ".[dev]"
"""

# 모듈 및 함수 문서화 예시
def function1(param1, param2=None):
    """주요 기능을 수행하는 함수
    
    함수에 대한 자세한 설명을 여기에 작성합니다.
    여러 줄로 작성 가능합니다.
    
    Args:
        param1 (str): 첫 번째 파라미터 설명
        param2 (int, optional): 두 번째 파라미터 설명. 기본값은 None
        
    Returns:
        bool: 함수 결과에 대한 설명
        
    Raises:
        ValueError: 오류 발생 조건 설명
        
    Examples:
        >>> from my_package import function1
        >>> function1('test', 42)
        True
        
    Note:
        함수 사용 시 주의사항이나 추가 정보
    """
    if not isinstance(param1, str):
        raise ValueError("param1 must be a string")
    
    # 함수 구현
    return True
```

✅ **특징:**<br/>
- 표준화된 문서 구조
- API 자동 문서화
- 사용법 및 예제 제공
- 다국어 지원 설정
- 외부 문서 참조 기능
- 여러 문서화 스타일 지원
- 코드 문서화 표준 준수
- 자동 문서 빌드 및 배포

<br/>

---

## **주요 팁**

✅ **모범 사례:**<br/>
- 의존성 관리 주의
  - 최소한의 필요한 의존성만 지정
  - 버전 범위를 적절히 설정 (너무 엄격하지 않게)
  - 선택적 의존성은 extras_require 사용
  - 개발 의존성과 런타임 의존성 분리
- 버전 관리 전략 수립
  - 시맨틱 버저닝(Semantic Versioning) 준수
  - 하위 호환성이 깨지는 변경은 메이저 버전 업데이트
  - CHANGELOG 유지
  - 자동 버전 관리 도구 활용 (setuptools_scm)
- 문서화 철저
  - README 파일에 기본 사용법 포함
  - API 문서 자동화 구성
  - 코드 예제 제공
  - 모든 공개 API에 docstring 작성
- 테스트 코드 포함
  - 단위 테스트 및 통합 테스트 구현
  - 코드 커버리지 확인
  - CI/CD 파이프라인에 테스트 통합
  - 다양한 Python 버전에서 테스트
- 라이선스 선택
  - 오픈 소스 라이선스 제공
  - LICENSE 파일 포함
  - 라이선스 호환성 확인
  - 의존 라이브러리의 라이선스 고려
- CI/CD 구성
  - 자동 테스트 실행
  - 품질 검사 자동화
  - 배포 프로세스 자동화
  - 문서 자동 생성 및 배포
- 코드 품질 관리
  - 포맷터 및 린트 도구 사용
  - 정적 타입 검사 구성
  - 코딩 스타일 가이드 준수
  - 코드 리뷰 활성화
- 배포 자동화
  - 빌드 과정 자동화
  - 배포 전 검증 단계 구현
  - 테스트 PyPI 활용
  - 태그 기반 자동 릴리스
- 사용성 고려
  - 직관적인 API 설계
  - 명확한 오류 메시지 제공
  - 진입점(entry points) 설정
  - 합리적인 기본값 제공

<br/>

---