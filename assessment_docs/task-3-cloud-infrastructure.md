# Task 3: Cloud Infrastructure

### Approach and cloud provider

I chose Microsoft Azure because I had access to an Azure student subscription. This made it a practical choice in terms of the cloud resources available to me and the cost of running the assessment.

I deployed an Ubuntu Server 24.04 LTS virtual machine in the South Africa North region. I selected the Standard_B2ats_v2 VM size, with a 30 GB Premium SSD operating system disk.

The initial VM was provisioned manually through the Azure Portal. I used this approach to configure the virtual machine and its networking before moving on to the Infrastructure as Code implementation in Task 5.

### SSH access and security

I configured SSH access using public-key authentication with an Ed25519 key pair. The VM username was `azureuser`.

For network security, I configured the Network Security Group to allow SSH traffic on port 22 only from my public IP address. This restricted remote administration instead of allowing SSH access from anywhere.

I also allowed inbound HTTP traffic on port 80 because I intended to host the web application on the VM later in the assessment.

### Public IP and web server

I assigned a static public IP address to the VM so that I could access it consistently without having to deal with a changing public address.

I installed and configured Nginx on the Ubuntu server and used it to serve a customized landing page. This also provided the foundation for later hosting the containerized Django application through a web server.

### Challenges encountered

One of the challenges I encountered was configuring SSH access securely during the initial VM provisioning.

The default Azure setup initially allowed SSH access from any source IP address. I recognised that this was not ideal from a security perspective because it exposed the SSH service to the wider internet.

I therefore went into the advanced networking configuration and modified the inbound SSH rule. Instead of allowing traffic from any source, I restricted the source to my own public IP address using CIDR notation with a `/32` prefix.

This ensured that only my specific public IP address could access the VM through SSH, while HTTP traffic remained publicly accessible for the web application.

This helped me understand the importance of reviewing default cloud security configurations rather than simply accepting them during resource provisioning.

### AI usage

I used AI to assist with researching Azure VM configuration and understanding the required setup. I also used it to help draft the Nginx configuration and the customized landing page. I reviewed the configuration and used it as part of the deployment process.
