#!/bin/bash

# ============================================================
# payment-service startup script with OpenTelemetry Java Agent
# Sends traces to OpenObserve via OTLP HTTP
# ============================================================

export OTEL_SERVICE_NAME=payment-service
export OTEL_RESOURCE_ATTRIBUTES=service.name=payment-service,deployment.environment=dev
export OTEL_TRACES_EXPORTER=otlp
export OTEL_METRICS_EXPORTER=none
export OTEL_LOGS_EXPORTER=none
export OTEL_EXPORTER_OTLP_TRACES_ENDPOINT=http://localhost:5080/api/default/traces
export OTEL_EXPORTER_OTLP_TRACES_PROTOCOL=http/protobuf
export OTEL_EXPORTER_OTLP_TRACES_HEADERS="Authorization=Basic YWRtaW5AZXhhbXBsZS5jb206aHhzVjlpN3hYbkI2SW4yRA=="

java \
  -Xms256m \
  -Xmx512m \
  -javaagent:../agents/opentelemetry-javaagent.jar \
  -jar target/payment-service-0.0.1-SNAPSHOT.jar
