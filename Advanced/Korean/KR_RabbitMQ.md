# RabbitMQ with Python

## 1. 기본 연결

```python
import pika
from typing import Optional, Callable
import json

class RabbitMQClient:
    def __init__(
        self,
        host: str = 'localhost',
        port: int = 5672,
        username: str = 'guest',
        password: str = 'guest'
    ):
        self.credentials = pika.PlainCredentials(username, password)
        self.parameters = pika.ConnectionParameters(
            host=host,
            port=port,
            credentials=self.credentials
        )
        
    def create_connection(self):
        """RabbitMQ 연결 생성"""
        return pika.BlockingConnection(self.parameters)
    
    def create_channel(self):
        """채널 생성"""
        connection = self.create_connection()
        return connection.channel()
```

## 2. 기본 메시징

```python
class RabbitMQProducer:
    def __init__(self, client: RabbitMQClient):
        self.client = client
    
    def publish(
        self,
        queue_name: str,
        message: dict,
        durable: bool = True
    ):
        """메시지 발행"""
        channel = self.client.create_channel()
        
        # 큐 선언
        channel.queue_declare(queue=queue_name, durable=durable)
        
        # 메시지 발행
        channel.basic_publish(
            exchange='',
            routing_key=queue_name,
            body=json.dumps(message),
            properties=pika.BasicProperties(
                delivery_mode=2  # 메시지 지속성 보장
            )
        )
        
        channel.close()

class RabbitMQConsumer:
    def __init__(self, client: RabbitMQClient):
        self.client = client
    
    def consume(
        self,
        queue_name: str,
        callback: Callable,
        durable: bool = True
    ):
        """메시지 소비"""
        channel = self.client.create_channel()
        
        # 큐 선언
        channel.queue_declare(queue=queue_name, durable=durable)
        
        # QoS 설정
        channel.basic_qos(prefetch_count=1)
        
        # 콜백 설정
        channel.basic_consume(
            queue=queue_name,
            on_message_callback=callback
        )
        
        print(f"Waiting for messages in {queue_name}...")
        channel.start_consuming()
```

## 3. 고급 메시징 패턴

```python
class RabbitMQExchange:
    def __init__(self, client: RabbitMQClient):
        self.client = client
    
    def setup_fanout(self, exchange_name: str):
        """팬아웃 교환기 설정"""
        channel = self.client.create_channel()
        channel.exchange_declare(
            exchange=exchange_name,
            exchange_type='fanout'
        )
        return channel
    
    def setup_direct(self, exchange_name: str):
        """다이렉트 교환기 설정"""
        channel = self.client.create_channel()
        channel.exchange_declare(
            exchange=exchange_name,
            exchange_type='direct'
        )
        return channel
    
    def setup_topic(self, exchange_name: str):
        """토픽 교환기 설정"""
        channel = self.client.create_channel()
        channel.exchange_declare(
            exchange=exchange_name,
            exchange_type='topic'
        )
        return channel
```

## 4. 메시지 처리와 확인

```python
class MessageHandler:
    @staticmethod
    def process_message(
        channel,
        method,
        properties,
        body
    ):
        """메시지 처리 기본 핸들러"""
        try:
            message = json.loads(body)
            print(f"Received message: {message}")
            
            # 메시지 처리 로직
            
            # 메시지 확인
            channel.basic_ack(delivery_tag=method.delivery_tag)
            
        except Exception as e:
            # 메시지 처리 실패 시 재큐잉
            channel.basic_nack(
                delivery_tag=method.delivery_tag,
                requeue=True
            )
            print(f"Error processing message: {e}")

class MessagePublisher:
    def __init__(self, channel):
        self.channel = channel
    
    def publish_with_confirmation(
        self,
        exchange: str,
        routing_key: str,
        message: dict
    ) -> bool:
        """발행 확인과 함께 메시지 발행"""
        try:
            self.channel.confirm_delivery()
            
            self.channel.basic_publish(
                exchange=exchange,
                routing_key=routing_key,
                body=json.dumps(message),
                properties=pika.BasicProperties(
                    delivery_mode=2
                )
            )
            return True
        except Exception as e:
            print(f"Message publish failed: {e}")
            return False
```

## 5. 오류 처리와 재시도

```python
from functools import wraps
import time

def retry_connection(max_retries: int = 3, delay: int = 5):
    """연결 재시도 데코레이터"""
    def decorator(func):
        @wraps(func)
        def wrapper(*args, **kwargs):
            retries = 0
            while retries < max_retries:
                try:
                    return func(*args, **kwargs)
                except pika.exceptions.AMQPConnectionError:
                    retries += 1
                    if retries == max_retries:
                        raise
                    time.sleep(delay)
            return None
        return wrapper
    return decorator

class RobustRabbitMQ:
    def __init__(self, client: RabbitMQClient):
        self.client = client
    
    @retry_connection()
    def safe_publish(
        self,
        queue_name: str,
        message: dict
    ):
        """안전한 메시지 발행"""
        producer = RabbitMQProducer(self.client)
        producer.publish(queue_name, message)
```

## 6. 실용적인 예제

### 작업 큐 시스템
```python
class WorkQueue:
    def __init__(self, client: RabbitMQClient, queue_name: str):
        self.client = client
        self.queue_name = queue_name
    
    def add_task(self, task: dict):
        """작업 추가"""
        producer = RabbitMQProducer(self.client)
        producer.publish(self.queue_name, task)
    
    def process_tasks(self, handler: Callable):
        """작업 처리"""
        def callback(ch, method, properties, body):
            task = json.loads(body)
            try:
                handler(task)
                ch.basic_ack(delivery_tag=method.delivery_tag)
            except Exception as e:
                ch.basic_nack(
                    delivery_tag=method.delivery_tag,
                    requeue=True
                )
                print(f"Task processing failed: {e}")
        
        consumer = RabbitMQConsumer(self.client)
        consumer.consume(self.queue_name, callback)
```

### 이벤트 발행/구독 시스템
```python
class EventSystem:
    def __init__(self, client: RabbitMQClient):
        self.client = client
        self.exchange_name = 'events'
    
    def setup(self):
        """이벤트 시스템 설정"""
        exchange = RabbitMQExchange(self.client)
        return exchange.setup_topic(self.exchange_name)
    
    def publish_event(self, event_type: str, data: dict):
        """이벤트 발행"""
        channel = self.setup()
        publisher = MessagePublisher(channel)
        
        return publisher.publish_with_confirmation(
            self.exchange_name,
            event_type,
            data
        )
    
    def subscribe_to_events(
        self,
        event_pattern: str,
        handler: Callable
    ):
        """이벤트 구독"""
        channel = self.setup()
        
        result = channel.queue_declare(queue='', exclusive=True)
        queue_name = result.method.queue
        
        channel.queue_bind(
            exchange=self.exchange_name,
            queue=queue_name,
            routing_key=event_pattern
        )
        
        def callback(ch, method, properties, body):
            handler(json.loads(body))
            ch.basic_ack(delivery_tag=method.delivery_tag)
        
        channel.basic_consume(
            queue=queue_name,
            on_message_callback=callback
        )
        
        channel.start_consuming()
```

## 7. 주요 팁
- 연결 관리
- 채널 재사용
- 메시지 지속성
- QoS 설정
- 오류 처리
- 재시도 전략
- 모니터링
- 로깅 구성
- 보안 설정
- 확장성 고려
