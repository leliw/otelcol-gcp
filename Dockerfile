FROM otel/opentelemetry-collector-contrib:0.135.0
ADD otel-collector-config.yaml /etc/otelcol-contrib/config.yaml
CMD ["--config", "/etc/otelcol-contrib/config.yaml", "--feature-gates=exporter.googlemanagedprometheus.intToDouble" ]