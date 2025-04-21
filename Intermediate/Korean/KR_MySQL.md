# Python MySQL 개념 정리

---

## **1️⃣ MySQL 기초**

MySQL은 가장 널리 사용되는 오픈소스 관계형 데이터베이스입니다.

```python
import mysql.connector

# 데이터베이스 연결
config = {
    'user': 'username',
    'password': 'password',
    'host': 'localhost',
    'database': 'mydatabase',
    'raise_on_warnings': True
}

conn = mysql.connector.connect(**config)
cursor = conn.cursor(dictionary=True)  # 결과를 딕셔너리 형태로 반환
```

✅ **특징:**
- 관계형 데이터베이스
- SQL 기반
- 연결 관리

<br/>

---

## **2️⃣ 기본 CRUD 작업**

```python
# 테이블 생성
def create_tables():
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS users (
            id INT AUTO_INCREMENT PRIMARY KEY,
            name VARCHAR(100) NOT NULL,
            email VARCHAR(100) UNIQUE,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
    ''')
    conn.commit()

# 데이터 삽입 (Create)
def insert_user(name, email):
    try:
        cursor.execute('''
            INSERT INTO users (name, email)
            VALUES (%s, %s)
        ''', (name, email))
        conn.commit()
        return cursor.lastrowid
    except mysql.connector.Error as err:
        print(f"에러 발생: {err}")
        conn.rollback()
        return None

# 데이터 조회 (Read)
def get_user(user_id):
    cursor.execute('''
        SELECT * FROM users WHERE id = %s
    ''', (user_id,))
    return cursor.fetchone()
```

✅ **특징:**
- CRUD 연산
- 예외 처리
- 트랜잭션 관리

<br/>

---

## **3️⃣ 고급 데이터베이스 작업**

```python
# 트랜잭션 처리
def transfer_money(from_account, to_account, amount):
    try:
        cursor.execute('START TRANSACTION')
        
        # 출금
        cursor.execute('''
            UPDATE accounts 
            SET balance = balance - %s 
            WHERE id = %s AND balance >= %s
        ''', (amount, from_account, amount))
        
        if cursor.rowcount == 0:
            raise Exception("잔액 부족")
        
        # 입금
        cursor.execute('''
            UPDATE accounts 
            SET balance = balance + %s 
            WHERE id = %s
        ''', (amount, to_account))
        
        cursor.execute('COMMIT')
        return True
    except Exception as e:
        cursor.execute('ROLLBACK')
        print(f"거래 실패: {e}")
        return False
```

✅ **특징:**
- 트랜잭션 관리
- 원자성 보장
- 에러 처리

<br/>

---

## **4️⃣ 커넥션 풀링**

```python
from mysql.connector import pooling

class DatabasePool:
    _pool = None
    
    @classmethod
    def init_pool(cls, pool_name, pool_size=5, **kwargs):
        dbconfig = {
            "pool_name": pool_name,
            "pool_size": pool_size,
            **kwargs
        }
        cls._pool = mysql.connector.pooling.MySQLConnectionPool(**dbconfig)
    
    @classmethod
    def get_connection(cls):
        return cls._pool.get_connection()
```

✅ **특징:**
- 연결 풀 관리
- 리소스 최적화
- 성능 향상

---

## **5️⃣ 데이터 마이그레이션**

```python
class DatabaseMigration:
    def __init__(self, connection):
        self.conn = connection
        self.cursor = connection.cursor()
    
    def create_migrations_table(self):
        self.cursor.execute('''
            CREATE TABLE IF NOT EXISTS migrations (
                id INT AUTO_INCREMENT PRIMARY KEY,
                migration_name VARCHAR(255),
                executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
            )
        ''')
        self.conn.commit()
```

✅ **특징:**
- 스키마 관리
- 버전 관리
- 데이터 이전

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