# Task 7: Site Reliability Engineering

## 1. Monitoring implementation

After deploying the DeployLog application, I wanted to introduce monitoring so that I could observe both the application and the infrastructure hosting it. The objective was not just to confirm that the website was accessible, but also to identify potential problems with the server, application and database.

I used Prometheus and Grafana to implement the monitoring setup.

Prometheus was responsible for collecting and evaluating metrics, while Grafana provided a dashboard where I could visualise the collected information.

I used different exporters to collect metrics from the different components:

- **Node Exporter:** Collected server-level metrics, including CPU, memory and disk usage.
- **PostgreSQL Exporter:** Exposed PostgreSQL database metrics for Prometheus to collect.
- **Blackbox Exporter:** Checked whether the application endpoint was reachable.

I configured Prometheus to collect these metrics and created a Grafana dashboard called *DeployLog – Infrastructure & Application Monitoring*. The dashboard brought together application availability, CPU usage, memory usage, disk usage and PostgreSQL monitoring.

I also configured alert rules to identify conditions such as application health-check failures, database unavailability, exporter failures and high resource usage.

The purpose of these alerts was to make it easier to identify potential failures before they significantly affect the application.

Grafana was configured to listen on the VM's localhost interface rather than being exposed publicly. I accessed it securely through SSH port forwarding.

## 2. Monitoring verification

I accessed the Grafana dashboard through the SSH tunnel and confirmed that the monitoring interface was working. I also configured the Prometheus alert rules.

Alertmanager notification delivery was not fully configured and verified, so I have not treated email or other external notifications as operational.
