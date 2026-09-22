# Python SQLite 개념 정리

---

## **1️⃣ SQLite 기초**

SQLite는 파일 기반의 경량 관계형 데이터베이스이다.<br/>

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

# 인메모리 데이터베이스 사용
memory_conn = sqlite3.connect(':memory:')
memory_cursor = memory_conn.cursor()

# 연결 종료
def close_connection(conn):
    if conn:
        conn.close()
        print("데이터베이스 연결이 종료되었다.")

# 실행 예시
def run_example():
    try:
        # SQL 실행 및 커밋
        cursor.execute("CREATE TABLE IF NOT EXISTS temp (id INTEGER, value TEXT)")
        cursor.execute("INSERT INTO temp VALUES (1, 'test')")
        conn.commit()
        print("SQL 명령이 성공적으로 실행되었다.")
        
        # 결과 조회
        cursor.execute("SELECT * FROM temp")
        print("조회 결과:", cursor.fetchall())
        
    except sqlite3.Error as e:
        print(f"SQLite 오류 발생: {e}")
    finally:
        # 임시 테이블 정리
        cursor.execute("DROP TABLE IF EXISTS temp")
        conn.commit()
```

✅ **특징:**<br/>
- 파일 기반 또는 메모리 내 데이터베이스 지원
- 설치가 필요 없는 내장형 관계형 데이터베이스
- 단일 파일에 모든 데이터베이스 정보 저장
- 서버 프로세스 없이 직접 파일 접근
- 트랜잭션 지원으로 ACID 속성 준수
- Python 표준 라이브러리에 기본 내장
- 경량화 설계로 리소스 사용 최소화
- 다양한 플랫폼 지원 및 이식성

<br/>

---

## **2️⃣ 기본 CRUD 작업**

SQLite에서 데이터를 생성, 조회, 수정, 삭제하는 기본 작업들이다.<br/>

```python
import sqlite3
from datetime import datetime

# 데이터베이스 연결 및 초기화
def get_db_connection():
    conn = sqlite3.connect('example.db')
    # Row 객체를 딕셔너리처럼 접근 가능하게 설정
    conn.row_factory = sqlite3.Row
    return conn

# 테이블 초기 설정
def setup_database():
    conn = get_db_connection()
    cursor = conn.cursor()
    
    # 사용자 테이블 생성
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            age INTEGER,
            email TEXT UNIQUE,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
    ''')
    
    # 게시물 테이블 생성
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS posts (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            user_id INTEGER,
            title TEXT NOT NULL,
            content TEXT,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
            FOREIGN KEY (user_id) REFERENCES users (id)
        )
    ''')
    
    conn.commit()
    conn.close()

# 데이터 삽입 (Create)
def insert_user(name, age, email):
    """새 사용자를 추가한다."""
    conn = get_db_connection()
    cursor = conn.cursor()
    
    try:
        cursor.execute('''
            INSERT INTO users (name, age, email)
            VALUES (?, ?, ?)
        ''', (name, age, email))
        # 삽입된 행의 ID 반환
        user_id = cursor.lastrowid
        conn.commit()
        print(f"사용자가 성공적으로 추가되었다. (ID: {user_id})")
        return user_id
    except sqlite3.IntegrityError:
        print("중복된 이메일이다.")
        conn.rollback()
        return None
    except sqlite3.Error as e:
        print(f"에러 발생: {e}")
        conn.rollback()
        return None
    finally:
        conn.close()

def insert_post(user_id, title, content):
    """새 게시물을 추가한다."""
    conn = get_db_connection()
    cursor = conn.cursor()
    
    try:
        cursor.execute('''
            INSERT INTO posts (user_id, title, content)
            VALUES (?, ?, ?)
        ''', (user_id, title, content))
        post_id = cursor.lastrowid
        conn.commit()
        return post_id
    except sqlite3.Error as e:
        print(f"게시물 추가 중 오류 발생: {e}")
        conn.rollback()
        return None
    finally:
        conn.close()

# 데이터 조회 (Read)
def get_user(user_id):
    """사용자 ID로 단일 사용자 정보를 조회한다."""
    conn = get_db_connection()
    cursor = conn.cursor()
    
    cursor.execute('SELECT * FROM users WHERE id = ?', (user_id,))
    user = cursor.fetchone()
    
    conn.close()
    
    # 딕셔너리로 변환
    if user:
        return dict(user)
    return None

