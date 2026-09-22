# Python GraphQL 개념 정리

---

## **1️⃣ GraphQL 기초**

GraphQL은 API용 쿼리 언어이자, 기존 데이터로 그 쿼리를 처리하는 런타임이다.<br/>

```python
import graphene
from flask import Flask
from flask_graphql import GraphQLView
from graphql import GraphQLError

# 스키마 정의
class User(graphene.ObjectType):
    id = graphene.ID(required=True)
    name = graphene.String(required=True)
    email = graphene.String(required=True)
    age = graphene.Int()
    is_active = graphene.Boolean(default_value=True)

# 쿼리 정의
class Query(graphene.ObjectType):
    # 단일 사용자 조회
    user = graphene.Field(
        User, 
        id=graphene.ID(required=True),
        description="ID로 사용자 조회"
    )
    
    # 모든 사용자 조회
    all_users = graphene.List(
        User,
        limit=graphene.Int(default_value=10),
        description="모든 사용자 목록 조회"
    )
    
    # 이름으로 사용자 검색
    search_users = graphene.List(
        User,
        name=graphene.String(required=True),
        description="이름으로 사용자 검색"
    )
    
    def resolve_user(self, info, id):
        # 데이터베이스에서 사용자 조회 (가상 함수)
        user = get_user_by_id(id)
        if not user:
            raise GraphQLError(f"ID {id}인 사용자를 찾을 수 없습니다")
        return user
    
    def resolve_all_users(self, info, limit):
        # 모든 사용자 조회 (가상 함수)
        return get_all_users()[:limit]
    
    def resolve_search_users(self, info, name):
        # 이름으로 사용자 검색 (가상 함수)
        return search_users_by_name(name)

# 스키마 생성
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

# GraphQL 쿼리 예시:
"""
query {
  user(id: "1") {
    id
    name
    email
    age
    isActive
  }
}

query {
  allUsers(limit: 5) {
    id
    name
  }
}

query {
  searchUsers(name: "John") {
    id
    name
    email
  }
}
"""
```

<br/>

✅ **특징:**<br/>
- 선언적 데이터 요청
- 타입 시스템
- 단일 엔드포인트
- 필요한 데이터만 요청 가능
- 강력한 개발자 도구
- API 버전 분리 없이 스키마 확장

<br/>

### **GraphQL vs REST 비교:**

GraphQL은 기존 REST API와 다른 접근 방식으로 데이터를 제공한다.<br/>

| 기능 | GraphQL | REST |
|------|---------|------|
| 엔드포인트 | 단일 엔드포인트 | 다중 엔드포인트 |
| 데이터 가져오기 | 필요한 데이터만 | 고정된 데이터 구조 |
| 오버페칭/언더페칭 | 최소화 | 발생 가능성 높음 |
| 버전 관리 | 필드 추가만으로 가능 | 새 버전 필요 |
| 파일 업로드 | 제한적 지원 | 기본 지원 |
| 캐싱 | 복잡함 | 간단함 |

<br/>

---

## **2️⃣ 뮤테이션**

GraphQL에서 데이터를 생성, 수정, 삭제하는 작업을 위한 뮤테이션 구현 방법이다.<br/>

