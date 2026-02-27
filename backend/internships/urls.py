from django.urls import path
from .views import CategoryListView, InternshipListView, InternshipDetailView, FeaturedInternshipsView

urlpatterns = [
    path('categories/', CategoryListView.as_view(), name='category_list'),
    path('', InternshipListView.as_view(), name='internship_list'),
    path('featured/', FeaturedInternshipsView.as_view(), name='featured_internships'),
    path('<uuid:id>/', InternshipDetailView.as_view(), name='internship_detail'),
]