def get_all_users(limit=100, offset=0):
    """모든 사용자 목록을 조회한다."""
    conn = get_db_connection()
    cursor = conn.cursor()
    
    cursor.execute('''
        SELECT * FROM users
        ORDER BY created_at DESC
        LIMIT ? OFFSET ?
    ''', (limit, offset))
    
    users = cursor.fetchall()
    
    conn.close()
    
    # Row 객체 목록을 딕셔너리 목록으로 변환
    return [dict(user) for user in users]

def search_users(query):
    """사용자 이름이나 이메일로 사용자를 검색한다."""
    conn = get_db_connection()
    cursor = conn.cursor()
    
    # 와일드카드를 사용한 LIKE 검색
    search_pattern = f"%{query}%"
    
    cursor.execute('''
        SELECT * FROM users
        WHERE name LIKE ? OR email LIKE ?
        ORDER BY name
    ''', (search_pattern, search_pattern))
    
    users = cursor.fetchall()
    conn.close()
    
    return [dict(user) for user in users]

# 데이터 수정 (Update)
def update_user(user_id, name=None, age=None, email=None):
    """사용자 정보를 수정한다."""
    conn = get_db_connection()
    cursor = conn.cursor()
    
    # 업데이트할 필드들 동적 구성
    update_fields = []
    params = []
    
    if name is not None:
        update_fields.append("name = ?")
        params.append(name)
    
    if age is not None:
        update_fields.append("age = ?")
        params.append(age)
    
    if email is not None:
        update_fields.append("email = ?")
        params.append(email)
    
    if not update_fields:
        print("수정할 내용이 없다.")
        conn.close()
        return False
    
    params.append(user_id)
    
    try:
        query = f'''
            UPDATE users 
            SET {', '.join(update_fields)}
            WHERE id = ?
        '''
        
        cursor.execute(query, params)
        conn.commit()
        
        if cursor.rowcount == 0:
            print("해당 ID의 사용자가 존재하지 않는다.")
            conn.close()
            return False
            
        print(f"사용자 정보가 성공적으로 수정되었다. (ID: {user_id})")
        conn.close()
        return True
    except sqlite3.IntegrityError:
        print("중복된 이메일이다.")
        conn.rollback()
        conn.close()
        return False
    except sqlite3.Error as e:
        print(f"오류 발생: {e}")
        conn.rollback()
        conn.close()
        return False

# 데이터 삭제 (Delete)
def delete_user(user_id):
    """사용자를 삭제한다."""
    conn = get_db_connection()
    cursor = conn.cursor()
    
    try:
        # 사용자 삭제 전 관련 게시물 삭제
        cursor.execute('DELETE FROM posts WHERE user_id = ?', (user_id,))
        
        # 사용자 삭제
        cursor.execute('DELETE FROM users WHERE id = ?', (user_id,))
        
        conn.commit()
        
        if cursor.rowcount == 0:
            print("해당 ID의 사용자가 존재하지 않는다.")
            conn.close()
            return False
        
        print(f"사용자와 관련 데이터가 성공적으로 삭제되었다. (ID: {user_id})")
        conn.close()
        return True
    except sqlite3.Error as e:
        print(f"삭제 중 오류 발생: {e}")
        conn.rollback()
        conn.close()
        return False

# 사용 예시
def crud_example():
    # 데이터베이스 초기화
    setup_database()
    
    # 데이터 생성
    user_id = insert_user("홍길동", 30, "hong@example.com")
    
    if user_id:
        # 게시물 추가
        post_id = insert_post(user_id, "첫 번째 게시물", "안녕하세요. 첫 게시물입니다.")
        
        # 데이터 조회
        user = get_user(user_id)
        print(f"사용자 정보: {user}")
        
        # 데이터 수정
        update_user(user_id, age=31)
        
        # 수정된 정보 확인
        updated_user = get_user(user_id)
        print(f"수정된 사용자 정보: {updated_user}")
        
        # 데이터 삭제
        delete_user(user_id)
        
        # 삭제 확인
        deleted_user = get_user(user_id)
        print(f"삭제 후 조회: {deleted_user}")  # None 출력되어야 함
```

✅ **특징:**<br/>
- 기본적인 CRUD(Create, Read, Update, Delete) 연산 구현
- 파라미터화된 쿼리로 SQL 인젝션 방지
- Row 팩토리로 결과를 효율적으로 처리
- 다양한 조회 옵션 (단일, 다중, 검색, 페이지네이션)
- 트랜잭션 관리로 데이터 일관성 유지
- 예외 처리로 오류 상황에 대응
- 외래 키 관계 활용
- 동적 쿼리 구성 및 실행

<br/>

---

## **3️⃣ 고급 쿼리 작업**

SQLite의 고급 기능을 활용한 더 복잡한 쿼리 작업들이다.<br/>

```python
import sqlite3
import time
import json

