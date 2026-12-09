# Task 1: Version Control Integration

### Approach

I created a lightweight web application called DeployLog. The main objective was to have a simple application that could be deployed and used as an endpoint for demonstrating the infrastructure and DevOps components of the assessment.

The application provides a landing page that presents deployment information for different services, including their deployment status. It is intentionally small because the main focus of the project was not building a complex application, but using it to demonstrate the deployment and infrastructure setup.

### Technology and database

I used Django to build the web application because I had previous experience working with the framework. For the relational database, I chose PostgreSQL.

The application uses Django models to define the structure of the deployment records. These records are stored in PostgreSQL, and Django queries the database to retrieve the information that is displayed on the landing page.

### Repository setup

I first created a remote repository on GitHub and then cloned it into my local development environment.

I prefer this approach because cloning an existing remote repository establishes the Git connection immediately. It also means that the local and remote repositories are already linked, making it easier to push subsequent changes.

### Commits and version control

I organised my commits around the different stages of development. My intention was to use descriptive commit messages that reflected the changes made at each stage rather than using generic messages.

This made the development history easier to follow.

### Challenges encountered

I did not encounter any major challenges during this task. The repository setup and initial application development were relatively straightforward.

### AI usage

I used AI to help scaffold parts of the Django application, particularly the initial project files and structure. This included assistance with configuration, views and the database-related components. I then used these components as the foundation for the application.
