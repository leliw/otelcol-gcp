# Open Telemetry Collector for Google Cloud Platform

This repository contains a distribution of the OpenTelemetry Collector that is pre-configured to export telemetry data to Google Cloud Platform (GCP) services such as Cloud Monitoring and Cloud Trace. The distribution includes a set of components that are optimized for GCP, making it easier to collect and export telemetry data from your applications running on GCP.

## Features

- pre-configured exporters for Cloud Monitoring and Cloud Trace
- heartbeat endpoint for health checks: 0.0.0.0:13133
- `exporter.googlemanagedprometheus.intToDouble` feature is enabled by default

## Usage

It should be used as a sidecar or daemonset in your GCP environment. You can run the collector using the provided Docker image or build it from source.

```yaml
apiVersion: serving.knative.dev/v1
kind: Service
metadata:
  annotations:
    run.googleapis.com/ingress: all
  name: knowledge-base
spec:
  template:
    metadata:
      annotations:
        run.googleapis.com/container-dependencies: '{"knowledge-base":["otelcol"]}'
        run.googleapis.com/startup-cpu-boost: 'true'
    spec:
      containers:
      - name: knowledge-base
        image: europe-west3-docker.pkg.dev/development-428212/docker-eu/knowledge-base:latest
        env:
        - name: OTEL_EXPORTER_OTLP_ENDPOINT
          value: http://otelcol:4318
        ports:
        - containerPort: 8080
          name: http
        startupProbe:
          failureThreshold: 1
          periodSeconds: 240
          tcpSocket:
            port: 8080
          timeoutSeconds: 240
      - name: otelcol
        image: europe-west3-docker.pkg.dev/development-428212/docker-eu/otelcol-gcp:latest
        env:
        - name: GOOGLE_CLOUD_PROJECT
          value: development-428212
        startupProbe:
          failureThreshold: 3
          httpGet:
            path: /
            port: 13133
          initialDelaySeconds: 10
          periodSeconds: 30
          timeoutSeconds: 1
```
