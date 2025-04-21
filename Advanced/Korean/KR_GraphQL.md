# Python GraphQL 개념 정리

<br/>

---

## **1️⃣ GraphQL 기초**

GraphQL은 API를 위한 쿼리 언어이며, 기존 데이터로 쿼리를 실행하기 위한 런타임입니다.

```python
import graphene
from flask import Flask
from flask_graphql import GraphQLView

# 스키마 정의
class User(graphene.ObjectType):
    id = graphene.ID()
    name = graphene.String()
    email = graphene.String()

class Query(graphene.ObjectType):
    user = graphene.Field(User, id=graphene.ID(required=True))
    
    def resolve_user(self, info, id):
        # 데이터베이스에서 사용자 조회
        return get_user_by_id(id)

schema = graphene.Schema(query=Query)

# Flask 앱에 GraphQL 뷰 추가
app = Flask(__name__)
app.add_url_rule(
    '/graphql',
    view_func=GraphQLView.as_view(
        'graphql',
        schema=schema,
        graphiql=True  # GraphiQL 인터페이스 활성화
    )
)
```

✅ **특징:**
- 선언적 데이터 요청
- 타입 시스템
- 단일 엔드포인트

<br/>

---

## **2️⃣ 뮤테이션**

```python
class CreateUser(graphene.Mutation):
    class Arguments:
        name = graphene.String(required=True)
        email = graphene.String(required=True)
    
    user = graphene.Field(User)
    
    def mutate(self, info, name, email):
        user = create_user(name, email)
        return CreateUser(user=user)

class UpdateUser(graphene.Mutation):
    class Arguments:
        id = graphene.ID(required=True)
        name = graphene.String()
        email = graphene.String()
    
    user = graphene.Field(User)
    
    def mutate(self, info, id, **kwargs):
        user = update_user(id, **kwargs)
        return UpdateUser(user=user)

class Mutation(graphene.ObjectType):
    create_user = CreateUser.Field()
    update_user = UpdateUser.Field()

schema = graphene.Schema(query=Query, mutation=Mutation)
```

✅ **특징:**
- 데이터 수정
- 인자 검증
- 응답 타입 정의

<br/>

---

## **3️⃣ 관계 정의**

```python
class Post(graphene.ObjectType):
    id = graphene.ID()
    title = graphene.String()
    content = graphene.String()
    author = graphene.Field(User)

class User(graphene.ObjectType):
    id = graphene.ID()
    name = graphene.String()
    email = graphene.String()
    posts = graphene.List(Post)
    
    def resolve_posts(self, info):
        return get_user_posts(self.id)

class Query(graphene.ObjectType):
    user = graphene.Field(User, id=graphene.ID(required=True))
    posts = graphene.List(Post)
    
    def resolve_posts(self, info):
        return get_all_posts()
```

✅ **특징:**
- 객체 간 관계
- 중첩 쿼리
- 리졸버 함수

<br/>

---

## **4️⃣ 데이터 로더**

```python
from promise import Promise
from promise.dataloader import DataLoader

class UserLoader(DataLoader):
    def batch_load_fn(self, keys):
        users = get_users_by_ids(keys)
        return Promise.resolve([
            next((user for user in users if user.id == key), None)
            for key in keys
        ])

class PostLoader(DataLoader):
    def batch_load_fn(self, keys):
        posts = get_posts_by_user_ids(keys)
        return Promise.resolve([
            [post for post in posts if post.user_id == key]
            for key in keys
        ])

# 컨텍스트에 로더 추가
def get_context():
    return {
        'user_loader': UserLoader(),
        'post_loader': PostLoader()
    }
```

✅ **특징:**
- 배치 로딩
- 캐싱
- N+1 문제 해결

<br/>

---

## **5️⃣ 구독**

```python
import graphene
from graphene_subscriptions import Subscription

class PostSubscription(Subscription):
    post_created = graphene.Field(Post)
    
    def resolve_post_created(root, info):
        return root.filter(
            lambda event: event.operation == 'post_created'
        )

class Subscription(graphene.ObjectType):
    post_subscription = PostSubscription.Field()
```

✅ **특징:**
- 실시간 업데이트
- 이벤트 기반
- 웹소켓 지원

<br/>

---

## **주요 팁**
✅ **모범 사례:**
- 스키마 설계 신중히
- N+1 문제 해결
- 데이터 로더 활용
- 인증/권한 처리
- 에러 처리 표준화
- 성능 최적화
- 문서화
- 테스트 작성

<br/>

---