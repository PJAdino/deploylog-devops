from django.urls import path

from .views import deployment_log_list, health_check


app_name = "deployment_logs"

urlpatterns = [
    path("", deployment_log_list, name="list"),
    path("health/", health_check, name="health"),
]
