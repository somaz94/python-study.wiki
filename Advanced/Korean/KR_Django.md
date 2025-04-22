# Python Django 개념 정리

---

## **1️⃣ Django 기초**

Django는 파이썬의 대표적인 웹 프레임워크이다.<br/>

```python
# 프로젝트 생성
django-admin startproject myproject

# 앱 생성
python manage.py startapp myapp

# 서버 실행
python manage.py runserver

# models.py
from django.db import models

class User(models.Model):
    name = models.CharField(max_length=100)
    email = models.EmailField(unique=True)
    created_at = models.DateTimeField(auto_now_add=True)
    
    def __str__(self):
        return self.name
        
    class Meta:
        ordering = ['-created_at']
        verbose_name = '사용자'
        verbose_name_plural = '사용자 목록'
```

<br/>

✅ **특징:**<br/>
- MVC 아키텍처 (Django에서는 MTV 패턴)
- ORM 지원
- 관리자 인터페이스
- 강력한 템플릿 시스템
- 폼 처리 프레임워크

<br/>

### 프로젝트 구조:

```
myproject/
├── manage.py              # 프로젝트 관리 스크립트
├── myproject/             # 프로젝트 설정 패키지
│   ├── __init__.py
│   ├── settings.py        # 프로젝트 설정
│   ├── urls.py            # 루트 URL 설정
│   ├── asgi.py            # ASGI 설정 (비동기)
│   └── wsgi.py            # WSGI 설정 (배포)
└── myapp/                 # 애플리케이션 패키지
    ├── __init__.py
    ├── admin.py           # 관리자 인터페이스
    ├── apps.py            # 앱 설정
    ├── migrations/        # 데이터베이스 마이그레이션
    ├── models.py          # 데이터 모델
    ├── tests.py           # 테스트
    └── views.py           # 뷰 함수/클래스
```

<br/>

---

## **2️⃣ URL 패턴과 뷰**

Django의 URL 라우팅 시스템과 뷰 구현 방법이다.<br/>

```python
# urls.py (프로젝트 레벨)
from django.contrib import admin
from django.urls import path, include

urlpatterns = [
    path('admin/', admin.site.urls),
    path('api/', include('api.urls')),
    path('', include('myapp.urls')),
]

# urls.py (앱 레벨)
from django.urls import path
from . import views

app_name = 'myapp'  # URL 네임스페이스

urlpatterns = [
    path('users/', views.user_list, name='user_list'),
    path('users/<int:pk>/', views.user_detail, name='user_detail'),
    path('users/create/', views.user_create, name='user_create'),
    path('users/<int:pk>/update/', views.user_update, name='user_update'),
    path('users/<int:pk>/delete/', views.user_delete, name='user_delete'),
]

# views.py (함수 기반 뷰)
from django.shortcuts import render, get_object_or_404, redirect
from .models import User
from .forms import UserForm

def user_list(request):
    users = User.objects.all()
    return render(request, 'myapp/user_list.html', {'users': users})

def user_detail(request, pk):
    user = get_object_or_404(User, pk=pk)
    return render(request, 'myapp/user_detail.html', {'user': user})

# views.py (클래스 기반 뷰)
from django.views.generic import ListView, DetailView, CreateView, UpdateView, DeleteView
from django.urls import reverse_lazy

class UserListView(ListView):
    model = User
    template_name = 'myapp/user_list.html'
    context_object_name = 'users'
    paginate_by = 10
    
class UserDetailView(DetailView):
    model = User
    template_name = 'myapp/user_detail.html'
    context_object_name = 'user'
```

<br/>

✅ **특징:**<br/>
- URL 패턴 매칭
- 함수 기반 뷰와 클래스 기반 뷰
- 템플릿 렌더링
- URL 네임스페이스
- 매개변수 캡처

<br/>

### 템플릿 예제:

