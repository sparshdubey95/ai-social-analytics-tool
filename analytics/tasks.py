from celery import shared_task
from .models import SocialAccount, Post, AnalyticsResult
from .api_fetchers import fetch_twitter_posts, fetch_instagram_posts
from django.utils.dateparse import parse_datetime

@shared_task
def fetch_social_data():
    accounts = SocialAccount.objects.all()
    for account in accounts:
        if account.platform.lower() == 'twitter':
            posts_data = fetch_twitter_posts(account.id)
        elif account.platform.lower() == 'instagram':
            posts_data = fetch_instagram_posts(account.id)
        else:
            posts_data = []
        
        for pdata in posts_data:
            post, created = Post.objects.get_or_create(
                account=account,
                content=pdata["text"],
                timestamp=parse_datetime(pdata["timestamp"]),
                defaults={
                    "likes": pdata.get("likes", 0),
                    "shares": pdata.get("retweets", pdata.get("shares", 0))
                }
            )
