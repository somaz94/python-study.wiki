# Python PostgreSQL 개념 정리

---

## **1️⃣ PostgreSQL 기초**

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

✅ **특징:**
- 데이터베이스 연결
- 커서 관리
- 에러 처리

<br/>

---

## **2️⃣ 기본 CRUD 작업**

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

✅ **특징:**
- 테이블 생성
- 데이터 삽입
- 트랜잭션 관리

<br/>

---

## **3️⃣ 고급 기능**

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

✅ **특징:**
- JSON 처리
- 전체 텍스트 검색
- 배열 데이터 처리

<br/>

---

## **4️⃣ 트랜잭션과 동시성**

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

✅ **특징:**
- 트랜잭션 관리
- 동시성 제어
- 에러 처리

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 커넥션 풀링 사용
- 파라미터화된 쿼리 사용
- 트랜잭션 적절히 활용
- 인덱스 최적화
- 주기적인 백업
- 보안 설정 확인
- 성능 모니터링
- 에러 처리 구현

<br/>

---