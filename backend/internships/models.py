import uuid
from django.db import models

class Category(models.Model):
    id = models.UUIDField(primary_key=True, default=uuid.uuid4, editable=False)
    name = models.CharField(max_length=255)
    icon_url = models.URLField(blank=True, null=True)

    def __str__(self):
        return self.name

class Internship(models.Model):
    id = models.UUIDField(primary_key=True, default=uuid.uuid4, editable=False)
    title = models.CharField(max_length=255)
    organization_name = models.CharField(max_length=255)
    thumbnail_image = models.URLField(blank=True, null=True)
    stipend_min = models.IntegerField(blank=True, null=True)
    stipend_max = models.IntegerField(blank=True, null=True)
    category = models.ForeignKey(Category, on_delete=models.CASCADE, related_name='internships')
    is_featured = models.BooleanField(default=False)
    eligibility = models.TextField()
    duration_months = models.IntegerField()
    deadline = models.DateField()
    apply_link = models.URLField()
    created_at = models.DateTimeField(auto_now_add=True)
    views_count = models.IntegerField(default=0)

    def __str__(self):
        return f"{self.title} at {self.organization_name}"