```python
# 입력 타입 정의
class UserInput(graphene.InputObjectType):
    name = graphene.String(required=True)
    email = graphene.String(required=True)
    age = graphene.Int()

# 사용자 생성 뮤테이션
class CreateUser(graphene.Mutation):
    class Arguments:
        user_data = UserInput(required=True)
    
    # 반환 필드
    user = graphene.Field(User)
    success = graphene.Boolean()
    message = graphene.String()
    
    def mutate(self, info, user_data):
        try:
            # 이메일 중복 체크 (가상 함수)
            if email_exists(user_data.email):
                return CreateUser(
                    success=False,
                    message="이미 사용 중인 이메일입니다"
                )
            
            # 사용자 생성 (가상 함수)
            user = create_user(
                name=user_data.name,
                email=user_data.email,
                age=user_data.age
            )
            
            return CreateUser(
                user=user,
                success=True,
                message="사용자가 성공적으로 생성되었습니다"
            )
        except Exception as e:
            return CreateUser(
                success=False,
                message=f"사용자 생성 실패: {str(e)}"
            )

# 사용자 업데이트 뮤테이션
class UpdateUser(graphene.Mutation):
    class Arguments:
        id = graphene.ID(required=True)
        user_data = UserInput(required=True)
    
    user = graphene.Field(User)
    success = graphene.Boolean()
    message = graphene.String()
    
    def mutate(self, info, id, user_data):
        try:
            # 사용자 조회
            user = get_user_by_id(id)
            if not user:
                return UpdateUser(
                    success=False,
                    message=f"ID {id}인 사용자를 찾을 수 없습니다"
                )
            
            # 사용자 업데이트 (가상 함수)
            updated_user = update_user(
                id=id,
                name=user_data.name,
                email=user_data.email,
                age=user_data.age
            )
            
            return UpdateUser(
                user=updated_user,
                success=True,
                message="사용자가 성공적으로 업데이트되었습니다"
            )
        except Exception as e:
            return UpdateUser(
                success=False,
                message=f"사용자 업데이트 실패: {str(e)}"
            )

# 사용자 삭제 뮤테이션
class DeleteUser(graphene.Mutation):
    class Arguments:
        id = graphene.ID(required=True)
    
    success = graphene.Boolean()
    message = graphene.String()
    
    def mutate(self, info, id):
        try:
            # 사용자 존재 확인 및 삭제 (가상 함수)
            if not user_exists(id):
                return DeleteUser(
                    success=False,
                    message=f"ID {id}인 사용자를 찾을 수 없습니다"
                )
            
            # 사용자 삭제
            delete_user(id)
            
            return DeleteUser(
                success=True,
                message="사용자가 성공적으로 삭제되었습니다"
            )
        except Exception as e:
            return DeleteUser(
                success=False,
                message=f"사용자 삭제 실패: {str(e)}"
            )

# 뮤테이션 루트 타입
class Mutation(graphene.ObjectType):
    create_user = CreateUser.Field(description="새 사용자 생성")
    update_user = UpdateUser.Field(description="기존 사용자 업데이트")
    delete_user = DeleteUser.Field(description="사용자 삭제")

# 스키마 업데이트
schema = graphene.Schema(query=Query, mutation=Mutation)

# 뮤테이션 쿼리 예시:
"""
mutation {
  createUser(userData: {
    name: "홍길동",
    email: "hong@example.com",
    age: 30
  }) {
    user {
      id
      name
      email
    }
    success
    message
  }
}

mutation {
  updateUser(
    id: "1",
    userData: {
      name: "홍길동",
      email: "hong.updated@example.com"
    }
  ) {
    user {
      id
      name
      email
    }
    success
    message
  }
}

mutation {
  deleteUser(id: "1") {
    success
    message
  }
}
"""
```

<br/>

✅ **특징:**<br/>
- 데이터 수정
- 인자 검증
- 응답 타입 정의
- 트랜잭션 처리
- 에러 핸들링
- 입력 타입 재사용

<br/>

---

## **3️⃣ 관계 정의**

GraphQL에서 객체 간의 관계를 정의하고 중첩 쿼리를 처리하는 방법이다.<br/>

