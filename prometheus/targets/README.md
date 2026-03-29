# Why these files exists

This directory contains target definitions for Prometheus using file-based service discovery (file_sd_configs).

Instead of hardcoding targets in prometheus.yaml, we define them here so they can be updated dynamically without restarting Prometheus.

# Why JSON (or YAML) is used

Prometheus allows target files in JSON or YAML format, but JSON is used here because:

it is easier to generate programmatically (Go, scripts, automation)
it avoids YAML indentation and parsing issues
it is commonly used in Prometheus examples and tooling

# How it works

Prometheus is configured with:

```yaml
file_sd_configs:
  - files:
      - /etc/prometheus/targets/windows.json
```

It periodically reads this file and automatically updates the list of scrape targets.

# Resources

- [Prometheus Docs - File SD](https://prometheus.io/docs/guides/file-sd/)