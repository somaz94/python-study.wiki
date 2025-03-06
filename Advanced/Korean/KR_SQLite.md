# 파이썬 SQLite 데이터베이스

## 1. SQLite 기초
SQLite는 파일 기반의 경량 관계형 데이터베이스입니다.

```python
import sqlite3

# 데이터베이스 연결
conn = sqlite3.connect('example.db')
cursor = conn.cursor()

# 테이블 생성
cursor.execute('''
    CREATE TABLE IF NOT EXISTS users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        age INTEGER,
        email TEXT UNIQUE
    )
''')

# 변경사항 저장
conn.commit()
```

## 2. 기본 CRUD 작업

```python
# 데이터 삽입 (Create)
def insert_user(name, age, email):
    try:
        cursor.execute('''
            INSERT INTO users (name, age, email)
            VALUES (?, ?, ?)
        ''', (name, age, email))
        conn.commit()
        return True
    except sqlite3.IntegrityError:
        print("중복된 이메일입니다.")
        return False

# 데이터 조회 (Read)
def get_user(user_id):
    cursor.execute('SELECT * FROM users WHERE id = ?', (user_id,))
    return cursor.fetchone()

# 데이터 수정 (Update)
def update_user(user_id, name, age, email):
    cursor.execute('''
        UPDATE users 
        SET name = ?, age = ?, email = ?
        WHERE id = ?
    ''', (name, age, email, user_id))
    conn.commit()

# 데이터 삭제 (Delete)
def delete_user(user_id):
    cursor.execute('DELETE FROM users WHERE id = ?', (user_id,))
    conn.commit()
```

## 3. 고급 쿼리 작업

```python
# 트랜잭션 처리
def transfer_money(from_account, to_account, amount):
    try:
        cursor.execute('BEGIN TRANSACTION')
        
        cursor.execute('''
            UPDATE accounts 
            SET balance = balance - ? 
            WHERE id = ?
        ''', (amount, from_account))
        
        cursor.execute('''
            UPDATE accounts 
            SET balance = balance + ? 
            WHERE id = ?
        ''', (amount, to_account))
        
        cursor.execute('COMMIT')
        return True
    except:
        cursor.execute('ROLLBACK')
        return False

# 복잡한 조인 쿼리
def get_user_orders():
    cursor.execute('''
        SELECT users.name, orders.order_date, products.name
        FROM users
        JOIN orders ON users.id = orders.user_id
        JOIN products ON orders.product_id = products.id
        ORDER BY orders.order_date DESC
    ''')
    return cursor.fetchall()
```

## 4. 데이터베이스 관리

```python
class DatabaseManager:
    def __init__(self, db_file):
        self.db_file = db_file
        self.conn = None
    
    def connect(self):
        try:
            self.conn = sqlite3.connect(self.db_file)
            self.conn.row_factory = sqlite3.Row  # 딕셔너리 형태로 결과 반환
            return True
        except sqlite3.Error as e:
            print(f"데이터베이스 연결 실패: {e}")
            return False
    
    def close(self):
        if self.conn:
            self.conn.close()
    
    def execute_query(self, query, params=()):
        try:
            cursor = self.conn.cursor()
            cursor.execute(query, params)
            self.conn.commit()
            return cursor
        except sqlite3.Error as e:
            print(f"쿼리 실행 실패: {e}")
            return None
```

## 5. 데이터 마이그레이션

```python
class DatabaseMigration:
    def __init__(self, db_manager):
        self.db = db_manager
    
    def create_tables(self):
        queries = [
            '''
            CREATE TABLE IF NOT EXISTS users (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                name TEXT NOT NULL,
                email TEXT UNIQUE
            )
            ''',
            '''
            CREATE TABLE IF NOT EXISTS posts (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                user_id INTEGER,
                title TEXT NOT NULL,
                content TEXT,
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                FOREIGN KEY (user_id) REFERENCES users (id)
            )
            '''
        ]
        
        for query in queries:
            self.db.execute_query(query)
    
    def add_column(self, table, column, type_):
        query = f'ALTER TABLE {table} ADD COLUMN {column} {type_}'
        self.db.execute_query(query)
```

## 6. 실용적인 예제

### 블로그 데이터베이스 시스템
```python
class BlogDatabase:
    def __init__(self, db_file):
        self.db = DatabaseManager(db_file)
        self.db.connect()
    
    def create_post(self, user_id, title, content):
        query = '''
            INSERT INTO posts (user_id, title, content)
            VALUES (?, ?, ?)
        '''
        return self.db.execute_query(query, (user_id, title, content))
    
    def get_user_posts(self, user_id):
        query = '''
            SELECT posts.*, users.name as author
            FROM posts
            JOIN users ON posts.user_id = users.id
            WHERE users.id = ?
            ORDER BY posts.created_at DESC
        '''
        cursor = self.db.execute_query(query, (user_id,))
        return cursor.fetchall()
    
    def search_posts(self, keyword):
        query = '''
            SELECT posts.*, users.name as author
            FROM posts
            JOIN users ON posts.user_id = users.id
            WHERE posts.title LIKE ? OR posts.content LIKE ?
        '''
        search_term = f'%{keyword}%'
        cursor = self.db.execute_query(query, (search_term, search_term))
        return cursor.fetchall()
```

### 캐시 시스템
```python
class CacheDatabase:
    def __init__(self, db_file):
        self.db = DatabaseManager(db_file)
        self.db.connect()
        self.init_cache_table()
    
    def init_cache_table(self):
        self.db.execute_query('''
            CREATE TABLE IF NOT EXISTS cache (
                key TEXT PRIMARY KEY,
                value TEXT,
                expires_at TIMESTAMP
            )
        ''')
    
    def set_cache(self, key, value, expire_seconds):
        query = '''
            INSERT OR REPLACE INTO cache (key, value, expires_at)
            VALUES (?, ?, datetime('now', '+' || ? || ' seconds'))
        '''
        self.db.execute_query(query, (key, value, expire_seconds))
    
    def get_cache(self, key):
        query = '''
            SELECT value FROM cache
            WHERE key = ? AND (expires_at IS NULL OR expires_at > datetime('now'))
        '''
        cursor = self.db.execute_query(query, (key,))
        result = cursor.fetchone()
        return result['value'] if result else None
```

## 7. 주요 팁
- 파라미터화된 쿼리 사용
- 트랜잭션 적절히 활용
- 인덱스 생성 고려
- 정기적인 백업
- 에러 처리 구현
- 커넥션 풀링 고려
- 보안 주의 (SQL 인젝션)
