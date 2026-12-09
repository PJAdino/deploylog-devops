# Task 5: Infrastructure as Code

### Approach and choice of Terraform

I chose Terraform because I had worked with it before, and I was also comfortable with the fact that its documentation is publicly available and well maintained.

For this task, my objective was to take the infrastructure I had initially configured manually in Azure and define the resources using Terraform. This gave me an opportunity to move from manually provisioning resources through the Azure Portal to managing infrastructure through configuration files.

### Infrastructure configuration

I used Terraform with the Azure provider to define the infrastructure components required for the deployment.

These included the virtual network, subnet, Network Security Group (NSG), network interface, static public IP address and Linux virtual machine.

I also referenced the existing Azure resource group rather than creating a completely separate resource group.

The configuration followed the same general infrastructure setup as the earlier manual deployment, including Ubuntu as the operating system, networking and the security rules required to access the VM.

### Resource relationships

I used Terraform resource references to connect the different components.

For example, the subnet was associated with the virtual network, while the network interface was connected to the subnet. The virtual machine then used that network interface to connect to the network.

The public IP address was associated with the network interface, allowing the VM to be reached externally. The NSG was also associated with the network interface to control the inbound traffic allowed to the VM.

This allowed Terraform to understand the dependencies between the resources and provision them in the appropriate order.

### Security configuration

I defined inbound security rules through the Network Security Group.

SSH traffic on port 22 was restricted to my public IP address instead of allowing access from any source. HTTP traffic on port 80 was allowed publicly so that the application could be accessed externally.

I later extended the configuration to allow HTTPS traffic on port 443 when setting up secure access to the application.

### Deployment process

I used the Terraform workflow to initialise the Azure provider, review the proposed infrastructure changes and apply the configuration.

I used `terraform init` to initialise the working directory and download the required provider.

I then used `terraform plan` to review the changes Terraform intended to make before applying them. This was important because it allowed me to understand which resources would be created or modified rather than applying changes without first reviewing them.

After reviewing the plan, I used `terraform apply` to apply the configuration to Azure.

### Challenges encountered

One challenge I encountered was configuring the SSH source IP address correctly.

Because I was working through WSL, I initially became concerned that the internal IP address assigned to my WSL environment could change whenever I restarted it. This raised questions about how to maintain the SSH access restriction in the Terraform configuration.

I had to distinguish between the internal WSL IP address and the public IP address that Azure sees when I connect to the VM. The NSG rule needed to use my public IP address rather than the changing internal WSL address.

I also had to review the Terraform plan carefully when modifying the security rules to ensure that the intended changes were being applied without unnecessarily affecting the existing infrastructure.

### AI usage

I used AI to assist with drafting the initial Terraform configuration, particularly the definitions and relationships between the Azure resources.

I also used it to understand the Azure provider documentation, review Terraform resource references and troubleshoot configuration issues. I used the suggested configuration as a starting point and worked through the resources and their relationships so that I could understand what each component was doing.
