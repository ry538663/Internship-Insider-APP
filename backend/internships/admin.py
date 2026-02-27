from django.contrib import admin
from .models import Category, Internship

@admin.register(Category)
class CategoryAdmin(admin.ModelAdmin):
    list_display = ('name', 'id')
    search_fields = ('name',)

@admin.register(Internship)
class InternshipAdmin(admin.ModelAdmin):
    list_display = ('title', 'organization_name', 'category', 'stipend_min', 'deadline', 'is_featured', 'views_count')
    list_filter = ('is_featured', 'category', 'deadline')
    search_fields = ('title', 'organization_name', 'eligibility')
    ordering = ('-created_at',)
    
    fieldsets = (
        ('Basic Information', {
            'fields': ('title', 'organization_name', 'category', 'thumbnail_image')
        }),
        ('Details', {
            'fields': ('stipend_min', 'stipend_max', 'duration_months', 'deadline', 'eligibility')
        }),
        ('Settings', {
            'fields': ('apply_link', 'is_featured', 'views_count')
        }),
    )
    readonly_fields = ('views_count',)
