# Windows Prometheus Monitoring

A reusable Windows monitoring stack built with Prometheus, Grafana, Docker Compose, and windows_exporter.

## Features

- Prometheus scraping Windows hosts via windows_exporter
- Grafana dashboards provisioned from source control
- File-based target discovery for easy host management
- Docker Compose local environment for fast iteration
- Designed to be portable into homelab or Kubernetes environments later

## Stack

- Prometheus
- Grafana
- windows_exporter
- Docker Compose

## Getting started

### 1. Start windows_exporter on a Windows machine
Make sure the exporter is reachable on port `9182`.

### 2. Update the target list
Edit:

`prometheus/targets/windows.json`

and set the correct Windows host IP.

### 3. Start the stack

```bash
docker compose up -d
```

### 4. Access the services

- Prometheus: http://localhost:9090
- Grafana: http://localhost:3000

Default Grafana credentials:

- user: admin
- password: admin

### 5. Next steps

- Build custom dashboards
- Add alerts
- Add multiple Windows hosts
- Export/import dashboards for homelab use

# Resources:

## Configuration Files Overview

### Prometheus

- `prometheus/prometheus.yml`
  - Main Prometheus configuration
  - Defines scrape jobs and service discovery
  - Docs: https://prometheus.io/docs/prometheus/latest/configuration/configuration/

- `prometheus/targets/windows.json`
  - File-based service discovery for Windows hosts
  - Allows dynamic updates without restarting Prometheus
  - Docs: https://prometheus.io/docs/guides/file-sd/

### Grafana

- `grafana/provisioning/datasources/prometheus.yml`
  - Automatically provisions Prometheus as a Grafana datasource
  - Docs: https://grafana.com/docs/grafana/latest/administration/provisioning/#datasources

- `grafana/provisioning/dashboards/dashboards.yml`
  - Configures Grafana to load dashboards from files
  - Docs: https://grafana.com/docs/grafana/latest/administration/provisioning/#dashboards

- `grafana/dashboards/windows-overview.json`
  - Dashboard definition (panels, queries, layout)
  - Docs: https://grafana.com/docs/grafana/latest/dashboards/json-model/

