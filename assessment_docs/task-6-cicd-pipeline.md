# Task 6: CI/CD Pipeline with Cloud Integration

### Approach

The main idea behind this task was to automate the application deployment process. I wanted changes made to the Django application, including changes involving the database and application functionality, to go through a pipeline and eventually be deployed to the Azure VM without having to repeat the entire manual deployment process.

I chose GitHub Actions because it integrates directly with GitHub repositories and I had some previous experience using it.

### Pipeline configuration

I started by creating a GitHub Actions workflow to build and validate the Docker image whenever changes were pushed to the main branch.

The initial workflow was defined in `build.yml`. It built the Docker image and used the Git commit SHA as the image tag. This was useful because each image could be associated with the specific version of the source code that produced it.

I then extended the process to include deployment to Azure. The intention was to have the built image stored as an artifact in Azure Blob Storage so that it could be retrieved by the VM during deployment.

This separated the image-building process from the deployment process and meant that the VM did not have to build the application image itself.

### Azure integration and deployment

I integrated GitHub Actions with Azure to allow the pipeline to interact with the cloud resources.

The process involved configuring the required authentication and permissions between GitHub and Azure. I also had to configure access between the Azure VM and Blob Storage so that the VM could retrieve the image artifact.

Once the image was available, the VM could download it, load it into Docker and use Docker Compose to run the application.

I maintained separate Docker Compose configurations for the application setup and deployment. The deployment configuration, `docker-compose.deploy.yml`, was used on the VM to define how the application and PostgreSQL database should run in the deployment environment.

This allowed the application to run as separate services while keeping their configuration and networking together.

### Authentication and permissions

One important part of the implementation was configuring the permissions required for the different components to communicate.

I configured GitHub Actions authentication using OpenID Connect (OIDC), rather than relying on a long-lived Azure password or secret for that authentication.

I also configured the VM's identity and the required Azure permissions so that it could access the Blob Storage artifact.

This meant that the pipeline and the VM had the access required for their respective responsibilities.

### Challenges encountered

One of the main challenges was configuring authentication and permissions between GitHub Actions and Azure.

During the OIDC setup, we encountered a federated identity credential mismatch. The subject configured in Azure did not match the identity presented by the GitHub Actions workflow. This prevented the workflow from authenticating successfully. We had to review and correct the federated identity configuration.

Another challenge was configuring the permissions required for the VM to retrieve the Docker image from Blob Storage. We had to ensure that the VM had the appropriate access to the storage resource.

There was also some additional configuration involved in getting the deployment process to work across GitHub Actions, Azure Blob Storage, the VM and Docker Compose.

Working through these issues helped me understand that setting up a CI/CD pipeline is not only about writing the workflow YAML. The authentication, permissions and communication between the different services are equally important.

### Testing and verification

After configuring the pipeline, I verified that the workflow could build the Docker image and that the deployment process could run on the Azure VM.

I also checked the running containers and confirmed that the application was accessible through the VM's public endpoint.

The application was subsequently configured behind Nginx and made accessible through HTTPS.

### AI usage

I used AI extensively during this task to help scaffold the GitHub Actions workflow files and the deployment configuration.

I also used it to understand the Azure authentication process, configure the required permissions between GitHub and Azure, and troubleshoot issues encountered during deployment.

AI was particularly useful in helping me understand how the different components connected, including GitHub Actions, Azure Blob Storage, the VM and Docker Compose. I used the suggested configurations as a starting point and worked through the errors and changes during implementation.
