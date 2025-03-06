# 파이썬 XML 처리

## 1. XML 기초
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

## 2. XML 파일 처리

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

## 3. XML 요소 조작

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

## 4. XPath 사용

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

## 5. XML 검증

```python
import xmlschema

def validate_xml(xml_file, schema_file):
    try:
        schema = xmlschema.XMLSchema(schema_file)
        return schema.is_valid(xml_file)
    except Exception as e:
        print(f"검증 실패: {e}")
        return False

# XML Schema 예시
'''
<?xml version="1.0" encoding="UTF-8"?>
<xs:schema xmlns:xs="http://www.w3.org/2001/XMLSchema">
    <xs:element name="person">
        <xs:complexType>
            <xs:sequence>
                <xs:element name="name" type="xs:string"/>
                <xs:element name="age" type="xs:integer"/>
            </xs:sequence>
        </xs:complexType>
    </xs:element>
</xs:schema>
'''
```

## 6. 실용적인 예제

### XML 설정 파일 관리
```python
class XMLConfig:
    def __init__(self, file_path):
        self.file_path = file_path
        self.tree = None
        self.root = None
        self.load_config()
    
    def load_config(self):
        try:
            self.tree = ET.parse(self.file_path)
            self.root = self.tree.getroot()
        except FileNotFoundError:
            self.create_default_config()
    
    def create_default_config(self):
        self.root = ET.Element('config')
        
        # 데이터베이스 설정
        db = ET.SubElement(self.root, 'database')
        ET.SubElement(db, 'host').text = 'localhost'
        ET.SubElement(db, 'port').text = '5432'
        
        self.tree = ET.ElementTree(self.root)
        self.save_config()
    
    def save_config(self):
        self.tree.write(self.file_path, encoding='utf-8', 
                       xml_declaration=True)
    
    def get_value(self, path):
        element = self.root.find(path)
        return element.text if element is not None else None
```

### RSS 피드 파서
```python
import requests

class RSSParser:
    def __init__(self, url):
        self.url = url
    
    def fetch_feed(self):
        try:
            response = requests.get(self.url)
            return ET.fromstring(response.content)
        except Exception as e:
            print(f"피드 가져오기 실패: {e}")
            return None
    
    def parse_items(self):
        root = self.fetch_feed()
        if root is None:
            return []
        
        items = []
        for item in root.findall('.//item'):
            items.append({
                'title': item.find('title').text,
                'link': item.find('link').text,
                'description': item.find('description').text,
                'pubDate': item.find('pubDate').text
            })
        return items
```

## 7. 성능 최적화

```python
from lxml import etree  # 더 빠른 XML 처리

def process_large_xml(file_path):
    # 이터레이티브 파싱
    context = etree.iterparse(file_path, events=('end',))
    
    for event, elem in context:
        if elem.tag == 'item':
            # 요소 처리
            process_element(elem)
            
            # 메모리 정리
            elem.clear()
            
        # 부모 요소의 참조 제거
        while elem.getprevious() is not None:
            del elem.getparent()[0]
```

## 주요 팁
- lxml 사용 고려 (성능)
- 네임스페이스 처리 주의
- 메모리 관리 (큰 파일)
- 보안 취약점 주의
- 인코딩 지정 (UTF-8)
- 스키마 검증 활용
- 에러 처리 구현
