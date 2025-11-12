import requests

def fetch_twitter_posts(account_id):
    # Placeholder function to simulate fetching posts
    # In production use Twitter API v2 with authentication
    sample_posts = [
        {"id": 1, "text": "Sample tweet #1", "likes": 100, "retweets": 20, "timestamp": "2025-11-12T10:00:00Z"},
        {"id": 2, "text": "Sample tweet #2", "likes": 50, "retweets": 10, "timestamp": "2025-11-11T12:00:00Z"},
    ]
    return sample_posts

def fetch_instagram_posts(account_id):
    # Similarly for Instagram Basic Display API
    # Using mock data here for demo
    sample_posts = [
        {"id": 1, "text": "Sample Instagram Post #1", "likes": 200, "shares": 30, "timestamp": "2025-11-12T09:00:00Z"},
    ]
    return sample_posts
