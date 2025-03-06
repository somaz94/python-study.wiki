# Kafka with Python

## 1. 기본 설정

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

## 2. 프로듀서 구현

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
        
        try:
            record_metadata = future.get(timeout=10)
            print(f"Message sent to {record_metadata.topic}:"
                  f"{record_metadata.partition}")
            return True
        except Exception as e:
            print(f"Error sending message: {e}")
            return False
    
    def flush(self):
        """버퍼 비우기"""
        self.producer.flush()
    
    def close(self):
        """프로듀서 종료"""
        self.producer.close()
```

## 3. 컨슈머 구현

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
                try:
                    handler(message)
                    self.consumer.commit()
                except Exception as e:
                    print(f"Error processing message: {e}")
        except Exception as e:
            print(f"Consumer error: {e}")
        finally:
            self.close()
    
    def close(self):
        """컨슈머 종료"""
        self.consumer.close()
```

## 4. 배치 처리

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
        elif time.time() - self.last_flush >= self.flush_interval:
            self.flush_batch()
    
    def flush_batch(self):
        """배치 처리"""
        if not self.messages:
            return
        
        for topic, message in self.messages:
            self.producer.send_message(topic, message)
        
        self.producer.flush()
        self.messages.clear()
        self.last_flush = time.time()
```

## 5. 스트림 처리

```python
from typing import Dict, Any, Callable

class KafkaStreamProcessor:
    def __init__(
        self,
        input_topic: str,
        output_topic: str,
        config: KafkaConfig,
        group_id: str
    ):
        self.input_topic = input_topic
        self.output_topic = output_topic
        self.producer = KafkaMessageProducer(config)
        self.consumer = KafkaMessageConsumer(
            config,
            [input_topic],
            group_id
        )
    
    def process_stream(self, transform_func: Callable[[Dict], Dict]):
        """스트림 처리"""
        def message_handler(message):
            try:
                # 메시지 변환
                transformed_value = transform_func(message.value)
                
                # 결과 전송
                self.producer.send_message(
                    self.output_topic,
                    transformed_value
                )
            except Exception as e:
                print(f"Error processing message: {e}")
        
        self.consumer.consume_messages(message_handler)
```

## 6. 실용적인 예제

### 이벤트 로깅 시스템
```python
import logging
from datetime import datetime

class EventLogger:
    def __init__(self, config: KafkaConfig):
        self.producer = KafkaMessageProducer(config)
        self.topic = 'event_logs'
        
        # 로깅 설정
        logging.basicConfig(level=logging.INFO)
        self.logger = logging.getLogger(__name__)
    
    def log_event(
        self,
        event_type: str,
        data: Dict[str, Any]
    ):
        """이벤트 로깅"""
        event = {
            'timestamp': datetime.now().isoformat(),
            'type': event_type,
            'data': data
        }
        
        success = self.producer.send_message(
            self.topic,
            event
        )
        
        if success:
            self.logger.info(f"Event logged: {event_type}")
        else:
            self.logger.error(f"Failed to log event: {event_type}")
```

### 실시간 모니터링 시스템
```python
class MetricsCollector:
    def __init__(
        self,
        config: KafkaConfig,
        app_name: str
    ):
        self.producer = KafkaMessageProducer(config)
        self.topic = 'metrics'
        self.app_name = app_name
    
    def record_metric(
        self,
        metric_name: str,
        value: float,
        tags: Dict[str, str] = None
    ):
        """메트릭 기록"""
        metric = {
            'timestamp': datetime.now().isoformat(),
            'app': self.app_name,
            'metric': metric_name,
            'value': value,
            'tags': tags or {}
        }
        
        self.producer.send_message(self.topic, metric)

class MetricsProcessor:
    def __init__(
        self,
        config: KafkaConfig,
        group_id: str
    ):
        self.consumer = KafkaMessageConsumer(
            config,
            ['metrics'],
            group_id
        )
        self.metrics_store = {}
    
    def process_metrics(self):
        """메트릭 처리"""
        def handler(message):
            metric = message.value
            key = (
                metric['app'],
                metric['metric'],
                tuple(metric['tags'].items())
            )
            
            if key not in self.metrics_store:
                self.metrics_store[key] = []
            
            self.metrics_store[key].append(
                (metric['timestamp'], metric['value'])
            )
        
        self.consumer.consume_messages(handler)
```

## 7. 주요 팁
- 파티션 전략
- 메시지 순서 보장
- 오프셋 관리
- 재시도 처리
- 배치 처리 최적화
- 모니터링 구축
- 에러 처리
- 확장성 고려
- 보안 설정
- 성능 튜닝
