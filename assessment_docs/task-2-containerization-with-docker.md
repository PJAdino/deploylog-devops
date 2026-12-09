# Task 2: Containerization with Docker

### Approach

After developing the Django application, I moved on to containerizing it using Docker.

Since Django is a Python framework, I chose a Python slim base image. My intention was to keep the image relatively lightweight rather than use a larger general-purpose image.

I then structured the Dockerfile around the requirements of the application. This included setting the working directory, configuring the environment and preparing the application files and dependencies needed for it to run inside the container.

### Dependencies and application server

I used a `requirements.txt` file to manage the Python dependencies.

Within the Dockerfile, I followed the usual build process: first setting up the base image and working directory, then copying the requirements file and installing the dependencies before copying and preparing the rest of the application.

I also decided to use Gunicorn as the application server. I was aware that for a production-oriented container setup, it is preferable to use an application server such as Gunicorn rather than rely on Django's built-in development server.

### Docker Compose and database

For running the application, I used Docker Compose to manage both the Django application and the PostgreSQL database.

Rather than building a separate database image, I used the existing PostgreSQL image and configured it as a separate service. Docker Compose made it easier to define and run both services together, including their configuration and networking.

I configured the necessary port mappings so that the application could be accessed from my host machine while running inside its container.

### Testing and verification

After configuring the services, I built the Docker image and started the containers using Docker Compose.

The setup was successful, and I was able to access the application's landing page from my laptop while the application was running inside the containers. This confirmed that the containerized application was accessible and that the services were running together as expected.

### Challenges encountered

The main challenge I encountered was port conflicts on the host machine. Some of the host ports I initially wanted to use were already occupied by other processes or services.

I resolved this by selecting alternative available host ports and updating the port mappings. Once the ports were correctly configured, Docker Compose was able to start the services successfully.

### AI usage

I used AI to assist with Dockerfile scaffolding and some of the initial container configuration. I also used it to help structure the application setup, while making decisions about the base image, application server and overall containerization approach.
