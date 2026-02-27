from rest_framework import generics
from rest_framework.permissions import AllowAny
from django_filters.rest_framework import DjangoFilterBackend
from rest_framework.filters import SearchFilter, OrderingFilter
from .models import Internship, Category
from .serializers import InternshipSerializer, CategorySerializer

class CategoryListView(generics.ListAPIView):
    queryset = Category.objects.all()
    serializer_class = CategorySerializer
    permission_classes = (AllowAny,)

class InternshipListView(generics.ListAPIView):
    queryset = Internship.objects.all()
    serializer_class = InternshipSerializer
    permission_classes = (AllowAny,)
    filter_backends = [DjangoFilterBackend, SearchFilter, OrderingFilter]
    
    # Filtering setup
    filterset_fields = {
        'category__name': ['exact'],
        'stipend_min': ['gte'],
        'is_featured': ['exact']
    }
    search_fields = ['title', 'organization_name', 'eligibility']
    ordering_fields = ['deadline', 'created_at', 'views_count', 'stipend_min']
    ordering = ['-created_at'] # Default sort

class InternshipDetailView(generics.RetrieveAPIView):
    queryset = Internship.objects.all()
    serializer_class = InternshipSerializer
    permission_classes = (AllowAny,)
    lookup_field = 'id'

    def get_object(self):
        obj = super().get_object()
        # Increment view count on each retrieval
        obj.views_count += 1
        obj.save(update_fields=['views_count'])
        return obj

class FeaturedInternshipsView(generics.ListAPIView):
    queryset = Internship.objects.filter(is_featured=True).order_by('-created_at')
    serializer_class = InternshipSerializer
    permission_classes = (AllowAny,)
