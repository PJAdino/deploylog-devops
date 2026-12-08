from django.shortcuts import render

from .models import DeploymentLog


def deployment_log_list(request):
    deployment_logs = DeploymentLog.objects.all()
    return render(
        request,
        "deployment_logs/index.html",
        {"deployment_logs": deployment_logs},
    )