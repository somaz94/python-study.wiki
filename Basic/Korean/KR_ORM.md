# 파이썬 ORM (Object-Relational Mapping)

## 1. ORM 기초
ORM은 객체와 관계형 데이터베이스를 매핑하는 기술입니다.

```python
from sqlalchemy import create_engine, Column, Integer, String
from sqlalchemy.ext.declarative import declarative_base
from sqlalchemy.orm import sessionmaker

# 데이터베이스 연결
engine = create_engine('sqlite:///example.db')
Base = declarative_base()
Session = sessionmaker(bind=engine)

# 모델 정의
class User(Base):
    __tablename__ = 'users'
    
    id = Column(Integer, primary_key=True)
    name = Column(String)
    email = Column(String, unique=True)
    
    def __repr__(self):
        return f"<User(name='{self.name}', email='{self.email}')>"
```

## 2. 기본 CRUD 작업

```python
# 테이블 생성
Base.metadata.create_all(engine)

# 데이터 생성 (Create)
def create_user(name, email):
    session = Session()
    try:
        user = User(name=name, email=email)
        session.add(user)
        session.commit()
        return user.id
    except:
        session.rollback()
        raise
    finally:
        session.close()

# 데이터 조회 (Read)
def get_user(user_id):
    session = Session()
    try:
        return session.query(User).filter(User.id == user_id).first()
    finally:
        session.close()

# 데이터 수정 (Update)
def update_user(user_id, name=None, email=None):
    session = Session()
    try:
        user = session.query(User).filter(User.id == user_id).first()
        if user:
            if name:
                user.name = name
            if email:
                user.email = email
            session.commit()
            return True
        return False
    except:
        session.rollback()
        raise
    finally:
        session.close()

# 데이터 삭제 (Delete)
def delete_user(user_id):
    session = Session()
    try:
        user = session.query(User).filter(User.id == user_id).first()
        if user:
            session.delete(user)
            session.commit()
            return True
        return False
    except:
        session.rollback()
        raise
    finally:
        session.close()
```

## 3. 관계 설정

```python
from sqlalchemy import ForeignKey
from sqlalchemy.orm import relationship

class Post(Base):
    __tablename__ = 'posts'
    
    id = Column(Integer, primary_key=True)
    title = Column(String)
    content = Column(String)
    user_id = Column(Integer, ForeignKey('users.id'))
    
    # 관계 설정
    user = relationship("User", back_populates="posts")

User.posts = relationship("Post", back_populates="user")

# 관계 사용 예시
def create_post(user_id, title, content):
    session = Session()
    try:
        user = session.query(User).filter(User.id == user_id).first()
        if user:
            post = Post(title=title, content=content, user=user)
            session.add(post)
            session.commit()
            return post.id
    except:
        session.rollback()
        raise
    finally:
        session.close()
```

## 4. 고급 쿼리

```python
from sqlalchemy import and_, or_, not_

def advanced_query_examples():
    session = Session()
    try:
        # 필터링
        users = session.query(User).filter(
            and_(
                User.name.like('John%'),
                User.email.contains('@example.com')
            )
        ).all()
        
        # 정렬
        users = session.query(User).order_by(User.name.desc()).all()
        
        # 집계
        from sqlalchemy import func
        post_count = session.query(func.count(Post.id)).scalar()
        
        # 조인
        results = session.query(User, Post).join(Post).all()
        
        return users, post_count, results
    finally:
        session.close()
```

## 5. 세션 관리

```python
from contextlib import contextmanager

@contextmanager
def session_scope():
    session = Session()
    try:
        yield session
        session.commit()
    except:
        session.rollback()
        raise
    finally:
        session.close()

# 세션 스코프 사용
def safe_operation():
    with session_scope() as session:
        user = User(name='John', email='john@example.com')
        session.add(user)
        # 자동으로 커밋 또는 롤백
```

## 6. 실용적인 예제

### 데이터베이스 마이그레이션
```python
from alembic import op
import sqlalchemy as sa

# alembic revision -m "create users table"
def upgrade():
    op.create_table(
        'users',
        sa.Column('id', sa.Integer, primary_key=True),
        sa.Column('name', sa.String(50), nullable=False),
        sa.Column('email', sa.String(120), unique=True),
        sa.Column('created_at', sa.DateTime, 
                 server_default=sa.func.current_timestamp())
    )

def downgrade():
    op.drop_table('users')
```

### 모델 믹스인
```python
from datetime import datetime

class TimestampMixin:
    created_at = Column(DateTime, default=datetime.utcnow)
    updated_at = Column(DateTime, default=datetime.utcnow, 
                       onupdate=datetime.utcnow)

class User(Base, TimestampMixin):
    __tablename__ = 'users'
    id = Column(Integer, primary_key=True)
    name = Column(String)
```

### 커스텀 타입
```python
from sqlalchemy.types import TypeDecorator
import json

class JSONType(TypeDecorator):
    impl = String
    
    def process_bind_param(self, value, dialect):
        if value is None:
            return None
        return json.dumps(value)
    
    def process_result_value(self, value, dialect):
        if value is None:
            return None
        return json.loads(value)

class User(Base):
    __tablename__ = 'users'
    id = Column(Integer, primary_key=True)
    settings = Column(JSONType)
```

## 7. 주요 팁
- 세션 관리 주의
- 적절한 인덱스 사용
- Lazy Loading 이해
- N+1 문제 주의
- 벌크 연산 활용
- 캐싱 전략 수립
- 마이그레이션 관리
- 트랜잭션 처리
