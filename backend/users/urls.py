from django.urls import path
from rest_framework_simplejwt.views import TokenObtainPairView, TokenRefreshView
from .views import RegisterView, UserProfileView, BookmarkListCreateView, BookmarkDeleteView

urlpatterns = [
    # Auth
    path('register/', RegisterView.as_view(), name='register'),
    path('login/', TokenObtainPairView.as_view(), name='login'),
    path('login/refresh/', TokenRefreshView.as_view(), name='token_refresh'),
    
    # Profile
    path('profile/', UserProfileView.as_view(), name='profile'),
    
    # Bookmarks
    path('bookmarks/', BookmarkListCreateView.as_view(), name='bookmark_list_create'),
    path('bookmarks/<uuid:internship_id>/', BookmarkDeleteView.as_view(), name='bookmark_delete'),
]