# 데이터베이스 연결
def get_advanced_connection():
    conn = sqlite3.connect('advanced_example.db')
    conn.row_factory = sqlite3.Row
    
    # JSON 확장 기능 활성화
    conn.enable_load_extension(True)
    
    # 외래 키 제약 조건 활성화
    conn.execute("PRAGMA foreign_keys = ON")
    
    return conn

# 고급 테이블 설정
def setup_advanced_database():
    conn = get_advanced_connection()
    cursor = conn.cursor()
    
    # 부서 테이블
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS departments (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL UNIQUE,
            location TEXT
        )
    ''')
    
    # 직원 테이블
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS employees (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            department_id INTEGER,
            salary REAL,
            hire_date TEXT,
            metadata TEXT,  -- JSON 형태의 메타데이터 저장
            FOREIGN KEY (department_id) REFERENCES departments (id)
        )
    ''')
    
    # 프로젝트 테이블
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS projects (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            start_date TEXT,
            end_date TEXT
        )
    ''')
    
    # 직원-프로젝트 관계 테이블 (다대다 관계)
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS employee_projects (
            employee_id INTEGER,
            project_id INTEGER,
            role TEXT,
            PRIMARY KEY (employee_id, project_id),
            FOREIGN KEY (employee_id) REFERENCES employees (id),
            FOREIGN KEY (project_id) REFERENCES projects (id)
        )
    ''')
    
    # 인덱스 생성
    cursor.execute('CREATE INDEX IF NOT EXISTS idx_emp_dept ON employees (department_id)')
    cursor.execute('CREATE INDEX IF NOT EXISTS idx_emp_salary ON employees (salary)')
    
    # 테스트 데이터 삽입
    departments = [
        ('개발팀', '서울'),
        ('마케팅팀', '부산'),
        ('인사팀', '대전')
    ]
    
    for dept in departments:
        try:
            cursor.execute('INSERT INTO departments (name, location) VALUES (?, ?)', dept)
        except sqlite3.IntegrityError:
            pass  # 이미 존재하는 경우 무시
    
    conn.commit()
    conn.close()

# 조인 쿼리 예제
def get_employees_with_departments():
    """직원과 부서 정보를 함께 조회한다."""
    conn = get_advanced_connection()
    cursor = conn.cursor()
    
    cursor.execute('''
        SELECT e.id, e.name, e.salary, d.name as department_name, d.location
        FROM employees e
        LEFT JOIN departments d ON e.department_id = d.id
        ORDER BY e.salary DESC
    ''')
    
    results = [dict(row) for row in cursor.fetchall()]
    conn.close()
    
    return results

# 서브쿼리 예제
def get_employees_above_avg_salary():
    """평균 급여보다 높은 급여를 받는 직원들을 조회한다."""
    conn = get_advanced_connection()
    cursor = conn.cursor()
    
    cursor.execute('''
        SELECT id, name, salary, (
            SELECT name 
            FROM departments 
            WHERE id = employees.department_id
        ) as department_name
        FROM employees
        WHERE salary > (
            SELECT AVG(salary) FROM employees
        )
        ORDER BY salary DESC
    ''')
    
    results = [dict(row) for row in cursor.fetchall()]
    conn.close()
    
    return results

# JSON 데이터 처리
def add_employee_with_metadata(name, department_id, salary, hire_date, metadata_dict):
    """JSON 메타데이터를 포함한 직원 정보를 추가한다."""
    conn = get_advanced_connection()
    cursor = conn.cursor()
    
    # 파이썬 딕셔너리를 JSON 문자열로 변환
    metadata_json = json.dumps(metadata_dict)
    
    try:
        cursor.execute('''
            INSERT INTO employees (name, department_id, salary, hire_date, metadata)
            VALUES (?, ?, ?, ?, ?)
        ''', (name, department_id, salary, hire_date, metadata_json))
        
        employee_id = cursor.lastrowid
        conn.commit()
        conn.close()
        
        return employee_id
    except sqlite3.Error as e:
        print(f"직원 추가 중 오류 발생: {e}")
        conn.rollback()
        conn.close()
        return None

