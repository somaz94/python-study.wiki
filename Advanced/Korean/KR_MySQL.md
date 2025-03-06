# 파이썬 MySQL 데이터베이스

## 1. MySQL 기초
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

## 2. 기본 CRUD 작업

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

# 데이터 수정 (Update)
def update_user(user_id, name, email):
    cursor.execute('''
        UPDATE users 
        SET name = %s, email = %s
        WHERE id = %s
    ''', (name, email, user_id))
    conn.commit()

# 데이터 삭제 (Delete)
def delete_user(user_id):
    cursor.execute('DELETE FROM users WHERE id = %s', (user_id,))
    conn.commit()
```

## 3. 고급 데이터베이스 작업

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

# 복잡한 조인 쿼리
def get_user_orders():
    cursor.execute('''
        SELECT 
            u.name as user_name,
            p.name as product_name,
            o.quantity,
            o.order_date
        FROM users u
        INNER JOIN orders o ON u.id = o.user_id
        INNER JOIN products p ON o.product_id = p.id
        WHERE o.order_date >= DATE_SUB(NOW(), INTERVAL 30 DAY)
        ORDER BY o.order_date DESC
    ''')
    return cursor.fetchall()
```

## 4. 커넥션 풀링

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
    
    @classmethod
    def execute_query(cls, query, params=None):
        with cls.get_connection() as connection:
            cursor = connection.cursor(dictionary=True)
            cursor.execute(query, params or ())
            result = cursor.fetchall()
            connection.commit()
            return result
```

## 5. 데이터 마이그레이션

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
    
    def has_migration_run(self, migration_name):
        self.cursor.execute('''
            SELECT COUNT(*) as count 
            FROM migrations 
            WHERE migration_name = %s
        ''', (migration_name,))
        return self.cursor.fetchone()['count'] > 0
    
    def record_migration(self, migration_name):
        self.cursor.execute('''
            INSERT INTO migrations (migration_name)
            VALUES (%s)
        ''', (migration_name,))
        self.conn.commit()
```

## 6. 실용적인 예제

### 사용자 인증 시스템
```python
import hashlib
import os

class AuthSystem:
    def __init__(self, db_pool):
        self.db = db_pool
    
    def create_user(self, username, password):
        # 비밀번호 해싱
        salt = os.urandom(32)
        password_hash = hashlib.pbkdf2_hmac(
            'sha256', 
            password.encode('utf-8'), 
            salt, 
            100000
        )
        
        query = '''
            INSERT INTO users (username, password_hash, salt)
            VALUES (%s, %s, %s)
        '''
        return self.db.execute_query(
            query, 
            (username, password_hash, salt)
        )
    
    def verify_user(self, username, password):
        query = '''
            SELECT password_hash, salt 
            FROM users 
            WHERE username = %s
        '''
        result = self.db.execute_query(query, (username,))
        
        if not result:
            return False
        
        stored_hash = result[0]['password_hash']
        salt = result[0]['salt']
        
        password_hash = hashlib.pbkdf2_hmac(
            'sha256', 
            password.encode('utf-8'), 
            salt, 
            100000
        )
        
        return password_hash == stored_hash
```

### 로깅 시스템
```python
class DatabaseLogger:
    def __init__(self, db_pool):
        self.db = db_pool
    
    def log_event(self, event_type, message, severity='INFO'):
        query = '''
            INSERT INTO system_logs 
            (event_type, message, severity)
            VALUES (%s, %s, %s)
        '''
        self.db.execute_query(query, (event_type, message, severity))
    
    def get_recent_logs(self, limit=100):
        query = '''
            SELECT * FROM system_logs
            ORDER BY created_at DESC
            LIMIT %s
        '''
        return self.db.execute_query(query, (limit,))
    
    def get_errors(self, days=7):
        query = '''
            SELECT * FROM system_logs
            WHERE severity = 'ERROR'
            AND created_at >= DATE_SUB(NOW(), INTERVAL %s DAY)
            ORDER BY created_at DESC
        '''
        return self.db.execute_query(query, (days,))
```

## 7. 주요 팁
- 커넥션 풀링 사용
- 파라미터화된 쿼리 사용
- 트랜잭션 적절히 활용
- 인덱스 최적화
- 주기적인 백업
- 보안 설정 확인
- 성능 모니터링
- 에러 처리 구현
