from django.urls import path

from . import views

urlpatterns = [
    
    path('api/converse/', views.converse, name="ai.converse")
]
