from django.urls import path

from .views import deployment_log_list


app_name = "deployment_logs"

urlpatterns = [
    path("", deployment_log_list, name="list"),
]