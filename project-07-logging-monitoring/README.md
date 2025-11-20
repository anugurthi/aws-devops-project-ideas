# Project 7: Logging & Monitoring

**Goal:** See what is happening inside your application and infrastructure.

## Architecture
App Logs -> CloudWatch Logs -> Elasticsearch (OpenSearch) -> Kibana/Grafana

## Steps

1.  **Enable Logging**
    *   Configure your EC2 instances or Containers to send logs to CloudWatch Logs.

2.  **Visualize Metrics**
    *   Use CloudWatch Metrics to see CPU, Memory, and Network usage.
    *   Create a Dashboard to see all important graphs in one place.

3.  **Set Alerts**
    *   Create a CloudWatch Alarm: "If CPU > 80% for 5 minutes, send me an email."

## Key Concepts
*   **Observability:** Understanding the internal state of your system based on its outputs (logs, metrics, traces).
*   **CloudWatch:** AWS's built-in monitoring service.
*   **Grafana:** A popular open-source tool for making beautiful dashboards.
