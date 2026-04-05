# Windows Monitoring Stack (Prometheus + Grafana)

A production-inspired Windows monitoring stack built using Prometheus, Grafana, Docker, and windows_exporter.

This project demonstrates how to build a reusable observability system for Windows environments, designed to scale from local development to homelab and Kubernetes deployments (changes required).

## Goals
- Monitor Windows systems using open-source tooling
- Build reusable, version-controlled dashboards
- Implement dynamic service discovery
- Simulate real-world DevOps monitoring practices

## Features
- Prometheus scraping Windows hosts via windows_exporter
- File-based service discovery (file_sd_configs)
- Pre-provisioned Grafana dashboards (JSON)
- Fully containerized with Docker Compose
- Config-driven (no manual UI setup required)
- Designed for future Kubernetes migration

## Stack

- Prometheus
- Grafana
- windows_exporter
- Docker Compose

## Getting started


### 1. Install windows_exporter on a Windows machine

Ensure the exporter is running and accessible:

```sh
http://<host>:9182/metrics
```

### 2. Configure targets

Edit:

```sh
prometheus/targets/windows.json
```

Example:

```json
[
  {
    "targets": ["10.0.100.110:9182"],
    "labels": {
      "job": "windows"
    }
  }
]
```

### 3. Start the monitoring stack
```sh
docker compose up -d
```

### 4. Access services

| Service | URL |
| --- | --- |
| Prometheus | http://localhost:9090 |
| Grafana | http://localhost:3000 |

Grafana credentials:

| User | Password |
| --- | --- |
| admin | admin |

### 5. Next steps

- Build custom dashboards
- Add alerts
- Add multiple Windows hosts
- Export/import dashboards for homelab use


## Dashboard Overview

The default dashboard provides:

- Exporter health (UP/DOWN)
- CPU usage
- Memory usage
- System uptime
- Process count
- Network throughput
- Disk I/O
- Disk usage per volume



## Project Structure
```sh
.
├── docker-compose.yaml
├── prometheus/
│   ├── prometheus.yaml
│   └── targets/
│       └── windows.json
└── grafana/
    ├── dashboards/
    │   └── windows-overview.json
    └── provisioning/
        ├── datasources/
        │   └── prometheus.yaml
        └── dashboards/
            └── dashboards.yaml
```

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

