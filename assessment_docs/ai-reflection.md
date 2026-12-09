# AI Usage and Reflection

## 1. How I used AI across the assessment

### Task 1: Version Control Integration

I used ChatGPT to help scaffold the Django application, including configuration files, views and database-related setup. It helped me establish the initial application structure, which I then integrated into the GitHub repository. I used Git to track changes and committed the work in stages.

### Task 2: Docker

I used ChatGPT to help develop the Dockerfile and Docker Compose configuration. It assisted with setting up the Python environment, installing dependencies and connecting the Django application with the PostgreSQL container. I also used it to troubleshoot a host port conflict that initially prevented the containers from running as expected.

### Task 3: Cloud Engineering

I used ChatGPT to understand Azure VM configuration and troubleshoot the setup process. It helped with Nginx configuration, SSH access and making the application accessible through the web server. I also used it to understand the importance of restricting SSH access rather than allowing connections from any IP address.

### Task 4: Cloud Storage and Networking

I used ChatGPT to understand Azure Blob Storage, including the relationship between a storage account and its containers. It assisted with understanding the configuration options and the process of uploading and retrieving files.

### Task 5: Infrastructure as Code

I used ChatGPT to scaffold Terraform configurations and understand how the Azure resources were connected. It helped me understand resource dependencies, including how the virtual network, subnet, network security group, network interface, public IP and virtual machine relate to one another. I also used it to troubleshoot configuration issues and understand the Terraform workflow of initialising, planning and applying infrastructure changes.

### Task 6: CI/CD

I used ChatGPT extensively to develop GitHub Actions workflow templates and configure the deployment process. It assisted with Azure authentication, permissions, artifact storage and troubleshooting the connection between GitHub Actions, Azure Blob Storage and the virtual machine. It also helped me understand the use of GitHub OIDC for authentication and managed identity for the VM's access to Azure resources.

### Task 7: Site Reliability Engineering

I used ChatGPT to help configure the monitoring stack, including Prometheus, Grafana and the exporters. It helped me understand the different metrics being collected, configure alert rules and organise the incident-response procedures. I also used our previous networking investigation exercises to understand how to isolate application failures across DNS, network connectivity, the web server, application and database layers.

## 2. AI tools and technologies used

The primary AI tool I used throughout the assessment was ChatGPT.

The technical tools and technologies used in the implementation included Django, PostgreSQL, Docker, Docker Compose, Microsoft Azure, Azure CLI, Terraform, Git, GitHub Actions, Nginx, Linux, SSH, Prometheus and Grafana.

I used AI mainly for technical guidance, generating initial configuration templates, explaining unfamiliar concepts and troubleshooting implementation issues.

## 3. Example of a useful AI suggestion

One useful suggestion was using Terraform references to connect the different Azure infrastructure resources instead of treating each resource as an independent configuration.

This helped me understand how the resources depended on one another. For example, the subnet belonged to the virtual network, the network interface was connected to the subnet, and the virtual machine used that network interface.

Another useful example was using SSH port forwarding to access Grafana. This allowed me to access the monitoring dashboard through my local browser without exposing Grafana's port publicly.

## 4. Example of an incomplete suggestion or issue that required verification

One important lesson during the assessment was that AI-generated configurations and explanations still needed to be checked against the actual environment.

For example, during the Terraform and Azure networking work, I initially had difficulty distinguishing between the private IP address assigned to my WSL environment and the public IP address seen by Azure when I connected to the VM.

This distinction mattered when configuring the network security group to restrict SSH access. I had to understand which source IP Azure actually saw and ensure that the correct public IP was used in the security rule.

I also encountered authentication and permissions issues while configuring the CI/CD pipeline. This required checking the actual Azure identity configuration and GitHub Actions authentication rather than simply assuming that the initial configuration would work.

These experiences reinforced the importance of verifying AI-generated guidance against the actual system, configuration and command output.

## 5. Decisions I made independently

One decision I made was choosing Microsoft Azure as the cloud platform because I had access to a student subscription. This made it practical to complete the cloud deployment without introducing unnecessary costs.

Another decision was restricting SSH access to my own public IP address instead of leaving port 22 accessible from anywhere. I wanted to avoid unnecessarily exposing the VM to the public internet.

I also made the decision to keep Grafana accessible through SSH port forwarding rather than exposing its management interface publicly.

## 6. Areas where I need further improvement

One area I would like to improve is cloud infrastructure security and identity management, particularly understanding the relationship between identities, permissions and access to cloud resources.

The CI/CD task exposed some of the complexity involved in configuring authentication between GitHub Actions and Azure, as well as permissions for the virtual machine to access storage resources.

I would also like to improve my understanding of monitoring and alerting, particularly configuring notification delivery and developing more advanced incident investigation procedures.

## 7. Overall reflection

Throughout the assessment, I used AI as a technical assistant to help me understand concepts, develop configuration templates and troubleshoot problems. However, I still had to work through the implementation, execute commands, inspect outputs and verify that the configurations behaved as expected.

The assessment helped me understand that generating a configuration is not the same as successfully implementing it. I had to understand how the different components interacted and investigate problems when the expected results were not achieved.

I found AI particularly useful when working with technologies or configurations I had not used extensively before. At the same time, the experience showed me that I should not accept every suggestion without understanding it. I need to be able to explain the implementation, verify the results and take responsibility for the decisions made.
