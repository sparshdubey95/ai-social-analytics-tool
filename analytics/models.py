from django.db import models

class SocialAccount(models.Model):
    platform = models.CharField(max_length=20)  # e.g. twitter, instagram
    account_handle = models.CharField(max_length=100)
    api_token = models.TextField()

    def __str__(self):
        return f"{self.platform} - {self.account_handle}"

class Post(models.Model):
    account = models.ForeignKey(SocialAccount, on_delete=models.CASCADE)
    content = models.TextField()
    likes = models.IntegerField(default=0)
    shares = models.IntegerField(default=0)
    timestamp = models.DateTimeField()

    def __str__(self):
        return f"Post {self.id} by {self.account.account_handle}"

class AnalyticsResult(models.Model):
    post = models.OneToOneField(Post, on_delete=models.CASCADE)
    sentiment_score = models.FloatField(null=True, blank=True)
    topic = models.CharField(max_length=200, null=True, blank=True)

    def __str__(self):
        return f"Analytics for Post {self.post.id}"
