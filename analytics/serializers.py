from rest_framework import serializers
from .models import Post, AnalyticsResult

class AnalyticsResultSerializer(serializers.ModelSerializer):
    class Meta:
        model = AnalyticsResult
        fields = ['sentiment_score', 'topic']

class PostSerializer(serializers.ModelSerializer):
    analyticsresult = AnalyticsResultSerializer(read_only=True)

    class Meta:
        model = Post
        fields = ['id', 'content', 'likes', 'shares', 'timestamp', 'analyticsresult']
