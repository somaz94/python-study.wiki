# Python Kafka 개념 정리

---

## **1️⃣ Kafka 기초**

Kafka는 고성능 분산 메시징 시스템이다.<br/>

```python
from kafka import KafkaProducer, KafkaConsumer
from kafka.admin import KafkaAdminClient, NewTopic
from typing import List, Dict, Any
import json

class KafkaConfig:
    def __init__(
        self,
        bootstrap_servers: str = 'localhost:9092',
        client_id: str = 'python-kafka'
    ):
        self.bootstrap_servers = bootstrap_servers
        self.client_id = client_id
    
    def create_admin_client(self) -> KafkaAdminClient:
        """Admin 클라이언트 생성"""
        return KafkaAdminClient(
            bootstrap_servers=self.bootstrap_servers,
            client_id=self.client_id
        )
    
    def create_topic(self, topic_name: str, num_partitions: int = 1):
        """토픽 생성"""
        admin_client = self.create_admin_client()
        topic = NewTopic(
            name=topic_name,
            num_partitions=num_partitions,
            replication_factor=1
        )
        admin_client.create_topics([topic])
```

<br/>

✅ **특징:**<br/>
- 분산 시스템
- 고성능 처리
- 확장성

<br/>

---

## **2️⃣ 프로듀서 구현**

Kafka에 메시지를 발행하는 프로듀서 구현 방법이다.<br/>

```python
class KafkaMessageProducer:
    def __init__(self, config: KafkaConfig):
        self.producer = KafkaProducer(
            bootstrap_servers=config.bootstrap_servers,
            value_serializer=lambda v: json.dumps(v).encode('utf-8'),
            key_serializer=lambda k: k.encode('utf-8') if k else None
        )
    
    def send_message(
        self,
        topic: str,
        value: Dict,
        key: str = None,
        partition: int = None
    ):
        """메시지 전송"""
        future = self.producer.send(
            topic=topic,
            value=value,
            key=key,
            partition=partition
        )
        return future.get(timeout=10)
```

<br/>

✅ **특징:**<br/>
- 비동기 전송
- 직렬화
- 파티셔닝

<br/>

---

## **3️⃣ 컨슈머 구현**

Kafka에서 메시지를 소비하는 컨슈머 구현 방법이다.<br/>

```python
class KafkaMessageConsumer:
    def __init__(
        self,
        config: KafkaConfig,
        topics: List[str],
        group_id: str
    ):
        self.consumer = KafkaConsumer(
            *topics,
            bootstrap_servers=config.bootstrap_servers,
            group_id=group_id,
            auto_offset_reset='earliest',
            enable_auto_commit=True,
            value_deserializer=lambda x: json.loads(x.decode('utf-8'))
        )
    
    def consume_messages(self, handler):
        """메시지 소비"""
        try:
            for message in self.consumer:
                handler(message)
        finally:
            self.close()
```

<br/>

✅ **특징:**<br/>
- 그룹 관리
- 오프셋 관리
- 자동 커밋

<br/>

---

## **4️⃣ 배치 처리**

Kafka 메시지를 여러 건씩 묶어 한 번에 처리하는 방법이다.<br/>

```python
from typing import List, Callable
import time

class KafkaBatchProcessor:
    def __init__(
        self,
        producer: KafkaMessageProducer,
        batch_size: int = 100,
        flush_interval: int = 30
    ):
        self.producer = producer
        self.batch_size = batch_size
        self.flush_interval = flush_interval
        self.messages = []
        self.last_flush = time.time()
    
    def add_message(self, topic: str, message: Dict):
        """메시지 배치에 추가"""
        self.messages.append((topic, message))
        
        if len(self.messages) >= self.batch_size:
            self.flush_batch()
```

<br/>

✅ **특징:**<br/>
- 배치 처리
- 성능 최적화
- 메모리 관리

<br/>

---

## **5️⃣ 스트림 처리**

Kafka 메시지 스트림을 처리하는 방법이다.<br/>

```python
class KafkaStreamProcessor:
    def __init__(
        self,
        input_topic: str,
        output_topic: str,
        config: KafkaConfig,
        group_id: str
    ):
        self.producer = KafkaMessageProducer(config)
        self.consumer = KafkaMessageConsumer(
            config,
            [input_topic],
            group_id
        )
    
    def process_stream(self, transform_func):
        """스트림 처리"""
        def message_handler(message):
            transformed_value = transform_func(message.value)
            self.producer.send_message(
                self.output_topic,
                transformed_value
            )
        
        self.consumer.consume_messages(message_handler)
```

<br/>

✅ **특징:**<br/>
- 실시간 처리
- 변환 파이프라인
- 스트림 연결

<br/>

---

## **주요 팁**
✅ **모범 사례:**<br/>
- 파티션 전략 수립
- 메시지 순서 보장
- 오프셋 관리
- 재시도 처리
- 배치 처리 최적화
- 모니터링 구축
- 에러 처리
- 확장성 고려
- 보안 설정
- 성능 튜닝

<br/>

---