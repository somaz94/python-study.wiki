# Python 패키징 개념 정리

---

## **1️⃣ 패키지 구조 설정**

기본적인 파이썬 패키지 구조입니다.

```
my_package/
├── setup.py
├── setup.cfg
├── README.md
├── LICENSE
├── requirements.txt
├── my_package/
│   ├── __init__.py
│   ├── module1.py
│   ├── module2.py
│   └── subpackage/
│       ├── __init__.py
│       └── module3.py
└── tests/
    ├── __init__.py
    ├── test_module1.py
    └── test_module2.py
```

✅ **특징:**
- 모듈화된 구조
- 테스트 분리
- 문서화 포함

<br/>

---

## **2️⃣ setup.py 설정**

```python
from setuptools import setup, find_packages

setup(
    name="my-package",
    version="0.1.0",
    author="Your Name",
    author_email="your.email@example.com",
    description="A short description of your package",
    long_description=open("README.md").read(),
    long_description_content_type="text/markdown",
    url="https://github.com/username/my-package",
    packages=find_packages(),
    classifiers=[
        "Programming Language :: Python :: 3",
        "License :: OSI Approved :: MIT License",
        "Operating System :: OS Independent",
    ],
    python_requires=">=3.6",
    install_requires=[
        "requests>=2.25.1",
        "pandas>=1.2.0",
    ],
    extras_require={
        'dev': [
            'pytest>=6.0',
            'pytest-cov>=2.0',
            'flake8>=3.9.0',
        ],
    }
)
```

✅ **특징:**
- 메타데이터 정의
- 의존성 관리
- 배포 설정

<br/>

---

## **3️⃣ setup.cfg 설정**

```ini
[metadata]
name = my-package
version = 0.1.0
author = Your Name
author_email = your.email@example.com
description = A short description of your package
long_description = file: README.md
long_description_content_type = text/markdown
url = https://github.com/username/my-package
classifiers =
    Programming Language :: Python :: 3
    License :: OSI Approved :: MIT License
    Operating System :: OS Independent

[options]
packages = find:
python_requires = >=3.6
install_requires =
    requests>=2.25.1
    pandas>=1.2.0

[options.extras_require]
dev =
    pytest>=6.0
    pytest-cov>=2.0
    flake8>=3.9.0

[flake8]
max-line-length = 88
extend-ignore = E203
```

✅ **특징:**
- 설정 중앙화
- 도구 설정
- 코드 스타일

<br/>

---

## **4️⃣ pyproject.toml 설정**

```toml
[build-system]
requires = ["setuptools>=45", "wheel", "setuptools_scm>=6.2"]
build-backend = "setuptools.build_meta"

[tool.black]
line-length = 88
include = '\.pyi?$'
extend-exclude = '''
^/foo.py
'''

[tool.isort]
profile = "black"
multi_line_output = 3

[tool.pytest.ini_options]
minversion = "6.0"
addopts = "-ra -q"
testpaths = [
    "tests",
]
```

✅ **특징:**
- 빌드 시스템 설정
- 도구 통합
- 테스트 설정

<br/>

---

## **5️⃣ 배포 준비**

```python
# __init__.py
__version__ = "0.1.0"

# 버전 정보 자동화
from importlib.metadata import version, PackageNotFoundError

try:
    __version__ = version("my-package")
except PackageNotFoundError:
    __version__ = "unknown"
```

✅ **특징:**
- 버전 관리
- 메타데이터 접근
- 배포 자동화

---

## **주요 팁**
✅ **모범 사례:**
- 의존성 관리 주의
- 버전 관리 전략 수립
- 문서화 철저
- 테스트 코드 포함
- 라이선스 선택
- CI/CD 구성
- 코드 품질 관리
- 배포 자동화

<br/>

---