# JSON 데이터 쿼리
def search_employees_by_skill(skill):
    """특정 기술을 가진 직원을 검색한다 (JSON 메타데이터 내 skills 배열 검색)."""
    conn = get_advanced_connection()
    cursor = conn.cursor()
    
    # JSON 내 배열 검색 (단순 문자열 매칭 사용)
    cursor.execute('''
        SELECT id, name, metadata
        FROM employees
        WHERE metadata LIKE ?
    ''', (f'%"{skill}"%',))
    
    results = []
    for row in cursor.fetchall():
        employee = dict(row)
        # JSON 문자열을 파이썬 객체로 변환
        employee['metadata'] = json.loads(employee['metadata'])
        results.append(employee)
    
    conn.close()
    return results

# 집계 함수 예제
def get_department_statistics():
    """부서별 직원 수, 평균 급여, 최대/최소 급여를 계산한다."""
    conn = get_advanced_connection()
    cursor = conn.cursor()
    
    cursor.execute('''
        SELECT 
            d.id, 
            d.name,
            COUNT(e.id) as employee_count,
            AVG(e.salary) as avg_salary,
            MAX(e.salary) as max_salary,
            MIN(e.salary) as min_salary
        FROM departments d
        LEFT JOIN employees e ON d.id = e.department_id
        GROUP BY d.id
        ORDER BY employee_count DESC
    ''')
    
    results = [dict(row) for row in cursor.fetchall()]
    conn.close()
    
    return results

# 다중 테이블 조인
def get_employee_projects(employee_id):
    """특정 직원이 참여하는 프로젝트 목록을 조회한다."""
    conn = get_advanced_connection()
    cursor = conn.cursor()
    
    cursor.execute('''
        SELECT 
            e.name as employee_name,
            p.name as project_name,
            p.start_date,
            p.end_date,
            ep.role
        FROM employees e
        JOIN employee_projects ep ON e.id = ep.employee_id
        JOIN projects p ON ep.project_id = p.id
        WHERE e.id = ?
    ''', (employee_id,))
    
    results = [dict(row) for row in cursor.fetchall()]
    conn.close()
    
    return results

# 트랜잭션 예제
def assign_employee_to_project(employee_id, project_id, role):
    """트랜잭션을 사용하여 직원을 프로젝트에 안전하게 할당한다."""
    conn = get_advanced_connection()
    
    try:
        # 트랜잭션 시작
        conn.execute("BEGIN TRANSACTION")
        
        # 직원 존재 확인
        cursor = conn.execute("SELECT id FROM employees WHERE id = ?", (employee_id,))
        if not cursor.fetchone():
            raise ValueError(f"직원 ID {employee_id}가 존재하지 않는다.")
        
        # 프로젝트 존재 확인
        cursor = conn.execute("SELECT id FROM projects WHERE id = ?", (project_id,))
        if not cursor.fetchone():
            raise ValueError(f"프로젝트 ID {project_id}가 존재하지 않는다.")
        
        # 중복 할당 확인
        cursor = conn.execute(
            "SELECT 1 FROM employee_projects WHERE employee_id = ? AND project_id = ?", 
            (employee_id, project_id)
        )
        if cursor.fetchone():
            # 이미 할당된 경우 업데이트
            conn.execute(
                "UPDATE employee_projects SET role = ? WHERE employee_id = ? AND project_id = ?",
                (role, employee_id, project_id)
            )
        else:
            # 새 할당
            conn.execute(
                "INSERT INTO employee_projects (employee_id, project_id, role) VALUES (?, ?, ?)",
                (employee_id, project_id, role)
            )
        
        # 트랜잭션 커밋
        conn.commit()
        print(f"직원 ID {employee_id}가 프로젝트 ID {project_id}에 '{role}' 역할로 할당되었다.")
        return True
        
    except Exception as e:
        # 오류 발생 시 롤백
        conn.rollback()
        print(f"프로젝트 할당 실패: {e}")
        return False
    finally:
        conn.close()

