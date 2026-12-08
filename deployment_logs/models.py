from django.db import models


class DeploymentLog(models.Model):
    class Status(models.TextChoices):
        SUCCESS = "success", "Success"
        FAILED = "failed", "Failed"
        IN_PROGRESS = "in_progress", "In progress"

    service_name = models.CharField(max_length=100)
    environment = models.CharField(max_length=50)
    version = models.CharField(max_length=100)
    commit_sha = models.CharField(max_length=40, blank=True)
    status = models.CharField(
        max_length=20,
        choices=Status.choices,
        default=Status.IN_PROGRESS,
    )
    message = models.TextField(blank=True)
    deployed_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        ordering = ["-deployed_at"]

    def __str__(self):
        return f"{self.service_name} {self.version} ({self.status})"