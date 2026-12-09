from django.db import connection
from django.http import JsonResponse
from django.shortcuts import render

from .models import DeploymentLog


def deployment_log_list(request):
    deployment_logs = DeploymentLog.objects.all()
    return render(
        request,
        "deployment_logs/index.html",
        {"deployment_logs": deployment_logs},
    )


def health_check(request):
    try:
        with connection.cursor() as cursor:
            cursor.execute("SELECT 1")
            cursor.fetchone()

        return JsonResponse({
            "status": "ok",
            "database": "connected",
        })

    except Exception:
        return JsonResponse(
            {
                "status": "error",
                "database": "unavailable",
            },
            status=503,
        )