```python
# Post 타입 정의
class Post(graphene.ObjectType):
    id = graphene.ID(required=True)
    title = graphene.String(required=True)
    content = graphene.String(required=True)
    created_at = graphene.DateTime(required=True)
    is_published = graphene.Boolean(default_value=False)
    author = graphene.Field(lambda: User)
    comments = graphene.List(lambda: Comment)
    
    def resolve_author(self, info):
        # 게시물 작성자 조회 (가상 함수)
        return get_user_by_id(self.author_id)
    
    def resolve_comments(self, info):
        # 게시물에 대한 댓글 조회 (가상 함수)
        return get_comments_by_post_id(self.id)

# Comment 타입 정의
class Comment(graphene.ObjectType):
    id = graphene.ID(required=True)
    content = graphene.String(required=True)
    created_at = graphene.DateTime(required=True)
    author = graphene.Field(lambda: User)
    post = graphene.Field(Post)
    
    def resolve_author(self, info):
        # 댓글 작성자 조회 (가상 함수)
        return get_user_by_id(self.author_id)
    
    def resolve_post(self, info):
        # 댓글이 달린 게시물 조회 (가상 함수)
        return get_post_by_id(self.post_id)

# User 타입 확장
class User(graphene.ObjectType):
    id = graphene.ID(required=True)
    name = graphene.String(required=True)
    email = graphene.String(required=True)
    age = graphene.Int()
    is_active = graphene.Boolean(default_value=True)
    posts = graphene.List(Post)
    comments = graphene.List(Comment)
    
    def resolve_posts(self, info):
        # 사용자가 작성한 게시물 조회 (가상 함수)
        return get_posts_by_user_id(self.id)
    
    def resolve_comments(self, info):
        # 사용자가 작성한 댓글 조회 (가상 함수)
        return get_comments_by_user_id(self.id)

# 쿼리 확장
class Query(graphene.ObjectType):
    # 기존 사용자 쿼리...
    
    # 단일 게시물 조회
    post = graphene.Field(
        Post, 
        id=graphene.ID(required=True),
        description="ID로 게시물 조회"
    )
    
    # 게시물 목록 조회
    all_posts = graphene.List(
        Post,
        limit=graphene.Int(default_value=10),
        offset=graphene.Int(default_value=0),
        description="게시물 목록 조회"
    )
    
    # 게시물 검색
    search_posts = graphene.List(
        Post,
        keyword=graphene.String(required=True),
        description="키워드로 게시물 검색"
    )
    
    def resolve_post(self, info, id):
        # 단일 게시물 조회 (가상 함수)
        return get_post_by_id(id)
    
    def resolve_all_posts(self, info, limit, offset):
        # 게시물 목록 조회 (가상 함수)
        return get_all_posts()[offset:offset+limit]
    
    def resolve_search_posts(self, info, keyword):
        # 키워드로 게시물 검색 (가상 함수)
        return search_posts_by_keyword(keyword)

# Post 생성 뮤테이션
class CreatePost(graphene.Mutation):
    class Arguments:
        title = graphene.String(required=True)
        content = graphene.String(required=True)
        author_id = graphene.ID(required=True)
    
    post = graphene.Field(Post)
    success = graphene.Boolean()
    message = graphene.String()
    
    def mutate(self, info, title, content, author_id):
        try:
            # 작성자 확인 (가상 함수)
            author = get_user_by_id(author_id)
            if not author:
                return CreatePost(
                    success=False,
                    message=f"작성자 ID {author_id}를 찾을 수 없습니다"
                )
            
            # 게시물 생성 (가상 함수)
            post = create_post(
                title=title,
                content=content,
                author_id=author_id
            )
            
            return CreatePost(
                post=post,
                success=True,
                message="게시물이 성공적으로 생성되었습니다"
            )
        except Exception as e:
            return CreatePost(
                success=False,
                message=f"게시물 생성 실패: {str(e)}"
            )

# 뮤테이션 확장
class Mutation(graphene.ObjectType):
    # 기존 사용자 뮤테이션...
    create_post = CreatePost.Field(description="새 게시물 생성")

# 관계 쿼리 예시:
"""
query {
  user(id: "1") {
    id
    name
    posts {
      id
      title
      comments {
        content
        author {
          name
        }
      }
    }
  }
}

query {
  post(id: "1") {
    title
    content
    author {
      name
      email
      posts {
        title
      }
    }
    comments {
      content
      author {
        name
      }
    }
  }
}
"""
```

<br/>

✅ **특징:**<br/>
- 객체 간 관계
- 중첩 쿼리
- 리졸버 함수
- 순환 참조 처리
- 양방향 관계
- 데이터 그래프 탐색

