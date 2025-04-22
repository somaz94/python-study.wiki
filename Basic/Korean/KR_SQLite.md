## 6️⃣ 트랜잭션 처리
트랜잭션은 데이터베이스 작업을 논리적 단위로 묶어 실행하는 방법이다. 모든 작업이 성공하면 변경사항이 저장되고, 하나라도 실패하면 모든 변경사항이 취소된다.<br/>

트랜잭션은 다음과 같은 기본 속성(ACID)을 가진다:
- **원자성(Atomicity)**: 트랜잭션 내 모든 작업은 전부 성공하거나 전부 실패한다
- **일관성(Consistency)**: 트랜잭션 실행 전후로 데이터베이스가 일관된 상태를 유지한다
- **격리성(Isolation)**: 동시에 실행되는 트랜잭션들이 서로 영향을 주지 않는다
- **지속성(Durability)**: 트랜잭션이 커밋되면 변경사항이 영구적으로 저장된다<br/>

### 기본 트랜잭션 구현
```python
import sqlite3

conn = sqlite3.connect('example.db')
try:
    conn.execute('BEGIN TRANSACTION')
    conn.execute('INSERT INTO users (name, email) VALUES (?, ?)', ('Kim', 'kim@example.com'))
    conn.execute('UPDATE balances SET amount = amount - 100 WHERE user_id = 1')
    conn.execute('UPDATE balances SET amount = amount + 100 WHERE user_id = 2')
    conn.commit()
    print("트랜잭션이 성공적으로 완료되었다")
except Exception as e:
    conn.rollback()
    print(f"오류 발생으로 트랜잭션이 롤백되었다: {e}")
finally:
    conn.close()
```

### 트랜잭션 관리 클래스 구현
```python
class TransactionManager:
    def __init__(self, db_path):
        self.db_path = db_path
        self.connection = None
        
    def __enter__(self):
        self.connection = sqlite3.connect(self.db_path)
        self.connection.execute('BEGIN TRANSACTION')
        return self.connection
        
    def __exit__(self, exc_type, exc_val, exc_tb):
        if exc_type is None:
            self.connection.commit()
        else:
            self.connection.rollback()
        self.connection.close()
        return False  # 예외 전파

# 사용 예시
def transfer_money(from_id, to_id, amount):
    with TransactionManager('finance.db') as conn:
        # 잔액 확인
        cursor = conn.execute('SELECT balance FROM accounts WHERE id = ?', (from_id,))
        from_balance = cursor.fetchone()[0]
        
        if from_balance < amount:
            raise ValueError("잔액이 부족하다")
            
        # 송금 실행
        conn.execute('UPDATE accounts SET balance = balance - ? WHERE id = ?', (amount, from_id))
        conn.execute('UPDATE accounts SET balance = balance + ? WHERE id = ?', (amount, to_id))
        
        # 거래 기록 저장
        conn.execute(
            'INSERT INTO transactions (from_id, to_id, amount, timestamp) VALUES (?, ?, ?, datetime("now"))',
            (from_id, to_id, amount)
        )
```

### 격리 수준 설정
SQLite는 다음 격리 수준을 지원한다:
- **DEFERRED**(기본값): 데이터 수정 시에만 락 획득
- **IMMEDIATE**: 트랜잭션 시작 시 락 획득
- **EXCLUSIVE**: 독점적 락 획득<br/>

```python
# 격리 수준 지정
conn = sqlite3.connect('example.db')
conn.execute('BEGIN IMMEDIATE TRANSACTION')
# 작업 수행
conn.commit()
```

## 7️⃣ SQLite 고급 기능
SQLite는 경량 데이터베이스지만 다양한 고급 기능을 제공한다.<br/>

### 전문 검색(FTS5)
전문 검색(Full-Text Search)은 텍스트 내용을 효율적으로 검색할 수 있게 해주는 확장 기능이다.<br/>

```python
import sqlite3

conn = sqlite3.connect('library.db')
# FTS5 테이블 생성
conn.execute('''
CREATE VIRTUAL TABLE IF NOT EXISTS books_fts USING fts5(
    title, 
    author, 
    content,
    tokenize='unicode61'
)
''')

# 데이터 삽입
conn.execute('''
INSERT INTO books_fts (title, author, content) VALUES 
(?, ?, ?)
''', ('파이썬 프로그래밍', '홍길동', '파이썬은 간결하고 읽기 쉬운 문법을 가진 프로그래밍 언어이다.'))

# 검색 예시
cursor = conn.execute('SELECT * FROM books_fts WHERE books_fts MATCH ?', ('프로그래밍',))
for row in cursor:
    print(row)

conn.close()
```