# 고급 사용 예시
def advanced_query_example():
    # 데이터베이스 설정
    setup_advanced_database()
    
    # JSON 메타데이터와 함께 직원 추가
    employee_id = add_employee_with_metadata(
        "김개발자", 1, 85000, "2023-01-15",
        {
            "skills": ["Python", "SQL", "JavaScript"],
            "education": {
                "degree": "컴퓨터공학 학사",
                "school": "서울대학교",
                "year": 2020
            },
            "contact": {
                "email": "kim@example.com",
                "phone": "010-1234-5678"
            }
        }
    )
    
    # 부서별 통계 조회
    stats = get_department_statistics()
    print("부서별 통계:")
    for dept in stats:
        print(f"{dept['name']}: 직원 수 {dept['employee_count']}, 평균 급여 {dept['avg_salary']}")
    
    # 특정 기술을 가진 직원 검색
    python_devs = search_employees_by_skill("Python")
    print(f"\nPython 기술을 가진 직원 수: {len(python_devs)}")
    
    # 트랜잭션으로 프로젝트 할당
    # 먼저 프로젝트 생성
    conn = get_advanced_connection()
    conn.execute("INSERT INTO projects (name, start_date, end_date) VALUES (?, ?, ?)", 
                 ("웹 개발 프로젝트", "2023-03-01", "2023-12-31"))
    project_id = conn.lastrowid
    conn.commit()
    conn.close()
    
    # 직원을 프로젝트에 할당
    assign_employee_to_project(employee_id, project_id, "백엔드 개발자")
    
    # 직원의 프로젝트 목록 조회
    projects = get_employee_projects(employee_id)
    print(f"\n직원 프로젝트 목록:")
    for proj in projects:
        print(f"{proj['project_name']} ({proj['role']})")
```

✅ **특징:**<br/>
- 복합 조인 쿼리로 여러 테이블 데이터 조회
- 서브쿼리 활용으로 고급 필터링 구현
- JSON 데이터 저장 및 검색 기능
- 집계 함수(COUNT, AVG, SUM, MIN, MAX)를 활용한 통계 처리
- 다대다 관계 모델링 및 쿼리
- 인덱스를 활용한 쿼리 성능 최적화
- 트랜잭션 관리로 데이터 일관성 보장
- PRAGMA 설정으로 SQLite 동작 제어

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

## **5️⃣ 트랜잭션 처리**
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

### 트랜잭션 시작 모드 설정
SQLite는 트랜잭션을 시작할 때 다음 락 모드를 지정할 수 있다(Python `sqlite3`의 `isolation_level` 매개변수도 이 이름을 받는다):
- **DEFERRED**(기본값): 첫 읽기/쓰기 시점까지 락 획득을 미룸
- **IMMEDIATE**: 트랜잭션 시작 시 쓰기 예약(RESERVED) 락 획득
- **EXCLUSIVE**: 독점적 락 획득<br/>

```python
# 트랜잭션 시작 모드 지정
conn = sqlite3.connect('example.db')
conn.execute('BEGIN IMMEDIATE TRANSACTION')
# 작업 수행
conn.commit()
```

<br/>

---

## **6️⃣ SQLite 고급 기능**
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

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 파라미터화된 쿼리 사용
- 트랜잭션 적절히 활용
- 인덱스 생성 고려
- 정기적인 백업
- 에러 처리 구현
- 커넥션 풀링 고려
- 보안 주의 (SQL 인젝션)
- 성능 최적화

<br/>

✅ **상황별 팁:**<br/>

1. **동시성 처리**: SQLite는 여러 프로세스가 동시에 읽을 수 있지만, 쓰기는 한 번에 하나만 가능하다. 많은 동시 쓰기가 필요한 경우 대기 시간을 관리한다.

2. **트랜잭션 활용**: 여러 작업을 한 번에 처리해야 할 때는 항상 트랜잭션을 사용하여 데이터 일관성을 유지한다.

3. **WAL 모드 사용**: Write-Ahead Logging 모드는 읽기 작업과 쓰기 작업의 충돌을 줄여 성능을 향상시킨다.
   ```python
   conn = sqlite3.connect('example.db')
   conn.execute('PRAGMA journal_mode=WAL')
   ```

4. **인덱스 관리**: 자주 검색하는 열에는 인덱스를 생성하되, 너무 많은 인덱스는 쓰기 성능을 저하시킬 수 있다.

5. **파라미터화된 쿼리 사용**: SQL 인젝션 방지와 성능 향상을 위해 항상 파라미터화된 쿼리를 사용한다.

6. **확장 기능 활용**: FTS, JSON, R-Tree 등의 확장 기능을 적절히 활용하여 애플리케이션 기능을 강화한다.

7. **메모리 데이터베이스 활용**: 임시 작업이나 테스트에는 `:memory:`를 사용하여 메모리에서 작업하면 속도가 빠르다.

8. **주기적 VACUUM**: 데이터베이스 파일 크기를 최적화하기 위해 주기적으로 `VACUUM` 명령을 실행한다. 

<br/>

---