<br/>

---

## **4️⃣ 데이터 로더**

GraphQL 애플리케이션에서 N+1 쿼리 문제를 해결하고 성능을 최적화하는 방법이다.<br/>

```python
from promise import Promise
from promise.dataloader import DataLoader
import asyncio

# 사용자 데이터 로더
class UserLoader(DataLoader):
    def batch_load_fn(self, keys):
        # 단일 쿼리로 여러 사용자 조회 (가상 함수)
        users = get_users_by_ids(keys)
        
        # ID별로 사용자 매핑
        user_map = {str(user.id): user for user in users}
        
        # 요청한 순서대로 사용자 반환
        return Promise.resolve([
            user_map.get(str(key), None) for key in keys
        ])

# 게시물 데이터 로더
class PostLoader(DataLoader):
    def batch_load_fn(self, keys):
        # 단일 쿼리로 여러 사용자의 게시물 조회 (가상 함수)
        posts = get_posts_by_user_ids(keys)
        
        # 사용자 ID별로 게시물 그룹화
        posts_by_user = {}
        for key in keys:
            posts_by_user[str(key)] = []
        
        for post in posts:
            user_id = str(post.user_id)
            if user_id in posts_by_user:
                posts_by_user[user_id].append(post)
        
        # 각 사용자 ID에 대한 게시물 목록 반환
        return Promise.resolve([
            posts_by_user.get(str(key), []) for key in keys
        ])

# 댓글 데이터 로더
class CommentLoader(DataLoader):
    def batch_load_fn(self, keys):
        # 단일 쿼리로 여러 게시물의 댓글 조회 (가상 함수)
        comments = get_comments_by_post_ids(keys)
        
        # 게시물 ID별로 댓글 그룹화
        comments_by_post = {}
        for key in keys:
            comments_by_post[str(key)] = []
        
        for comment in comments:
            post_id = str(comment.post_id)
            if post_id in comments_by_post:
                comments_by_post[post_id].append(comment)
        
        # 각 게시물 ID에 대한 댓글 목록 반환
        return Promise.resolve([
            comments_by_post.get(str(key), []) for key in keys
        ])

# GraphQL 컨텍스트에 로더 추가
def get_context():
    return {
        'user_loader': UserLoader(),
        'post_loader': PostLoader(),
        'comment_loader': CommentLoader()
    }

# 데이터 로더를 사용하는 리졸버
class User(graphene.ObjectType):
    # 필드 정의...
    
    def resolve_posts(self, info):
        # 데이터 로더를 사용하여 게시물 조회
        return info.context['post_loader'].load(self.id)

class Post(graphene.ObjectType):
    # 필드 정의...
    
    def resolve_author(self, info):
        # 데이터 로더를 사용하여 작성자 조회
        return info.context['user_loader'].load(self.author_id)
    
    def resolve_comments(self, info):
        # 데이터 로더를 사용하여 댓글 조회
        return info.context['comment_loader'].load(self.id)

# Flask에 GraphQL 뷰 추가 (컨텍스트 포함)
app.add_url_rule(
    '/graphql',
    view_func=GraphQLView.as_view(
        'graphql',
        schema=schema,
        graphiql=True,
        get_context=get_context
    )
)

# 데이터 로더 성능 비교 예제
async def performance_test():
    # 데이터 로더 없이 100명의 사용자와 각 게시물 조회
    start_time = time.time()
    for user_id in range(1, 101):
        user = get_user_by_id(user_id)  # 1 쿼리
        posts = get_posts_by_user_id(user_id)  # 1 쿼리
        for post in posts:
            comments = get_comments_by_post_id(post.id)  # N 쿼리
    no_loader_time = time.time() - start_time
    
    # 데이터 로더를 사용하여 동일한 데이터 조회
    start_time = time.time()
    loader_context = get_context()
    user_promises = [loader_context['user_loader'].load(i) for i in range(1, 101)]
    users = await Promise.all(user_promises)  # 1 쿼리
    
    post_promises = []
    for user in users:
        post_promises.append(loader_context['post_loader'].load(user.id))
    all_posts = await Promise.all(post_promises)  # 1 쿼리
    
    comment_promises = []
    for posts in all_posts:
        for post in posts:
            comment_promises.append(loader_context['comment_loader'].load(post.id))
    all_comments = await Promise.all(comment_promises)  # 1 쿼리
    
    loader_time = time.time() - start_time
    
    print(f"데이터 로더 없이: {no_loader_time}초")
    print(f"데이터 로더 사용: {loader_time}초")
```

