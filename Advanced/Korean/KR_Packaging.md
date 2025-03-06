# 파이썬 패키징

## 1. 패키지 구조 설정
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

## 2. setup.py 작성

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

## 3. setup.cfg 설정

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

## 4. pyproject.toml 사용

```toml
[build-system]
requires = ["setuptools>=45", "wheel", "setuptools_scm>=6.2"]
build-backend = "setuptools.build_meta"

[tool.black]
line-length = 88
include = '\.pyi?$'
extend-exclude = '''
# A regex preceded with ^/ will apply only to files and directories
# in the root of the project.
^/foo.py  # exclude a file named foo.py in the root of the project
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

## 5. 배포 준비

```python
# __init__.py
__version__ = "0.1.0"

# 버전 정보 자동화
from importlib.metadata import version, PackageNotFoundError

try:
    __version__ = version("my-package")
except PackageNotFoundError:
    __version__ = "unknown"

# README.md 작성
"""
# My Package

## Installation
```bash
pip install my-package
```

## Usage
```python
from my_package import MyClass
obj = MyClass()
obj.do_something()
```
"""
```

## 6. 실용적인 예제

### CLI 도구 패키징
```python
# my_package/cli.py
import click

@click.group()
def cli():
    """My CLI tool"""
    pass

@cli.command()
@click.argument('name')
def hello(name):
    """Say hello to NAME"""
    click.echo(f'Hello {name}!')

# setup.py에 entry_points 추가
setup(
    # ...
    entry_points={
        'console_scripts': [
            'my-tool=my_package.cli:cli',
        ],
    },
)
```

### 플러그인 시스템 구현
```python
# my_package/plugin.py
from typing import Dict, Type
from abc import ABC, abstractmethod

class Plugin(ABC):
    @abstractmethod
    def process(self, data: str) -> str:
        pass

class PluginRegistry:
    plugins: Dict[str, Type[Plugin]] = {}
    
    @classmethod
    def register(cls, name: str):
        def decorator(plugin: Type[Plugin]):
            cls.plugins[name] = plugin
            return plugin
        return decorator
    
    @classmethod
    def get_plugin(cls, name: str) -> Type[Plugin]:
        return cls.plugins[name]

# 플러그인 예제
@PluginRegistry.register('uppercase')
class UppercasePlugin(Plugin):
    def process(self, data: str) -> str:
        return data.upper()
```

### 설정 관리
```python
# my_package/config.py
from pathlib import Path
import yaml
from typing import Dict, Any

class Config:
    def __init__(self):
        self.config_path = Path.home() / '.my-package' / 'config.yaml'
        self.config: Dict[str, Any] = {}
        self.load()
    
    def load(self):
        if self.config_path.exists():
            with open(self.config_path) as f:
                self.config = yaml.safe_load(f)
        else:
            self.config = self.default_config()
            self.save()
    
    def save(self):
        self.config_path.parent.mkdir(parents=True, exist_ok=True)
        with open(self.config_path, 'w') as f:
            yaml.dump(self.config, f)
    
    @staticmethod
    def default_config() -> Dict[str, Any]:
        return {
            'api_url': 'https://api.example.com',
            'timeout': 30,
            'debug': False
        }
```

## 7. 주요 팁
- 의존성 관리 주의
- 버전 관리 전략 수립
- 문서화 철저
- 테스트 코드 포함
- 라이선스 선택
- CI/CD 구성
- 코드 품질 관리
- 배포 자동화
