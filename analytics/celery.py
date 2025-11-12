from __future__ import absolute_import, unicode_literals
import os
from celery import Celery

os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'social_analytics.settings')

app = Celery('social_analytics')
app.config_from_object('django.conf:settings', namespace='CELERY')
app.autodiscover_tasks()