<br/>

✅ **특징:**<br/>
- 배치 로딩
- 캐싱
- N+1 문제 해결
- 로드 최적화
- 메모리 효율
- 요청 중복 제거

<br/>

---

## **5️⃣ 구독**

실시간 업데이트를 위한 GraphQL 구독 시스템 구현 방법이다.<br/>

```python
import graphene
from graphene_subscriptions.events import CREATED
from graphql_ws.gevent import GeventSubscriptionServer
from flask import Flask
from flask_graphql import GraphQLView
from flask_sockets import Sockets

app = Flask(__name__)
sockets = Sockets(app)
subscription_server = GeventSubscriptionServer(schema)

# 게시물 생성 이벤트 구독
class PostCreatedSubscription(graphene.ObjectType):
    post_created = graphene.Field(Post)
    
    def resolve_post_created(root, info):
        return root.filter(
            lambda event:
                event.operation == CREATED and
                isinstance(event.value, PostModel)
        ).map(lambda event: event.value)

# 댓글 생성 이벤트 구독
class CommentAddedSubscription(graphene.ObjectType):
    comment_added = graphene.Field(
        Comment,
        post_id=graphene.ID(required=True)
    )
    
    def resolve_comment_added(root, info, post_id):
        return root.filter(
            lambda event:
                event.operation == CREATED and
                isinstance(event.value, CommentModel) and
                str(event.value.post_id) == post_id
        ).map(lambda event: event.value)

# 사용자 상태 변경 이벤트 구독
class UserStatusSubscription(graphene.ObjectType):
    user_status_changed = graphene.Field(
        User,
        id=graphene.ID(required=True)
    )
    
    def resolve_user_status_changed(root, info, id):
        return root.filter(
            lambda event:
                isinstance(event.value, UserStatusEvent) and
                str(event.value.user_id) == id
        ).map(lambda event: get_user_by_id(event.value.user_id))

# 구독 루트 타입
class Subscription(graphene.ObjectType):
    post_created = PostCreatedSubscription.Field()
    comment_added = CommentAddedSubscription.Field()
    user_status_changed = UserStatusSubscription.Field()

# 스키마 확장
schema = graphene.Schema(
    query=Query,
    mutation=Mutation,
    subscription=Subscription
)

# 웹소켓 설정
@sockets.route('/graphql')
def graphql_ws(ws):
    subscription_server.handle(ws)
    return []

# 이벤트 발행 예제 (게시물 생성)
def publish_post_created(post):
    event = PostCreatedEvent(post)
    subscription_manager.publish(event)

# 이벤트 발행 예제 (댓글 추가)
def publish_comment_added(comment):
    event = CommentCreatedEvent(comment)
    subscription_manager.publish(event)

# 클라이언트 구독 예제 (JavaScript)
"""
const client = new SubscriptionClient('ws://localhost:5000/graphql', {
  reconnect: true
});

// 새 게시물 구독
const postSubscription = client.request({
  query: `
    subscription {
      postCreated {
        post {
          id
          title
          author {
            name
          }
        }
      }
    }
  `
}).subscribe({
  next(data) {
    console.log('새 게시물:', data.postCreated.post);
  }
});

// 특정 게시물의 새 댓글 구독
const commentSubscription = client.request({
  query: `
    subscription($postId: ID!) {
      commentAdded(postId: $postId) {
        id
        content
        author {
          name
        }
      }
    }
  `,
  variables: {
    postId: "1"
  }
}).subscribe({
  next(data) {
    console.log('새 댓글:', data.commentAdded);
  }
});
"""
```