```html
<!-- templates/myapp/user_list.html -->
{% extends 'base.html' %}

{% block content %}
  <h1>사용자 목록</h1>
  <ul>
    {% for user in users %}
      <li>
        <a href="{% url 'myapp:user_detail' user.pk %}">
          {{ user.name }} ({{ user.email }})
        </a>
      </li>
    {% empty %}
      <li>등록된 사용자가 없습니다.</li>
    {% endfor %}
  </ul>
  
  <a href="{% url 'myapp:user_create' %}" class="btn btn-primary">
    새 사용자 등록
  </a>
  
  {# 페이지네이션 #}
  {% if is_paginated %}
    <div class="pagination">
      {% if page_obj.has_previous %}
        <a href="?page={{ page_obj.previous_page_number }}">이전</a>
      {% endif %}
      
      <span class="current">
        {{ page_obj.number }} / {{ page_obj.paginator.num_pages }}
      </span>
      
      {% if page_obj.has_next %}
        <a href="?page={{ page_obj.next_page_number }}">다음</a>
      {% endif %}
    </div>
  {% endif %}
{% endblock %}
```

<br/>

---

## **3️⃣ 폼과 모델 폼**

Django 폼 시스템을 사용한 데이터 검증과 처리 방법이다.<br/>

```python
# forms.py
from django import forms
from .models import User

class UserForm(forms.ModelForm):
    confirm_email = forms.EmailField(label='이메일 확인')
    
    class Meta:
        model = User
        fields = ['name', 'email']
        widgets = {
            'name': forms.TextInput(attrs={'class': 'form-control'}),
            'email': forms.EmailInput(attrs={'class': 'form-control'}),
        }
        help_texts = {
            'email': '유효한 이메일 주소를 입력하세요.',
        }
    
    def clean_email(self):
        email = self.cleaned_data['email']
        if User.objects.filter(email=email).exists():
            if self.instance.pk is None or self.instance.email != email:
                raise forms.ValidationError('이미 사용 중인 이메일입니다.')
        return email
    
    def clean(self):
        cleaned_data = super().clean()
        email = cleaned_data.get('email')
        confirm_email = cleaned_data.get('confirm_email')
        
        if email and confirm_email and email != confirm_email:
            self.add_error('confirm_email', '이메일 주소가 일치하지 않습니다.')
            
        return cleaned_data

# views.py (폼 사용)
def user_create(request):
    if request.method == 'POST':
        form = UserForm(request.POST)
        if form.is_valid():
            user = form.save()
            return redirect('myapp:user_detail', pk=user.pk)
    else:
        form = UserForm()
    
    return render(request, 'myapp/user_form.html', {'form': form})
```

<br/>

✅ **특징:**<br/>
- 폼 유효성 검사
- CSRF 보호
- 모델 연동
- 위젯 커스터마이징
- 클린 메소드 활용

<br/>

### 템플릿에서 폼 렌더링:

```html
<!-- templates/myapp/user_form.html -->
{% extends 'base.html' %}

{% block content %}
  <h1>{{ user.pk|yesno:'사용자 수정,새 사용자 등록' }}</h1>
  
  <form method="post" novalidate>
    {% csrf_token %}
    
    {% if form.non_field_errors %}
      <div class="alert alert-danger">
        {% for error in form.non_field_errors %}
          {{ error }}
        {% endfor %}
      </div>
    {% endif %}
    
    {% for field in form %}
      <div class="form-group">
        {{ field.label_tag }}
        {{ field }}
        
        {% if field.help_text %}
          <small class="form-text text-muted">
            {{ field.help_text }}
          </small>
        {% endif %}
        
        {% if field.errors %}
          <div class="invalid-feedback">
            {% for error in field.errors %}
              {{ error }}
            {% endfor %}
          </div>
        {% endif %}
      </div>
    {% endfor %}
    
    <button type="submit" class="btn btn-primary">저장</button>
    <a href="{% url 'myapp:user_list' %}" class="btn btn-secondary">취소</a>
  </form>
{% endblock %}
```

---

## **4️⃣ 인증과 권한**

Django의 사용자 인증 시스템과 권한 관리 방법이다.<br/>

