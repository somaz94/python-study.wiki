# 파이썬 GraphQL

## 1. GraphQL 기초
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

## 2. 뮤테이션 구현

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

## 3. 관계 정의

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

## 4. 인증과 권한

```python
from graphql import GraphQLError
from functools import wraps

def login_required(func):
    @wraps(func)
    def wrapper(self, info, *args, **kwargs):
        if not info.context.get('user'):
            raise GraphQLError('인증이 필요합니다')
        return func(self, info, *args, **kwargs)
    return wrapper

class PrivateUser(graphene.ObjectType):
    id = graphene.ID()
    name = graphene.String()
    email = graphene.String()
    
    @login_required
    def resolve_email(self, info):
        return self.email

class Mutation(graphene.ObjectType):
    @login_required
    def resolve_create_post(self, info, **kwargs):
        user = info.context['user']
        return create_post(user_id=user.id, **kwargs)
```

## 5. 데이터 로더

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

## 6. 실용적인 예제

### 블로그 API
```python
class Post(graphene.ObjectType):
    id = graphene.ID()
    title = graphene.String()
    content = graphene.String()
    created_at = graphene.DateTime()
    author = graphene.Field(User)
    comments = graphene.List('Comment')
    
    def resolve_author(self, info):
        return info.context['user_loader'].load(self.author_id)
    
    def resolve_comments(self, info):
        return get_post_comments(self.id)

class Comment(graphene.ObjectType):
    id = graphene.ID()
    content = graphene.String()
    created_at = graphene.DateTime()
    author = graphene.Field(User)
    post = graphene.Field(Post)

class CreatePost(graphene.Mutation):
    class Arguments:
        title = graphene.String(required=True)
        content = graphene.String(required=True)
    
    post = graphene.Field(Post)
    
    @login_required
    def mutate(self, info, title, content):
        user = info.context['user']
        post = create_post(
            author_id=user.id,
            title=title,
            content=content
        )
        return CreatePost(post=post)
```

### 페이지네이션 구현
```python
class PostConnection(graphene.Connection):
    class Meta:
        node = Post

class Query(graphene.ObjectType):
    posts = graphene.ConnectionField(
        PostConnection,
        first=graphene.Int(),
        after=graphene.String()
    )
    
    def resolve_posts(self, info, **kwargs):
        return get_paginated_posts(**kwargs)

def get_paginated_posts(first=None, after=None):
    query = Post.query
    
    if after:
        cursor = from_base64(after)
        query = query.filter(Post.id > cursor)
    
    if first:
        query = query.limit(first + 1)
    
    posts = query.all()
    
    has_next_page = len(posts) > first if first else False
    if has_next_page:
        posts = posts[:-1]
    
    return posts
```

### 실시간 구독
```python
import graphene
from graphene_subscriptions import Subscription

class PostSubscription(Subscription):
    post_created = graphene.Field(Post)
    
    def resolve_post_created(root, info):
        return root.filter(
            lambda event:
                event.operation == 'post_created'
        )

class Subscription(graphene.ObjectType):
    post_subscription = PostSubscription.Field()

schema = graphene.Schema(
    query=Query,
    mutation=Mutation,
    subscription=Subscription
)
```

## 7. 주요 팁
- 스키마 설계 신중히
- N+1 문제 해결
- 데이터 로더 활용
- 인증/권한 처리
- 에러 처리 표준화
- 성능 최적화
- 문서화
- 테스트 작성
