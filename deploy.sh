#!/bin/bash
# deploy.sh — Deploy full monitoring stack to Kubernetes
set -e

echo "🚀 Deploying K8s Monitoring Stack..."

# Create namespace
kubectl apply -f namespace.yaml

# Deploy Prometheus
echo "📡 Deploying Prometheus..."
kubectl apply -f prometheus/prometheus-config.yaml
kubectl apply -f prometheus/alert-rules.yaml
kubectl apply -f prometheus/prometheus-deployment.yaml

# Deploy Alertmanager
echo "🔔 Deploying Alertmanager..."
kubectl apply -f alertmanager/alertmanager.yaml

# Deploy Grafana
echo "📊 Deploying Grafana..."
kubectl apply -f grafana/grafana-deployment.yaml

# Deploy Node Exporter
echo "🖥️  Deploying Node Exporter..."
kubectl apply -f node-exporter/node-exporter-daemonset.yaml

# Wait for pods
echo "⏳ Waiting for pods to be ready..."
kubectl rollout status deployment/prometheus  -n monitoring --timeout=120s
kubectl rollout status deployment/grafana     -n monitoring --timeout=120s
kubectl rollout status deployment/alertmanager -n monitoring --timeout=120s

echo ""
echo "✅ Monitoring stack deployed successfully!"
echo ""
echo "📊 Access Grafana:      kubectl port-forward svc/grafana 3000:3000 -n monitoring"
echo "📡 Access Prometheus:   kubectl port-forward svc/prometheus 9090:9090 -n monitoring"
echo "🔔 Access Alertmanager: kubectl port-forward svc/alertmanager 9093:9093 -n monitoring"
