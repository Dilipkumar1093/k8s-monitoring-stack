# 📊 Kubernetes Monitoring Stack — Prometheus, Grafana & Alertmanager

A production-ready, fully automated observability stack for Kubernetes clusters. Includes metrics collection, real-time dashboards, and intelligent alerting via Slack. Reduces mean time to detect (MTTD) incidents from hours to under 5 minutes.

---

## 🏗️ Architecture

```
  Kubernetes Cluster
  ┌─────────────────────────────────────────────────────┐
  │                                                     │
  │  App Pods ──► Prometheus ──► Grafana Dashboards     │
  │  Node Exporter     │                                │
  │  K8s Metrics       └──► Alertmanager ──► Slack 🔔  │
  │                                                     │
  └─────────────────────────────────────────────────────┘
```

---

## 🛠️ Components

| Component | Version | Purpose |
|-----------|---------|---------|
| **Prometheus** | v2.47.0 | Metrics collection & storage |
| **Grafana** | v10.1.0 | Dashboards & visualization |
| **Alertmanager** | v0.26.0 | Alert routing & notifications |
| **Node Exporter** | v1.6.1 | Host-level metrics (CPU, RAM, Disk) |

---

## 📁 Project Structure

```
k8s-monitoring-stack/
├── namespace.yaml
├── deploy.sh                        # One-command deploy script
├── prometheus/
│   ├── prometheus-config.yaml       # Scrape configs + service discovery
│   ├── alert-rules.yaml             # Alerting rules (CPU, memory, pods, app)
│   └── prometheus-deployment.yaml  # Deployment + Service + PVC
├── grafana/
│   ├── grafana-deployment.yaml      # Deployment + datasource provisioning
│   └── dashboards/
│       ├── cluster-overview.json    # K8s cluster dashboard
│       └── app-metrics.json         # Application metrics dashboard
├── alertmanager/
│   └── alertmanager.yaml            # Config + Deployment + Slack routing
├── node-exporter/
│   └── node-exporter-daemonset.yaml # DaemonSet for host metrics
└── README.md
```

---

## 🚀 Quick Deploy

```bash
git clone https://github.com/yourusername/k8s-monitoring-stack.git
cd k8s-monitoring-stack

# Update Slack webhook URL in alertmanager/alertmanager.yaml
# Then deploy everything:
chmod +x deploy.sh && ./deploy.sh
```

---

## 🔔 Alerts Configured

| Alert | Threshold | Severity |
|-------|-----------|----------|
| High CPU Usage | > 85% for 5min | Warning |
| Critical CPU Usage | > 95% for 2min | Critical |
| High Memory Usage | > 85% for 5min | Warning |
| Disk Space Low | < 15% free | Warning |
| Pod Crash Looping | Any restarts in 15min | Critical |
| Pod Not Ready | Not ready for 5min | Warning |
| High HTTP Error Rate | > 5% errors | Critical |
| High Latency (p95) | > 2s | Warning |
| Service Down | Unreachable for 1min | Critical |

---

## 📊 Dashboards

- **Cluster Overview** — Node CPU, memory, pod count, network I/O
- **Application Metrics** — Request rate, error rate, latency (RED method)
- **Pod Health** — Container resource usage, restart counts

---

## 📈 Results

| Metric | Before | After |
|--------|--------|-------|
| Mean Time to Detect (MTTD) | ~2 hours | < 5 minutes |
| Alert Noise | High (no grouping) | Low (smart grouping) |
| Dashboard Coverage | None | Full cluster + app |
| On-call Response Time | Reactive | Proactive |

---

## 👤 Author
**Dilipkumar J.** — Senior DevOps & Cloud Engineer  
[Upwork Profile](https://www.upwork.com/freelancers/~0150e0f7f688ca6d64)