```python
# settings.py
INSTALLED_APPS = [
    # ...
    'django.contrib.auth',
    'django.contrib.contenttypes',
    # ...
]

AUTH_USER_MODEL = 'myapp.CustomUser'

# models.py
from django.contrib.auth.models import AbstractUser, BaseUserManager, Permission
from django.db import models

class CustomUserManager(BaseUserManager):
    def create_user(self, email, password=None, **extra_fields):
        if not email:
            raise ValueError('이메일은 필수입니다')
        email = self.normalize_email(email)
        user = self.model(email=email, **extra_fields)
        user.set_password(password)
        user.save(using=self._db)
        return user
        
    def create_superuser(self, email, password=None, **extra_fields):
        extra_fields.setdefault('is_staff', True)
        extra_fields.setdefault('is_superuser', True)
        
        return self.create_user(email, password, **extra_fields)

class CustomUser(AbstractUser):
    username = None  # 기본 username 필드 제거
    email = models.EmailField('이메일 주소', unique=True)
    phone = models.CharField('전화번호', max_length=15, blank=True)
    
    USERNAME_FIELD = 'email'  # 로그인에 사용할 필드
    REQUIRED_FIELDS = []  # createsuperuser 명령 실행 시 요구하는 필드
    
    objects = CustomUserManager()
    
    def __str__(self):
        return self.email

# views.py (로그인과 로그아웃)
from django.contrib.auth import authenticate, login, logout
from django.contrib.auth.decorators import login_required
from django.shortcuts import render, redirect

def login_view(request):
    if request.method == 'POST':
        email = request.POST.get('email')
        password = request.POST.get('password')
        user = authenticate(request, email=email, password=password)
        
        if user is not None:
            login(request, user)
            return redirect('home')
        else:
            error_message = '이메일 또는 비밀번호가 올바르지 않습니다'
    
    return render(request, 'myapp/login.html', locals())

@login_required
def logout_view(request):
    logout(request)
    return redirect('login')
```

<br/>

✅ **특징:**<br/>
- 사용자 인증 시스템
- 커스텀 사용자 모델
- 권한 관리
- 세션 처리
- 비밀번호 해싱

<br/>

### 권한과 데코레이터:

```python
# permissions.py
from django.contrib.auth.mixins import UserPassesTestMixin, LoginRequiredMixin
from django.core.exceptions import PermissionDenied

class StaffRequiredMixin(UserPassesTestMixin):
    def test_func(self):
        return self.request.user.is_staff

# 함수 기반 뷰에서 권한 확인
from django.contrib.auth.decorators import login_required, permission_required

@login_required
def profile_view(request):
    return render(request, 'myapp/profile.html')

@permission_required('myapp.change_user')
def user_update(request, pk):
    # 사용자 업데이트 로직
    pass

# 클래스 기반 뷰에서 권한 확인
from django.contrib.auth.mixins import LoginRequiredMixin, PermissionRequiredMixin

class UserUpdateView(LoginRequiredMixin, PermissionRequiredMixin, UpdateView):
    model = User
    form_class = UserForm
    template_name = 'myapp/user_form.html'
    permission_required = 'myapp.change_user'
    
    def get_success_url(self):
        return reverse_lazy('myapp:user_detail', kwargs={'pk': self.object.pk})
```

<br/>

---

## **5️⃣ REST API와 캐시**

Django에서 RESTful API를 구현하고 성능을 최적화하는 방법이다.<br/>

```python
# settings.py
INSTALLED_APPS = [
    # ...
    'rest_framework',
    'django.contrib.staticfiles',
]

# REST Framework 설정
REST_FRAMEWORK = {
    'DEFAULT_PERMISSION_CLASSES': [
        'rest_framework.permissions.IsAuthenticated',
    ],
    'DEFAULT_AUTHENTICATION_CLASSES': [
        'rest_framework.authentication.SessionAuthentication',
        'rest_framework.authentication.TokenAuthentication',
    ],
    'DEFAULT_PAGINATION_CLASS': 'rest_framework.pagination.PageNumberPagination',
    'PAGE_SIZE': 10,
}

# serializers.py
from rest_framework import serializers
from .models import User

class UserSerializer(serializers.ModelSerializer):
    class Meta:
        model = User
        fields = ['id', 'name', 'email', 'created_at']
        read_only_fields = ['created_at']
        
    def validate_email(self, value):
        if User.objects.filter(email=value).exists():
            if self.instance is None or self.instance.email != value:
                raise serializers.ValidationError('이미 사용 중인 이메일입니다.')
        return value

# views.py (API 뷰)
from rest_framework import viewsets, permissions, filters
from rest_framework.decorators import action
from rest_framework.response import Response
from django.core.cache import cache
from django.views.decorators.cache import cache_page
from django.utils.decorators import method_decorator

class UserViewSet(viewsets.ModelViewSet):
    queryset = User.objects.all()
    serializer_class = UserSerializer
    permission_classes = [permissions.IsAuthenticated]
    filter_backends = [filters.SearchFilter, filters.OrderingFilter]
    search_fields = ['name', 'email']
    ordering_fields = ['name', 'created_at']
    
    @method_decorator(cache_page(60 * 15))  # 15분 캐시
    def list(self, request, *args, **kwargs):
        return super().list(request, *args, **kwargs)
    
    @action(detail=True, methods=['get'])
    def profile(self, request, pk=None):
        user = self.get_object()
        data = {
            'id': user.id,
            'name': user.name,
            'email': user.email,
            'created_at': user.created_at,
        }
        return Response(data)

# urls.py (API URL)
from django.urls import path, include
from rest_framework.routers import DefaultRouter
from . import views

router = DefaultRouter()
router.register(r'users', views.UserViewSet)

urlpatterns = [
    path('', include(router.urls)),
    path('auth/', include('rest_framework.urls')),
]
```