<br/>

✅ **특징:**<br/>
- 실시간 업데이트
- 이벤트 기반
- 웹소켓 지원
- 필터링 기능
- 인증 통합
- 클라이언트 관리

<br/>

---

## **6️⃣ 인증과 권한**

GraphQL API에서 인증 및 권한 관리를 구현하는 방법이다.<br/>

```python
import graphene
from flask import Flask, request, g
from flask_graphql import GraphQLView
from graphql import GraphQLError
import jwt
from functools import wraps

app = Flask(__name__)
app.config['SECRET_KEY'] = 'your-secret-key'

# 인증 데코레이터
def login_required(func):
    @wraps(func)
    def wrapper(self, info, *args, **kwargs):
        if not info.context.get('user'):
            raise GraphQLError('이 작업을 수행하려면 로그인이 필요합니다')
        return func(self, info, *args, **kwargs)
    return wrapper

# 권한 데코레이터
def admin_required(func):
    @wraps(func)
    def wrapper(self, info, *args, **kwargs):
        user = info.context.get('user')
        if not user:
            raise GraphQLError('이 작업을 수행하려면 로그인이 필요합니다')
        if not user.get('is_admin'):
            raise GraphQLError('이 작업을 수행할 권한이 없습니다')
        return func(self, info, *args, **kwargs)
    return wrapper

# 로그인 뮤테이션
class Login(graphene.Mutation):
    class Arguments:
        username = graphene.String(required=True)
        password = graphene.String(required=True)
    
    token = graphene.String()
    success = graphene.Boolean()
    message = graphene.String()
    
    def mutate(self, info, username, password):
        # 사용자 인증 (가상 함수)
        user = authenticate_user(username, password)
        if not user:
            return Login(
                success=False,
                message="유효하지 않은 사용자 이름 또는 비밀번호입니다"
            )
        
        # JWT 토큰 생성
        token = jwt.encode({
            'user_id': user.id,
            'username': user.username,
            'is_admin': user.is_admin
        }, app.config['SECRET_KEY'], algorithm='HS256')
        
        return Login(
            token=token,
            success=True,
            message="로그인 성공"
        )

# 사용자 등록 뮤테이션
class Register(graphene.Mutation):
    class Arguments:
        username = graphene.String(required=True)
        email = graphene.String(required=True)
        password = graphene.String(required=True)
    
    user = graphene.Field(User)
    success = graphene.Boolean()
    message = graphene.String()
    
    def mutate(self, info, username, email, password):
        # 사용자 이름 및 이메일 중복 확인 (가상 함수)
        if username_exists(username):
            return Register(
                success=False,
                message="이미 사용 중인 사용자 이름입니다"
            )
        
        if email_exists(email):
            return Register(
                success=False,
                message="이미 사용 중인 이메일입니다"
            )
        
        # 사용자 생성 (가상 함수)
        user = create_user(
            username=username,
            email=email,
            password=password  # 실제로는 비밀번호 해싱 필요
        )
        
        return Register(
            user=user,
            success=True,
            message="사용자 등록 성공"
        )

# 보호된 뮤테이션
class UpdateProfile(graphene.Mutation):
    class Arguments:
        name = graphene.String()
        email = graphene.String()
    
    user = graphene.Field(User)
    success = graphene.Boolean()
    
    @login_required
    def mutate(self, info, **kwargs):
        user_id = info.context['user']['user_id']
        user = get_user_by_id(user_id)
        
        # 사용자 정보 업데이트
        if 'name' in kwargs:
            user.name = kwargs['name']
        if 'email' in kwargs:
            user.email = kwargs['email']
        
        user.save()
        return UpdateProfile(user=user, success=True)

# 관리자 전용 뮤테이션
class DeleteUser(graphene.Mutation):
    class Arguments:
        user_id = graphene.ID(required=True)
    
    success = graphene.Boolean()
    message = graphene.String()
    
    @admin_required
    def mutate(self, info, user_id):
        # 사용자 삭제 (가상 함수)
        user = get_user_by_id(user_id)
        if not user:
            return DeleteUser(
                success=False,
                message=f"ID {user_id}인 사용자를 찾을 수 없습니다"
            )
        
        delete_user(user_id)
        return DeleteUser(
            success=True,
            message="사용자가 성공적으로 삭제되었습니다"
        )

# 뮤테이션 루트 타입 확장
class Mutation(graphene.ObjectType):
    login = Login.Field()
    register = Register.Field()
    update_profile = UpdateProfile.Field()
    delete_user = DeleteUser.Field()
    # 기타 뮤테이션...

# 인증된 사용자 조회 필드 (자신의 정보)
class Query(graphene.ObjectType):
    me = graphene.Field(User)
    
    @login_required
    def resolve_me(self, info):
        user_id = info.context['user']['user_id']
        return get_user_by_id(user_id)
    
    # 기타 쿼리...

# 인증 미들웨어
def auth_middleware():
    auth_header = request.headers.get('Authorization')
    if auth_header:
        try:
            # Bearer 토큰에서 JWT 추출
            token = auth_header.split('Bearer ')[1]
            payload = jwt.decode(token, app.config['SECRET_KEY'], algorithms=['HS256'])
            g.user = payload
        except (jwt.DecodeError, IndexError):
            g.user = None
    else:
        g.user = None

# 컨텍스트 함수
def get_context():
    return {
        'user': getattr(g, 'user', None),
        # 기타 컨텍스트 데이터...
    }

# GraphQL 뷰 등록 (인증 미들웨어 및 컨텍스트 포함)
@app.before_request
def before_request():
    auth_middleware()

app.add_url_rule(
    '/graphql',
    view_func=GraphQLView.as_view(
        'graphql',
        schema=schema,
        graphiql=True,
        get_context=get_context
    )
)
```