### JSON 확장 기능
SQLite 3.9.0 이상에서는 JSON 데이터를 저장하고 쿼리할 수 있는 기능을 제공한다.<br/>

```python
import sqlite3
import json

conn = sqlite3.connect('config.db')

# JSON 데이터를 저장할 테이블 생성
conn.execute('''
CREATE TABLE IF NOT EXISTS configs (
    id INTEGER PRIMARY KEY,
    name TEXT UNIQUE,
    settings TEXT
)
''')

# JSON 데이터 저장
app_config = {
    "version": "1.0.0",
    "features": {
        "dark_mode": True,
        "notifications": {
            "enabled": True,
            "sound": "default"
        }
    },
    "limits": [10, 20, 30]
}

conn.execute(
    "INSERT OR REPLACE INTO configs (name, settings) VALUES (?, ?)",
    ("app_config", json.dumps(app_config))
)

# JSON 속성으로 쿼리
cursor = conn.execute(
    "SELECT * FROM configs WHERE json_extract(settings, '$.features.dark_mode') = 1"
)
for row in cursor:
    config = json.loads(row[2])
    print(f"ID: {row[0]}, Name: {row[1]}")
    print(f"설정: {config}")

conn.close()
```

### R-Tree 인덱싱
공간 데이터를 효율적으로 인덱싱하고 쿼리하기 위한 확장 기능이다.<br/>

```python
import sqlite3

conn = sqlite3.connect('locations.db')

# R-Tree 테이블 생성
conn.execute('''
CREATE VIRTUAL TABLE IF NOT EXISTS locations USING rtree(
    id,              -- 정수 기본 키
    min_lat, max_lat,  -- 위도 범위
    min_lng, max_lng   -- 경도 범위
)
''')

# 위치 데이터 삽입 (서울시 강남구 좌표 범위 예시)
conn.execute('''
INSERT INTO locations VALUES (?, ?, ?, ?, ?)
''', (1, 37.45, 37.53, 127.02, 127.08))

# 특정 지점(37.5, 127.05)에서 가까운 위치 검색
cursor = conn.execute('''
SELECT id FROM locations
WHERE min_lat <= ? AND max_lat >= ?
  AND min_lng <= ? AND max_lng >= ?
''', (37.5, 37.5, 127.05, 127.05))

for row in cursor:
    print(f"위치 ID: {row[0]}")

conn.close()
```

## 주요 팁
SQLite 사용 시 유용한 팁이다:<br/>

1. **동시성 처리**: SQLite는 여러 프로세스가 동시에 읽을 수 있지만, 쓰기는 한 번에 하나만 가능하다. 많은 동시 쓰기가 필요한 경우 대기 시간을 관리하자.

2. **트랜잭션 활용**: 여러 작업을 한 번에 처리해야 할 때는 항상 트랜잭션을 사용하여 데이터 일관성을 유지하자.

3. **WAL 모드 사용**: Write-Ahead Logging 모드는 읽기 작업과 쓰기 작업의 충돌을 줄여 성능을 향상시킨다.
   ```python
   conn = sqlite3.connect('example.db')
   conn.execute('PRAGMA journal_mode=WAL')
   ```

4. **인덱스 관리**: 자주 검색하는 열에는 인덱스를 생성하되, 너무 많은 인덱스는 쓰기 성능을 저하시킬 수 있다.

5. **파라미터화된 쿼리 사용**: SQL 인젝션 방지와 성능 향상을 위해 항상 파라미터화된 쿼리를 사용하자.

6. **확장 기능 활용**: FTS, JSON, R-Tree 등의 확장 기능을 적절히 활용하여 애플리케이션 기능을 강화하자.

7. **메모리 데이터베이스 활용**: 임시 작업이나 테스트에는 `:memory:`를 사용하여 메모리에서 작업하면 속도가 빠르다.

8. **주기적 VACUUM**: 데이터베이스 파일 크기를 최적화하기 위해 주기적으로 `VACUUM` 명령을 실행하자. 