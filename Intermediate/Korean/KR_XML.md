# Python XML 처리 개념 정리

---

## **1️⃣ XML 기초**

XML(eXtensible Markup Language)은 데이터를 구조화하여 저장하고 전송하는 데 사용되는 마크업 언어입니다.

```python
import xml.etree.ElementTree as ET

# XML 문자열 파싱
xml_string = '''
<root>
    <person>
        <name>John</name>
        <age>30</age>
    </person>
</root>
'''

tree = ET.fromstring(xml_string)
print(tree.find('person/name').text)  # John
```

✅ **특징:**
- 계층적 구조
- 태그 기반
- 유니코드 지원

<br/>

---

## **2️⃣ XML 파일 처리**

```python
# XML 파일 읽기
tree = ET.parse('data.xml')
root = tree.getroot()

# XML 파일 쓰기
def create_xml():
    root = ET.Element('root')
    child = ET.SubElement(root, 'child')
    child.text = 'Hello, World!'
    
    tree = ET.ElementTree(root)
    tree.write('output.xml', encoding='utf-8', xml_declaration=True)
```

✅ **특징:**
- 파일 읽기/쓰기
- 트리 구조 처리
- 인코딩 지원

<br/>

---

## **3️⃣ XML 요소 조작**

```python
# 요소 생성과 속성 설정
def create_person(name, age):
    person = ET.Element('person')
    
    name_elem = ET.SubElement(person, 'name')
    name_elem.text = name
    
    age_elem = ET.SubElement(person, 'age')
    age_elem.text = str(age)
    
    person.set('id', '1')  # 속성 추가
    
    return person

# 요소 검색
def find_elements(root):
    # 모든 person 요소 찾기
    for person in root.findall('person'):
        name = person.find('name').text
        age = person.find('age').text
        print(f'이름: {name}, 나이: {age}')
```

✅ **특징:**
- 요소 생성
- 속성 관리
- 요소 검색

<br/>

---

## **4️⃣ XPath 사용**

```python
# XPath로 요소 찾기
def xpath_examples(root):
    # 모든 name 요소 찾기
    names = root.findall('.//name')
    
    # 특정 속성을 가진 요소 찾기
    results = root.findall(".//person[@type='student']")
    
    # 조건을 만족하는 요소 찾기
    adults = root.findall(".//person[age>18]")
```

✅ **특징:**
- XPath 쿼리
- 복잡한 검색
- 조건부 검색

---

## **5️⃣ XML 검증**

```python
import xmlschema

def validate_xml(xml_file, schema_file):
    try:
        schema = xmlschema.XMLSchema(schema_file)
        return schema.is_valid(xml_file)
    except Exception as e:
        print(f"검증 실패: {e}")
        return False
```

✅ **특징:**
- 스키마 검증
- 에러 처리
- 데이터 유효성

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 적절한 인코딩 사용
- 보안 취약점 주의
- 네임스페이스 처리
- 메모리 관리
- 에러 처리 구현
- 스키마 검증 활용
- 성능 최적화
- 코드 가독성 유지

<br/>

---