<br/>

✅ **특징:**<br/>
- RESTful API 설계
- 직렬화 및 역직렬화
- 캐시 시스템
- 성능 최적화
- API 권한 관리

<br/>

### 캐시 활용 예제:

```python
# 저수준 캐시 API
from django.core.cache import cache

def get_active_users():
    # 캐시에서 데이터 가져오기 시도
    active_users = cache.get('active_users')
    
    if active_users is None:
        # 캐시에 없으면 데이터베이스에서 가져와 캐시에 저장
        active_users = User.objects.filter(is_active=True)
        cache.set('active_users', active_users, 60 * 5)  # 5분간 캐시
    
    return active_users

# 캐시 템플릿 조각
from django.core.cache import cache
from django.template.loader import render_to_string

def render_user_list():
    # 캐시된 HTML 조각 가져오기 시도
    fragment = cache.get('user_list_html')
    
    if fragment is None:
        users = User.objects.all()[:10]
        fragment = render_to_string('fragments/user_list.html', {'users': users})
        cache.set('user_list_html', fragment, 60 * 10)  # 10분간 캐시
    
    return fragment

# 뷰 레벨 캐시
from django.views.decorators.cache import cache_page

@cache_page(60 * 15)  # 15분 캐시
def cached_view(request):
    return render(request, 'cached_template.html')
```

---

## **6️⃣ 비동기 작업과 관리자**

Django에서 백그라운드 작업을 처리하고 관리자 인터페이스를 구성하는 방법이다.<br/>

```python
# 비동기 작업 설정 (Celery)
# celery.py
import os
from celery import Celery

os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'myproject.settings')

app = Celery('myproject')
app.config_from_object('django.conf:settings', namespace='CELERY')
app.autodiscover_tasks()

# tasks.py
from celery import shared_task
from django.core.mail import send_mail
from django.template.loader import render_to_string

@shared_task
def send_notification_email(user_id):
    from .models import User  # 순환 참조 방지를 위해 내부에서 임포트
    user = User.objects.get(id=user_id)
    
    context = {
        'user': user,
        'site_name': 'My Django Site',
    }
    
    html_message = render_to_string('emails/notification.html', context)
    plain_message = render_to_string('emails/notification.txt', context)
    
    send_mail(
        subject='새로운 알림',
        message=plain_message,
        from_email='notifications@example.com',
        recipient_list=[user.email],
        html_message=html_message,
        fail_silently=False,
    )
    
    return f"Notification sent to {user.email}"

# 관리자 인터페이스 설정
# admin.py
from django.contrib import admin
from django.utils.html import format_html
from .models import User

@admin.register(User)
class UserAdmin(admin.ModelAdmin):
    list_display = ['name', 'email', 'created_at', 'actions_buttons']
    list_filter = ['created_at', 'is_active']
    search_fields = ['name', 'email']
    readonly_fields = ['created_at']
    fieldsets = [
        (None, {'fields': ['name', 'email']}),
        ('추가 정보', {'fields': ['created_at'], 'classes': ['collapse']}),
    ]
    
    def actions_buttons(self, obj):
        return format_html(
            '<a class="button" href="{}">보기</a> '
            '<a class="button" onclick="return confirm(\'정말 이메일을 발송하시겠습니까?\');" href="{}">이메일 발송</a>',
            f'/admin/users/{obj.id}/view/',
            f'/admin/users/{obj.id}/send_email/'
        )
    actions_buttons.short_description = '작업'
    
    def send_notification(self, request, queryset):
        for user in queryset:
            send_notification_email.delay(user.id)
        self.message_user(request, f"{queryset.count()}명의 사용자에게 알림이 발송되었습니다.")
    send_notification.short_description = "선택한 사용자에게 알림 발송"
    
    actions = ['send_notification']
```

