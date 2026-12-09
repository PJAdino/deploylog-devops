# Incident Response Procedures

### Incident 1: Application unavailable

When the application becomes unavailable, my first step would be to investigate and isolate the source of the failure. I would not immediately assume that the application itself is down.

I would approach the investigation layer by layer:

1. **DNS resolution:** Check whether the application's domain resolves to the expected public IP address. If it does not, investigate the DNS configuration.
2. **Network connectivity:** Check whether the server is reachable and whether the required TCP connections can be established. I would also consider firewall and network security group rules.
3. **Web server:** Check whether Nginx is running and accepting requests. Inspect its logs and configuration to identify possible errors.
4. **Application:** Check whether the Django container is running and healthy. Inspect its logs for application errors.
5. **Database:** Check whether PostgreSQL is running and whether the application can establish a database connection.

I would use the error observed at each stage to narrow down the investigation. For example, a DNS resolution failure points towards a different problem from a connection timeout or an HTTP 502 response.

Once I identify the affected component, I would address the underlying cause and test the application again to confirm that service has been restored.

### Incident 2: High CPU or memory usage

When a high resource usage alert is triggered, I would first examine the available metrics to establish whether the problem is related to CPU or memory consumption.

I would then investigate which process or container is responsible using tools such as `top`, `free -h` and `docker stats`.

If the issue is CPU-related, I would investigate the processes consuming CPU resources and check whether the application is experiencing unusually high workload or CPU throttling.

If the issue is memory-related, I would identify the container consuming the most memory, inspect its logs and investigate whether the application or its configuration is responsible.

During this project, I also encountered resource constraints while running the application and monitoring stack on a relatively small VM. This highlighted the importance of managing container resource consumption. We configured memory limits for the monitoring containers to prevent them from consuming excessive resources.

If the available VM resources were insufficient for the workload, I would consider increasing the VM's capacity. I would also investigate application-level optimisation before deciding that additional infrastructure resources are necessary.

After making changes, I would monitor the metrics again to confirm that resource consumption has stabilised.

### Incident 3: PostgreSQL unavailable

If PostgreSQL becomes unavailable and the application starts returning HTTP 503, I would first establish whether the database container is running and healthy.

I would use Docker Compose to inspect the container status and review the PostgreSQL logs for errors that could explain why the database is unavailable.

I would then investigate connectivity between the Django application and PostgreSQL. Since both services run in Docker Compose, I would check the database service name, configured port, environment variables and whether the application can establish a connection to the database.

I would also check the application's health endpoint to confirm whether the database connectivity check is failing.

Once I identify the cause, I would address it. For example, this could involve correcting database configuration, resolving a connectivity issue or recovering an unhealthy database service. I would avoid restarting the database without first checking its state and logs.

After resolving the issue, I would verify that PostgreSQL is healthy, Django can connect to it and the application health endpoint returns HTTP 200 again.

### Incident 4: Recovery and incident reporting

After resolving an incident, I would not consider the process complete until I had confirmed that the affected service was fully operational again.

My recovery and reporting process would involve:

1. **Verify recovery:** Check the application health endpoint, confirm that the containers are healthy and verify that the website is accessible over HTTPS.
2. **Monitor performance:** Review Prometheus and Grafana metrics to ensure that CPU, memory, disk and database metrics have returned to acceptable levels.
3. **Confirm functionality:** Where applicable, perform a test request to confirm that the application can communicate with the database and serve requests successfully.
4. **Document the incident:** Prepare an incident report containing the symptoms, affected services, timeline, investigation findings, identified root cause, corrective actions and recovery outcome.
5. **Prevent recurrence:** Review the incident to identify improvements, such as adjusting resource limits, correcting configurations, improving monitoring or introducing additional alerts.

The purpose of incident reporting is not just to record that a problem occurred, but to understand why it happened, how it was resolved and what can be improved to reduce the likelihood of it happening again.
