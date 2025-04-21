# Python RabbitMQ 개념 정리

---

## **1️⃣ 기본 연결**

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

✅ **특징:**
- 연결 설정
- 인증 관리
- 채널 생성

<br/>

---

## **2️⃣ 기본 메시징**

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

✅ **특징:**
- 메시지 발행
- 메시지 소비
- QoS 설정

<br/>

---

## **3️⃣ 고급 메시징 패턴**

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

✅ **특징:**
- 교환기 유형
- 라우팅 설정
- 메시지 패턴

<br/>

---

## **4️⃣ 메시지 처리와 확인**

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
```

✅ **특징:**
- 메시지 처리
- 오류 처리
- 재시도 로직

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 연결 관리
- 오류 처리
- 메시지 지속성
- 큐 설계
- 교환기 선택
- 성능 최적화
- 모니터링
- 보안 설정

<br/>

---