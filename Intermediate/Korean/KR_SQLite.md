# Python SQLite 개념 정리

---

## **1️⃣ SQLite 기초**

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

✅ **특징:**
- 파일 기반 DB
- 경량화
- 내장 지원

<br/>

---

## **2️⃣ 기본 CRUD 작업**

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

✅ **특징:**
- CRUD 연산
- 매개변수화된 쿼리
- 트랜잭션 처리

<br/>

---

## **3️⃣ 고급 쿼리 작업**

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

✅ **특징:**
- 트랜잭션 관리
- 조인 쿼리
- 에러 처리

<br/>

---

## **4️⃣ 데이터베이스 관리**

```python
class DatabaseManager:
    def __init__(self, db_file):
        self.db_file = db_file
        self.conn = None
    
    def connect(self):
        try:
            self.conn = sqlite3.connect(self.db_file)
            self.conn.row_factory = sqlite3.Row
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

✅ **특징:**
- 연결 관리
- 에러 처리
- 쿼리 실행

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 매개변수화된 쿼리 사용
- 트랜잭션 적절히 활용
- 인덱스 생성 고려
- 정기적인 백업
- 에러 처리 구현
- 커넥션 풀링 고려
- 보안 주의 (SQL 인젝션)
- 성능 최적화

<br/>

---
