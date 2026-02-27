from rest_framework import serializers
from .models import User, Bookmark
from internships.serializers import InternshipSerializer

class UserSerializer(serializers.ModelSerializer):
    class Meta:
        model = User
        fields = ('id', 'email', 'first_name', 'last_name', 'password', 'is_active', 'is_staff', 'date_joined')
        extra_kwargs = {'password': {'write_only': True}}

    def create(self, validated_data):
        user = User.objects.create_user(
            email=validated_data['email'],
            password=validated_data['password'],
            first_name=validated_data.get('first_name', ''),
            last_name=validated_data.get('last_name', ''),
            username=validated_data['email'] # username is required by AbstractUser but we use email
        )
        return user

class BookmarkSerializer(serializers.ModelSerializer):
    internship_details = InternshipSerializer(source='internship', read_only=True)
    
    class Meta:
        model = Bookmark
        fields = ('id', 'user', 'internship', 'internship_details', 'created_at')
        read_only_fields = ('user',)