<br/>

✅ **특징:**<br/>
- 비동기 작업 처리
- 백그라운드 작업 큐
- 관리자 인터페이스 커스터마이징
- 이메일 템플릿 렌더링
- 관리자 액션 정의

<br/>

### 사용자 정의 관리자 페이지:

```python
# admin_views.py
from django.contrib.admin.views.decorators import staff_member_required
from django.http import HttpResponseRedirect
from django.shortcuts import get_object_or_404
from django.urls import path
from django.contrib import messages

from .models import User
from .tasks import send_notification_email

@staff_member_required
def send_user_email(request, user_id):
    user = get_object_or_404(User, id=user_id)
    task = send_notification_email.delay(user.id)
    messages.success(request, f"{user.email}에게 알림 이메일을 발송 중입니다. 작업 ID: {task.id}")
    return HttpResponseRedirect(request.META.get('HTTP_REFERER', '/admin/'))

# 관리자 URL 확장
class UserAdmin(admin.ModelAdmin):
    # ... 기존 코드 ...
    
    def get_urls(self):
        urls = super().get_urls()
        custom_urls = [
            path(
                '<int:user_id>/send_email/',
                self.admin_site.admin_view(send_user_email),
                name='user-send-email',
            ),
        ]
        return custom_urls + urls
```

<br/>

---

## **7️⃣ 테스트와 배포**

Django 애플리케이션의 테스트와 배포 방법이다.<br/>

### 테스트 작성:

```python
# tests.py
from django.test import TestCase, Client
from django.urls import reverse
from .models import User

class UserModelTest(TestCase):
    def setUp(self):
        self.user = User.objects.create(
            name="테스트 사용자",
            email="test@example.com"
        )
    
    def test_user_creation(self):
        self.assertEqual(self.user.name, "테스트 사용자")
        self.assertEqual(self.user.email, "test@example.com")
        self.assertTrue(isinstance(self.user, User))
    
    def test_str_representation(self):
        self.assertEqual(str(self.user), self.user.name)

class UserViewTest(TestCase):
    def setUp(self):
        self.client = Client()
        self.user = User.objects.create(
            name="테스트 사용자",
            email="test@example.com"
        )
        self.list_url = reverse('myapp:user_list')
        self.detail_url = reverse('myapp:user_detail', args=[self.user.id])
    
    def test_user_list_view(self):
        response = self.client.get(self.list_url)
        self.assertEqual(response.status_code, 200)
        self.assertContains(response, "테스트 사용자")
        self.assertTemplateUsed(response, 'myapp/user_list.html')
    
    def test_user_detail_view(self):
        response = self.client.get(self.detail_url)
        self.assertEqual(response.status_code, 200)
        self.assertContains(response, "test@example.com")
        self.assertTemplateUsed(response, 'myapp/user_detail.html')

# 폼 테스트
class UserFormTest(TestCase):
    def test_valid_form(self):
        data = {'name': '새 사용자', 'email': 'new@example.com', 'confirm_email': 'new@example.com'}
        form = UserForm(data=data)
        self.assertTrue(form.is_valid())
    
    def test_invalid_email(self):
        # 이메일 불일치 테스트
        data = {'name': '새 사용자', 'email': 'new@example.com', 'confirm_email': 'different@example.com'}
        form = UserForm(data=data)
        self.assertFalse(form.is_valid())
        self.assertIn('confirm_email', form.errors)
```

<br/>

### 배포 설정:

