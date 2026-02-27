from django.contrib import admin
from django.contrib.auth.admin import UserAdmin
from .models import User, Bookmark

class CustomUserAdmin(UserAdmin):
    model = User
    list_display = ['email', 'first_name', 'last_name', 'is_staff', 'is_active']
    ordering = ['email']

    # For AbstractUser we override fieldsets to remove username
    fieldsets = (
        (None, {'fields': ('email', 'password')}),
        ('Personal info', {'fields': ('first_name', 'last_name')}),
        ('Permissions', {'fields': ('is_active', 'is_staff', 'is_superuser', 'groups', 'user_permissions')}),
        ('Important dates', {'fields': ('last_login', 'date_joined')}),
    )
    add_fieldsets = (
        (None, {
            'classes': ('wide',),
            'fields': ('email', 'password', 'first_name', 'last_name', 'is_staff', 'is_active'),
        }),
    )
    search_fields = ('email', 'first_name', 'last_name')
    ordering = ('email',)

class BookmarkAdmin(admin.ModelAdmin):
    list_display = ('user', 'internship', 'created_at')
    list_select_related = ('user', 'internship')
    search_fields = ('user__email', 'internship__title', 'internship__organization_name')
    ordering = ('-created_at',)

admin.site.register(User, CustomUserAdmin)
admin.site.register(Bookmark, BookmarkAdmin)