<br/>

✅ **특징:**<br/>
- JWT 인증
- 역할 기반 권한
- 미들웨어 활용
- 데코레이터 패턴
- 컨텍스트 활용
- 보안 토큰 관리

<br/>

---

## **주요 팁**

✅ **모범 사례:**<br/>
- **스키마 설계 신중히**: 타입, 필드, 관계를 도메인 모델에 맞게 설계하고 일관된 네이밍 규칙 적용
- **N+1 문제 해결**: DataLoader로 배치 로딩하여 불필요한 데이터베이스 쿼리 최소화
- **데이터 로더 활용**: 캐싱과 배치 처리로 성능 최적화 및 서버 부하 감소
- **인증/권한 처리**: JWT나 세션 기반 인증을 구현하고 필드 및 뮤테이션 별 권한 확인
- **에러 처리 표준화**: 일관된 오류 형식 및 코드를 사용하여 클라이언트 개발 편의성 향상
- **성능 최적화**: 복잡한 쿼리 제한, 쿼리 복잡도 분석 및 캐싱 전략 구현
- **문서화**: 스키마에 설명을 포함하고 예제 쿼리 제공하여 API 사용성 향상
- **테스트 작성**: 단위 테스트 및 통합 테스트로 스키마 변경 시 안정성 보장
- **쿼리 복잡도 제한**: 깊이, 중첩, 노드 수 등을 제한하여 서버 과부하 방지
- **파일 업로드 처리**: multipart/form-data 요청을 처리하는 별도 엔드포인트 구현
- **디버깅 도구 활용**: Apollo Studio나 GraphiQL로 API 테스트 및 성능 분석
- **버전 관리 전략**: 필드 추가는 안전하지만 필드 제거/변경은 점진적으로 진행
- **배치 처리**: 여러 뮤테이션을 단일 요청으로 처리하여 네트워크 오버헤드 감소
- **스키마 분할**: 모듈화된 스키마로 대규모 API 관리 및 협업 가능성 향상
- **로깅 및 모니터링**: 쿼리 성능, 오류율 및 사용 패턴을 추적하여 지속적 개선

<br/>

---