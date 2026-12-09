# DeployLog – Deployment Logs Management System

A containerized Django and PostgreSQL application deployed on Microsoft Azure, with infrastructure provisioned using Terraform, automated CI/CD through GitHub Actions, and monitoring using Prometheus and Grafana.

**Repository:** [PJAdino/deploylog-devops](https://github.com/PJAdino/deploylog-devops)

---

## 1. Project Overview

DeployLog is a web-based deployment log management application developed as part of a DevOps engineering assessment.

The project demonstrates the complete lifecycle of deploying and operating a containerized application in a cloud environment. It combines application development, containerization, cloud infrastructure provisioning, automated deployment, secure storage, monitoring and operational troubleshooting.

The solution uses Django as the application framework and PostgreSQL as its relational database. Docker and Docker Compose manage the application services, while Microsoft Azure provides the cloud infrastructure and storage services.

## 2. Technology Stack

| Area | Technology |
|---|---|
| Application framework | Django 5.1.5 |
| Programming language | Python 3.12 |
| Database | PostgreSQL 16.6 |
| Application server | Gunicorn |
| Containerization | Docker |
| Container orchestration | Docker Compose |
| Cloud platform | Microsoft Azure |
| Infrastructure as Code | Terraform |
| CI/CD | GitHub Actions |
| Container image distribution | Azure Blob Storage |
| Monitoring | Prometheus |
| Monitoring dashboards | Grafana |
| Host metrics | Node Exporter |
| Database metrics | PostgreSQL Exporter |
| Availability monitoring | Blackbox Exporter |
| Operating system | Ubuntu Linux |

## 3. System Architecture

The solution is organized into four main layers.

### Application layer

- Django provides the web application.
- Gunicorn serves the Django application.
- PostgreSQL stores application data.
- Docker packages the application and database into separate containers.
- Docker Compose manages service dependencies, networking, health checks and persistent storage.

### Infrastructure layer

Microsoft Azure provides the deployment environment, including:

- Azure Resource Group.
- Virtual Network and subnet.
- Network Security Group.
- Public IP address and network interface.
- Linux virtual machine.
- Azure Storage Account and private Blob container.
- Virtual machine managed identity.

Terraform provisions the infrastructure and makes the configuration repeatable.

### CI/CD layer

GitHub Actions automates the application deployment process.

The workflow:

1. Checks out the repository.
2. Authenticates to Azure using GitHub OIDC.
3. Builds the Docker image.
4. Runs Django system checks.
5. Packages the image into a compressed archive.
6. Generates a SHA-256 checksum.
7. Uploads the image archive, checksum and deployment Compose file to Azure Blob Storage.
8. Triggers deployment on the Azure virtual machine using Azure VM Run Command.

The virtual machine uses its managed identity to retrieve the deployment artifacts, verify the image checksum, load the image and deploy the application using Docker Compose.

SSH access is used for manual administration of the Azure virtual machine during Task 3. GitHub Actions does not use the administrator SSH key for deployment. Instead, the workflow authenticates to Azure using GitHub OIDC and invokes the deployment script through Azure VM Run Command. The VM's managed identity retrieves the deployment artifacts from Azure Blob Storage.

### Monitoring layer

Prometheus collects metrics from the application availability probe, virtual machine, PostgreSQL exporter and Prometheus itself.

Grafana provides a visualization interface for the collected metrics.

Blackbox Exporter checks the application's HTTP health endpoint.

---

## 4. Repository Structure

```text
deploylog-devops/
│
├── .github/
│   └── workflows/
│       └── build.yml
│
├── config/
│
├── deployment_logs/
│   ├── migrations/
│   ├── urls.py
│   └── views.py
│
├── scripts/
│   └── deploy-vm.sh
│
├── storage_account_logs/
│
├── templates/
│   └── deployment_logs/
│
├── terraform/
│   └── main.tf
│
├── monitoring/
│   ├── prometheus/
│   │   ├── prometheus.yml
│   │   └── alert-rules.yml
│   │
│   └── blackbox/
│       └── blackbox.yml
│
├── .dockerignore
├── .env.example
├── .gitignore
├── Dockerfile
├── docker-compose.yml
├── docker-compose.deploy.yml
├── docker-compose.monitoring.yml
├── manage.py
├── requirements.txt
└── README.md
```

---

## 5. Running the Application Locally

### Prerequisites

Install the following:

- Git
- Docker Engine or Docker Desktop
- Docker Compose

### Clone the repository

```bash
git clone https://github.com/PJAdino/deploylog-devops.git

cd deploylog-devops
```

### Configure environment variables

Create a local environment file:

```bash
cp .env.example .env
```

Update `.env` with the required values:

```env
DJANGO_SECRET_KEY=your-secret-key
DJANGO_DEBUG=false
DJANGO_ALLOWED_HOSTS=localhost,127.0.0.1

DB_NAME=deployment_logs
DB_USER=deploylog
DB_PASSWORD=your-database-password
DB_HOST=db
DB_PORT=5432
```

Do not commit `.env` or expose its contents.

### Build and start the application

```bash
docker compose up -d --build
```

Apply database migrations:

```bash
docker compose exec web python manage.py migrate
```

Check service status:

```bash
docker compose ps
```

Access the application at:

```text
http://localhost:8003
```

The application health endpoint is:

```text
http://localhost:8003/health/
```

A successful health check returns HTTP 200 and confirms database connectivity.

---

## 6. Containerization

The application is packaged using a Dockerfile based on Python 3.12 slim.

Docker Compose manages the application and PostgreSQL services.

Key implementation considerations include:

- Separate containers for the application and database.
- Environment-based configuration.
- PostgreSQL persistent storage using a named Docker volume.
- Database health checks before application startup.
- Application health checks through the Django health endpoint.
- Non-root application execution.
- Restart policies for service recovery.
- Internal Docker networking between services.

The deployment Compose configuration binds the application to the VM's loopback interface rather than exposing its application port directly to the public internet.

PostgreSQL is not published on a public host port.

---

## 7. Azure Cloud Deployment

The application is deployed on an Ubuntu Linux virtual machine hosted in Microsoft Azure.

The deployment environment includes a virtual network, subnet, network security group, network interface, public IP and virtual machine.

### Network security

The network security configuration follows basic least-exposure principles:

- SSH access is restricted to the administrator's permitted IP address.
- HTTP access is permitted through the configured network security rules.
- PostgreSQL is not publicly exposed.
- Prometheus is not publicly exposed.
- Grafana is bound to the VM's loopback interface.
- Application and monitoring services communicate over an internal Docker network.

### Azure Blob Storage

Azure Blob Storage is used to store deployment artifacts.

The storage account contains a private container for deployment files, including:

- Compressed Docker image archives.
- SHA-256 checksum files.
- Deployment Compose configuration.
- Deployment log artifacts.

Anonymous public access is disabled.

Access is controlled through Microsoft Entra ID and Azure role-based access control.

The VM uses a managed identity to retrieve deployment artifacts without storing storage account credentials on the virtual machine.

---

## 8. Infrastructure as Code

Terraform provisions the Azure infrastructure.

The Terraform configuration defines resources such as:

- Resource Group reference.
- Virtual Network.
- Subnet.
- Network Security Group and security rules.
- Public IP address.
- Network Interface.
- Linux Virtual Machine.
- System-assigned managed identity.

### Terraform workflow

Initialize the Terraform working directory:

```bash
cd terraform

terraform init
```

Review the proposed infrastructure changes:

```bash
terraform plan
```

Apply the configuration:

```bash
terraform apply
```

Review infrastructure state:

```bash
terraform show
```

Terraform state files contain infrastructure metadata and must not be committed to the repository.

---

## 9. CI/CD Pipeline

GitHub Actions automates the build, validation, packaging and deployment of the application.

The workflow is defined in:

```text
.github/workflows/build.yml
```

### Pipeline stages

| Stage | Description |
|---|---|
| Source checkout | Retrieves the latest repository code |
| Azure authentication | Authenticates using OpenID Connect |
| Docker build | Builds an image tagged with the Git commit SHA |
| Application validation | Runs Django system checks |
| Image packaging | Exports and compresses the Docker image |
| Checksum generation | Generates a SHA-256 checksum |
| Artifact upload | Uploads deployment artifacts to Azure Blob Storage |
| VM deployment | Triggers the deployment script on the Azure VM |

### Deployment process

The deployment script is:

```text
scripts/deploy-vm.sh
```

It performs the following operations:

1. Authenticates using the VM's managed identity.
2. Downloads the deployment configuration and image archive.
3. Downloads and verifies the image checksum.
4. Loads the Docker image.
5. Prepares application environment configuration when required.
6. Starts PostgreSQL and waits for database readiness.
7. Applies Django database migrations.
8. Starts the application services.
9. Checks the application health endpoint.

The image is tagged using the Git commit SHA to provide traceability between source code and deployed application versions.

---

## 10. Monitoring and Alerting

The monitoring stack consists of Prometheus, Grafana, Node Exporter, PostgreSQL Exporter and Blackbox Exporter.

The configuration is maintained under:

```text
monitoring/
```

### Prometheus

Prometheus collects and evaluates metrics at a configured 30-second interval.

Configured monitoring targets include:

| Target | Purpose |
|---|---|
| Prometheus | Self-monitoring |
| Node Exporter | Virtual machine metrics |
| PostgreSQL Exporter | Database metrics |
| Blackbox Exporter | Application availability |

### Grafana

Grafana provides a monitoring interface for querying and visualizing Prometheus metrics.

It is configured to bind to the VM's loopback interface and is accessed through an SSH tunnel rather than a public port.

### Blackbox Exporter

Blackbox Exporter performs HTTP checks against:

```text
http://web:8000/health/
```

It verifies whether the application health endpoint responds successfully.

### Alert rules

The configured Prometheus alert rules include:

| Alert | Condition | Severity |
|---|---|---|
| ApplicationHealthCheckFailed | Application probe fails for 1 minute | Critical |
| PostgreSQLUnavailable | Database unavailable for 1 minute | Critical |
| PostgreSQLExporterDown | Database exporter unavailable for 1 minute | Critical |
| NodeExporterDown | Host metrics exporter unavailable for 1 minute | Critical |
| HighCPUUsage | CPU usage exceeds 85% for 5 minutes | Warning |
| HighMemoryUsage | Available memory falls below 10% for 5 minutes | Warning |
| HighDiskUsage | Available filesystem space falls below 15% for 5 minutes | Warning |

The alert configuration is maintained in:

```text
monitoring/prometheus/alert-rules.yml
```

---

## 11. Security Considerations

Security controls implemented across the solution include:

- Environment variables for application and database configuration.
- `.env` excluded from version control.
- Non-root application container execution.
- Restricted SSH access through network security rules.
- Private Azure Blob Storage.
- Azure role-based access control.
- Managed identity for VM-to-storage authentication.
- GitHub OIDC authentication for CI/CD.
- No long-lived Azure credentials embedded in workflow files.
- SHA-256 verification of deployment image archives.
- Internal Docker networking for application and database communication.
- Monitoring services restricted from public access.

Sensitive information such as private keys, access tokens, passwords and Terraform state must not be committed to the repository.

---

## 12. Operational Verification

The following checks can be used to verify the deployed environment.

### Application health

```bash
curl -i http://127.0.0.1:8003/health/
```

Expected result: HTTP 200.

### Application and database containers

```bash
sudo docker compose -f docker-compose.deploy.yml ps
```

### Monitoring services

```bash
sudo docker compose -f docker-compose.monitoring.yml ps
```

### Prometheus targets

```bash
sudo docker exec deploylog-devops-prometheus-1 \
  wget -qO- http://localhost:9090/api/v1/targets
```

### Prometheus alert rules

```bash
sudo docker exec deploylog-devops-prometheus-1 \
  wget -qO- http://localhost:9090/api/v1/rules
```

These checks help verify application availability, database health, exporter connectivity and alert-rule loading.

---

## 13. Troubleshooting

| Problem | Initial investigation |
|---|---|
| Application unavailable | Check application container status and logs |
| Database connection failure | Verify DB environment variables and database health |
| Container fails to start | Inspect Docker Compose logs |
| Image deployment failure | Verify image availability and SHA-256 checksum |
| Prometheus target down | Inspect exporter status and Docker network connectivity |
| Application probe returns HTTP 400 | Verify Django `ALLOWED_HOSTS` |
| Grafana inaccessible | Verify Grafana container and SSH tunnel |
| Azure Blob download fails | Check managed identity and storage RBAC permissions |

Useful commands:

```bash
sudo docker compose -f docker-compose.deploy.yml logs --tail=100 web

sudo docker compose -f docker-compose.deploy.yml logs --tail=100 db

sudo docker compose -f docker-compose.monitoring.yml logs --tail=100 prometheus
```

---

## 14. Assessment Scope

The project addresses the following assessment areas:

| Task | Implementation |
|---|---|
| Task 1 – Application and Git | Django application maintained in GitHub |
| Task 2 – Containerization | Dockerfile and Docker Compose |
| Task 3 – Manual cloud deployment | Azure Linux virtual machine deployment |
| Task 4 – Cloud storage | Private Azure Blob Storage and access control |
| Task 5 – Infrastructure as Code | Terraform-managed Azure infrastructure |
| Task 6 – CI/CD | GitHub Actions build, validation, artifact upload and VM deployment |
| Task 7 – Monitoring and alerting | Prometheus, Grafana, exporters, Blackbox checks and alert rules |

---

## 15. Project Documentation and Evidence

The README provides an overview of the application and its deployment architecture.

Supporting assessment documentation should provide additional implementation evidence, including:

- Infrastructure provisioning and Terraform output.
- Azure storage configuration and access-control evidence.
- GitHub Actions execution and deployment results.
- Monitoring dashboard and Prometheus target status.
- Alert verification and incident-response procedures.
- AI usage reflection, where required by the assessment.

Screenshots and supporting evidence should be organized clearly and must not expose credentials, private keys or other sensitive configuration.

---

## 16. Conclusion

DeployLog demonstrates the integration of application development and DevOps practices in a cloud-hosted environment.

The implementation brings together containerization, Infrastructure as Code, cloud storage, identity-based access, automated deployment and infrastructure monitoring.

The project emphasizes repeatable deployments, service health verification, controlled access to infrastructure and visibility into application and system performance.

