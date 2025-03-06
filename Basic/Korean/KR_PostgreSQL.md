# 파이썬 PostgreSQL 데이터베이스

## 1. PostgreSQL 기초
PostgreSQL은 강력한 오픈소스 객체-관계형 데이터베이스 시스템입니다.

```python
import psycopg2
from psycopg2.extras import DictCursor

# 데이터베이스 연결
def get_connection():
    return psycopg2.connect(
        dbname="mydatabase",
        user="username",
        password="password",
        host="localhost",
        port="5432"
    )

# 기본 연결 사용
conn = get_connection()
cur = conn.cursor(cursor_factory=DictCursor)
```

## 2. 기본 CRUD 작업

```python
# 테이블 생성
def create_tables():
    commands = [
        """
        CREATE TABLE IF NOT EXISTS users (
            id SERIAL PRIMARY KEY,
            name VARCHAR(100) NOT NULL,
            email VARCHAR(100) UNIQUE,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
        """,
        """
        CREATE TABLE IF NOT EXISTS posts (
            id SERIAL PRIMARY KEY,
            user_id INTEGER REFERENCES users(id),
            title VARCHAR(200) NOT NULL,
            content TEXT,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
        """
    ]
    
    try:
        for command in commands:
            cur.execute(command)
        conn.commit()
    except (Exception, psycopg2.DatabaseError) as error:
        print(f"Error: {error}")
        conn.rollback()

# 데이터 삽입 (Create)
def insert_user(name, email):
    sql = """
        INSERT INTO users (name, email)
        VALUES (%s, %s)
        RETURNING id
    """
    try:
        cur.execute(sql, (name, email))
        user_id = cur.fetchone()[0]
        conn.commit()
        return user_id
    except psycopg2.IntegrityError:
        conn.rollback()
        raise ValueError("중복된 이메일입니다.")
```

## 3. 고급 기능

```python
# JSON 데이터 처리
def create_profile(user_id, profile_data):
    sql = """
        UPDATE users
        SET profile = %s::jsonb
        WHERE id = %s
    """
    cur.execute(sql, (json.dumps(profile_data), user_id))
    conn.commit()

# 전체 텍스트 검색
def search_posts(query):
    sql = """
        SELECT title, content
        FROM posts
        WHERE to_tsvector('english', title || ' ' || content) 
        @@ to_tsquery('english', %s)
    """
    cur.execute(sql, (query,))
    return cur.fetchall()

# 배열 데이터 처리
def add_tags(post_id, tags):
    sql = """
        UPDATE posts
        SET tags = %s
        WHERE id = %s
    """
    cur.execute(sql, (tags, post_id))
    conn.commit()
```

## 4. 트랜잭션과 동시성

```python
def transfer_money(from_account, to_account, amount):
    try:
        # 트랜잭션 시작
        cur.execute("BEGIN")
        
        # FOR UPDATE를 사용한 행 잠금
        cur.execute("""
            SELECT balance FROM accounts
            WHERE id = %s FOR UPDATE
        """, (from_account,))
        
        from_balance = cur.fetchone()[0]
        
        if from_balance < amount:
            raise ValueError("잔액 부족")
        
        # 출금
        cur.execute("""
            UPDATE accounts
            SET balance = balance - %s
            WHERE id = %s
        """, (amount, from_account))
        
        # 입금
        cur.execute("""
            UPDATE accounts
            SET balance = balance + %s
            WHERE id = %s
        """, (amount, to_account))
        
        conn.commit()
        return True
        
    except Exception as e:
        conn.rollback()
        raise e
```

## 5. 커넥션 풀링

```python
from psycopg2 import pool

class DatabasePool:
    _pool = None
    
    @classmethod
    def initialize(cls, minconn=1, maxconn=10, **kwargs):
        cls._pool = psycopg2.pool.ThreadedConnectionPool(
            minconn, maxconn, **kwargs
        )
    
    @classmethod
    def get_connection(cls):
        return cls._pool.getconn()
    
    @classmethod
    def return_connection(cls, conn):
        cls._pool.putconn(conn)
    
    @classmethod
    def close_all(cls):
        cls._pool.closeall()

# 컨텍스트 매니저
class DatabaseConnection:
    def __init__(self):
        self.conn = None
        self.cur = None
    
    def __enter__(self):
        self.conn = DatabasePool.get_connection()
        self.cur = self.conn.cursor(cursor_factory=DictCursor)
        return self.cur
    
    def __exit__(self, exc_type, exc_val, exc_tb):
        if exc_type is not None:
            self.conn.rollback()
        else:
            self.conn.commit()
        
        self.cur.close()
        DatabasePool.return_connection(self.conn)
```

## 6. 실용적인 예제

### 이벤트 로깅 시스템
```python
class EventLogger:
    def __init__(self):
        self.setup_table()
    
    def setup_table(self):
        with DatabaseConnection() as cur:
            cur.execute("""
                CREATE TABLE IF NOT EXISTS event_log (
                    id SERIAL PRIMARY KEY,
                    event_type VARCHAR(50),
                    data JSONB,
                    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
                )
            """)
    
    def log_event(self, event_type, data):
        with DatabaseConnection() as cur:
            cur.execute("""
                INSERT INTO event_log (event_type, data)
                VALUES (%s, %s::jsonb)
            """, (event_type, json.dumps(data)))
    
    def get_events(self, event_type=None, start_date=None):
        with DatabaseConnection() as cur:
            query = "SELECT * FROM event_log WHERE 1=1"
            params = []
            
            if event_type:
                query += " AND event_type = %s"
                params.append(event_type)
            
            if start_date:
                query += " AND created_at >= %s"
                params.append(start_date)
            
            query += " ORDER BY created_at DESC"
            cur.execute(query, params)
            return cur.fetchall()
```

### 캐시 시스템
```python
class PostgresCache:
    def __init__(self):
        self.setup_table()
    
    def setup_table(self):
        with DatabaseConnection() as cur:
            cur.execute("""
                CREATE TABLE IF NOT EXISTS cache (
                    key TEXT PRIMARY KEY,
                    value JSONB,
                    expires_at TIMESTAMP
                )
            """)
    
    def set(self, key, value, ttl_seconds=None):
        with DatabaseConnection() as cur:
            expires_at = None
            if ttl_seconds:
                expires_at = f"NOW() + INTERVAL '{ttl_seconds} seconds'"
            
            cur.execute("""
                INSERT INTO cache (key, value, expires_at)
                VALUES (%s, %s::jsonb, 
                    CASE WHEN %s IS NULL THEN NULL 
                    ELSE NOW() + %s * INTERVAL '1 second' END)
                ON CONFLICT (key) DO UPDATE
                SET value = EXCLUDED.value,
                    expires_at = EXCLUDED.expires_at
            """, (key, json.dumps(value), ttl_seconds, ttl_seconds))
    
    def get(self, key):
        with DatabaseConnection() as cur:
            cur.execute("""
                SELECT value FROM cache
                WHERE key = %s
                AND (expires_at IS NULL OR expires_at > NOW())
            """, (key,))
            result = cur.fetchone()
            return json.loads(result[0]) if result else None
```

## 7. 주요 팁
- 커넥션 풀링 활용
- 트랜잭션 적절히 사용
- 준비된 구문(Prepared Statements) 활용
- 인덱스 최적화
- VACUUM 정기적 실행
- 보안 설정 확인
- 백업 전략 수립
- 모니터링 구현
