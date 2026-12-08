from django.contrib import admin

from .models import DeploymentLog


@admin.register(DeploymentLog)
class DeploymentLogAdmin(admin.ModelAdmin):
    list_display = (
        "service_name",
        "environment",
        "version",
        "status",
        "deployed_at",
    )
    list_filter = ("environment", "status")
    search_fields = ("service_name", "version", "commit_sha")