```python
# settings/production.py
from .base import *

DEBUG = False
ALLOWED_HOSTS = ['www.example.com', 'example.com']

# 데이터베이스 설정
DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.postgresql',
        'NAME': os.environ.get('DB_NAME'),
        'USER': os.environ.get('DB_USER'),
        'PASSWORD': os.environ.get('DB_PASSWORD'),
        'HOST': os.environ.get('DB_HOST'),
        'PORT': os.environ.get('DB_PORT', '5432'),
    }
}

# 보안 설정
SECURE_HSTS_SECONDS = 31536000  # 1년
SECURE_HSTS_INCLUDE_SUBDOMAINS = True
SECURE_HSTS_PRELOAD = True
SECURE_SSL_REDIRECT = True
SESSION_COOKIE_SECURE = True
CSRF_COOKIE_SECURE = True
SECURE_BROWSER_XSS_FILTER = True
SECURE_CONTENT_TYPE_NOSNIFF = True
X_FRAME_OPTIONS = 'DENY'

# 캐시 설정
CACHES = {
    'default': {
        'BACKEND': 'django.core.cache.backends.redis.RedisCache',
        'LOCATION': f"redis://{os.environ.get('REDIS_HOST', 'localhost')}:6379/1",
    }
}

# 정적 파일 처리
STATIC_ROOT = os.path.join(BASE_DIR, 'staticfiles')
STATICFILES_STORAGE = 'django.contrib.staticfiles.storage.ManifestStaticFilesStorage'

# 미디어 파일 처리
DEFAULT_FILE_STORAGE = 'storages.backends.s3boto3.S3Boto3Storage'
AWS_STORAGE_BUCKET_NAME = os.environ.get('AWS_STORAGE_BUCKET_NAME')
AWS_S3_REGION_NAME = os.environ.get('AWS_S3_REGION_NAME')
AWS_S3_CUSTOM_DOMAIN = f"{AWS_STORAGE_BUCKET_NAME}.s3.amazonaws.com"
```

<br/>

### Docker 배포:

```dockerfile
# Dockerfile
FROM python:3.9-slim

ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# 배포 전 스크립트 실행
RUN python manage.py collectstatic --noinput
RUN python manage.py compress --force

EXPOSE 8000

CMD ["gunicorn", "--bind", "0.0.0.0:8000", "myproject.wsgi:application"]
```

```yaml
# docker-compose.yml
version: '3.8'

services:
  web:
    build: .
    restart: always
    env_file:
      - .env
    volumes:
      - static_data:/app/staticfiles
    depends_on:
      - db
      - redis
    networks:
      - app_network

  db:
    image: postgres:13
    volumes:
      - postgres_data:/var/lib/postgresql/data/
    env_file:
      - .env
    networks:
      - app_network

  redis:
    image: redis:6-alpine
    volumes:
      - redis_data:/data
    networks:
      - app_network

  nginx:
    image: nginx:latest
    ports:
      - "80:80"
      - "443:443"
    volumes:
      - ./nginx/conf.d:/etc/nginx/conf.d
      - ./nginx/ssl:/etc/nginx/ssl
      - static_data:/var/www/static
    depends_on:
      - web
    networks:
      - app_network

  celery:
    build: .
    command: celery -A myproject worker -l INFO
    env_file:
      - .env
    depends_on:
      - db
      - redis
    networks:
      - app_network

volumes:
  postgres_data:
  redis_data:
  static_data:

networks:
  app_network:
```

<br/>

✅ **특징:**<br/>
- 단위 테스트 작성
- 통합 테스트 구현
- 프로덕션 설정 분리
- Docker 컨테이너화
- 자동화된 배포 파이프라인

<br/>

---

## **주요 팁**

✅ **모범 사례:**<br/>
- **ORM 최적화**: `select_related`와 `prefetch_related`를 사용하여 쿼리 수 줄이기
- **캐싱 전략**: 적절한 레벨에서 캐시 적용 (뷰, 템플릿, DB 쿼리)
- **보안 설정**: HTTPS 강제, CSRF 보호, XSS 방지 설정 적용
- **테스트 작성**: 모델, 뷰, 폼, API에 대한 테스트 케이스 구현
- **성능 모니터링**: Django Debug Toolbar, django-silk 등의 도구 활용
- **배포 전략**: 환경별 설정 분리, CI/CD 파이프라인 구축
- **로깅 설정**: 구조화된 로그 형식과 적절한 로그 레벨 사용
- **문서화**: 코드 주석과 API 문서 작성
- **미들웨어 최적화**: 불필요한 미들웨어 제거, 커스텀 미들웨어 작성
- **환경 변수 관리**: 설정값을 환경 변수로 분리하여 보안 강화
- **마이그레이션 관리**: 마이그레이션 파일 주기적 정리, 충돌 방지
- **정적 파일 최적화**: 병합, 압축, CDN 활용으로 성능 향상
- **비동기 작업 전략**: 사용자 응답에 영향을 주는 작업은 백그라운드로 처리
- **데이터베이스 인덱싱**: 자주 조회하는 필드에 인덱스 설정
- **폼 검증 강화**: 서버 측 유효성 검사와 클라이언트 측 검증 병행

<br/>

---