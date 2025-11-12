from django.contrib import admin
from .models import SocialAccount, Post, AnalyticsResult

@admin.register(SocialAccount)
class SocialAccountAdmin(admin.ModelAdmin):
    list_display = ['platform', 'account_handle']
    search_fields = ['account_handle', 'platform']

@admin.register(Post)
class PostAdmin(admin.ModelAdmin):
    list_display = ['id', 'account', 'content', 'likes', 'shares', 'timestamp']
    list_filter = ['account__platform', 'timestamp']
    search_fields = ['content']

@admin.register(AnalyticsResult)
class AnalyticsResultAdmin(admin.ModelAdmin):
    list_display = ['post', 'sentiment_score', 'topic']
    search_fields = ['topic']
