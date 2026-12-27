# Kubernetes Observability Questions (Q501-Q600)

## 501. What is observability in Kubernetes?
**Answer:** Observability is the ability to understand cluster and application behavior using metrics, logs, and traces.

## 502. What are the three pillars of observability?
**Answer:** Metrics, logs, and traces.

## 503. What does Prometheus do?
**Answer:** Prometheus scrapes and stores time-series metrics from Kubernetes and applications.

## 504. What is Grafana used for?
**Answer:** Grafana visualizes metrics and dashboards from data sources like Prometheus.

## 505. What is kube-state-metrics?
**Answer:** It exposes Kubernetes object state as Prometheus metrics.

## 506. What is node-exporter?
**Answer:** Node Exporter exposes host-level system metrics such as CPU, memory, disk, and network.

## 507. What is a ServiceMonitor?
**Answer:** A ServiceMonitor tells Prometheus Operator which Services to scrape.

## 508. What is a PodMonitor?
**Answer:** A PodMonitor tells Prometheus Operator which Pods to scrape directly.

## 509. What is a PrometheusRule?
**Answer:** It defines recording and alerting rules for Prometheus.

## 510. What is Alertmanager used for?
**Answer:** Alertmanager receives, groups, deduplicates, and routes alerts.

## 511. Why are labels important in monitoring?
**Answer:** Labels let you filter, group, and query metrics by namespace, pod, service, and more.

## 512. What is a metric in Prometheus?
**Answer:** A metric is a numerical measurement recorded over time.

## 513. What is a time series?
**Answer:** A time series is a metric value with a timestamp and labels.

## 514. What does scrape interval mean?
**Answer:** It is how often Prometheus collects metrics from a target.

## 515. What is a target in Prometheus?
**Answer:** A target is an endpoint that Prometheus scrapes for metrics.

## 516. What is a recording rule?
**Answer:** It precomputes a PromQL expression and stores the result as a new metric.

## 517. What is an alerting rule?
**Answer:** It triggers an alert when a PromQL expression matches a condition.

## 518. What is PromQL?
**Answer:** PromQL is the query language used to query Prometheus metrics.

## 519. What does rate() do in PromQL?
**Answer:** It calculates the per-second average rate of increase of a counter.

## 520. What does sum by() do in PromQL?
**Answer:** It aggregates metrics while keeping only the listed labels.

## 521. What does count() do in PromQL?
**Answer:** It counts the number of time series in the result.

## 522. What does kube_pod_info show?
**Answer:** It exposes basic information about pods such as namespace and pod name.

## 523. What does kube_pod_status_ready show?
**Answer:** It indicates whether a pod is in Ready condition.

## 524. What does container_cpu_usage_seconds_total represent?
**Answer:** It is the cumulative CPU time used by a container.

## 525. What is the purpose of dashboards?
**Answer:** Dashboards provide a visual summary of cluster health and trends.

## 526. What is a good dashboard for cluster overview?
**Answer:** A dashboard that shows node health, pod status, workloads, and resource usage.

## 527. What is the difference between logs and metrics?
**Answer:** Metrics are numeric and time-based; logs are text records of events.

## 528. What is the difference between logs and traces?
**Answer:** Logs record events, while traces show request paths across services.

## 529. What is log aggregation?
**Answer:** It is collecting logs from many pods into a centralized system.

## 530. Why is centralized logging useful?
**Answer:** It makes debugging across many pods and namespaces much easier.

## 531. What is a log tail?
**Answer:** It is the most recent part of a log stream.

## 532. What does kubectl logs show?
**Answer:** It shows the logs from a container in a pod.

## 533. What does kubectl logs -f do?
**Answer:** It streams logs continuously.

## 534. What does kubectl top pods show?
**Answer:** It shows current CPU and memory usage of pods.

## 535. What does kubectl top nodes show?
**Answer:** It shows current CPU and memory usage of nodes.

## 536. What is the metrics-server?
**Answer:** It provides resource usage metrics for kubectl top and autoscaling.

## 537. Why are container metrics important?
**Answer:** They help detect saturation, throttling, and memory pressure.

## 538. What is a namespace dashboard useful for?
**Answer:** It helps compare workload health across namespaces.

## 539. What is a pod readiness dashboard useful for?
**Answer:** It helps identify how many pods are ready versus desired.

## 540. What does “UP” mean in Prometheus targets?
**Answer:** It means the scrape target is reachable and responding successfully.

## 541. What does “DOWN” mean in Prometheus targets?
**Answer:** It means Prometheus cannot scrape the target successfully.

## 542. What is a blackbox exporter?
**Answer:** It probes endpoints from the outside and exposes probe metrics.

## 543. What is an exporter?
**Answer:** An exporter translates system or app data into Prometheus metrics.

## 544. What is the purpose of alert routing?
**Answer:** It sends alerts to the right receiver, such as email, Slack, or PagerDuty.

## 545. What is alert deduplication?
**Answer:** It avoids sending duplicate alerts for the same issue.

## 546. What is alert grouping?
**Answer:** It batches related alerts together.

## 547. What is an alert receiver?
**Answer:** It is the destination that receives alerts.

## 548. What is a silence in Alertmanager?
**Answer:** It temporarily suppresses matching alerts.

## 549. What is a webhook receiver?
**Answer:** It sends alerts to an HTTP endpoint.

## 550. Why are alert annotations useful?
**Answer:** They give context, such as summary, description, or runbook links.

## 551. What is a runbook link?
**Answer:** It points to troubleshooting steps for an alert.

## 552. Why is monitoring required in production?
**Answer:** It helps detect failures early and reduces downtime.

## 553. What is SLO in monitoring?
**Answer:** It is a service level objective defining a reliability target.

## 554. What is SLA?
**Answer:** It is a service level agreement, usually a contractual reliability commitment.

## 555. What is error budget?
**Answer:** It is the allowed amount of unreliability before you must slow risky changes.

## 556. What is saturation?
**Answer:** It is when a resource such as CPU, memory, or disk is near capacity.

## 557. What is latency?
**Answer:** It is the time taken for a request to complete.

## 558. What is throughput?
**Answer:** It is the number of requests handled per unit time.

## 559. What is availability?
**Answer:** It is the proportion of time a service is usable.

## 560. What is a golden signal?
**Answer:** Latency, traffic, errors, and saturation.

## 561. What is the purpose of probes in monitoring?
**Answer:** Probes help Kubernetes know when to restart containers or send traffic.

## 562. Why monitor readiness?
**Answer:** It shows whether a pod can serve traffic.

## 563. Why monitor liveness?
**Answer:** It helps detect dead or stuck containers.

## 564. What is a dashboard variable?
**Answer:** It lets you filter dashboard panels dynamically.

## 565. What is multi-tenancy in monitoring?
**Answer:** It is separating visibility and access across teams or namespaces.

## 566. What is federated monitoring?
**Answer:** It aggregates metrics from multiple clusters.

## 567. What is remote write in Prometheus?
**Answer:** It sends scraped metrics to another storage backend.

## 568. What is remote read?
**Answer:** It fetches metrics from an external long-term store.

## 569. Why use long-term metric storage?
**Answer:** It preserves data beyond local Prometheus retention.

## 570. What is retention in Prometheus?
**Answer:** It is how long Prometheus keeps metrics locally.

## 571. What is a scrape config?
**Answer:** It defines how Prometheus finds and scrapes targets.

## 572. What is a label mismatch in monitoring?
**Answer:** It is when filters or selectors do not match the expected labels.

## 573. What is a missing metric problem?
**Answer:** The exporter or scrape target may be down or misconfigured.

## 574. What is a noisy alert?
**Answer:** An alert that fires too often without being actionable.

## 575. What is alert fatigue?
**Answer:** It happens when too many alerts make important ones harder to notice.

## 576. Why do you normalize metrics?
**Answer:** It makes comparisons across pods, nodes, and namespaces easier.

## 577. What is a service dependency map?
**Answer:** It shows how services depend on each other.

## 578. Why is namespace filtering useful in Grafana?
**Answer:** It helps isolate metrics for a specific team or app.

## 579. What is a query label filter?
**Answer:** It narrows a PromQL query to selected label values.

## 580. What does condition="true" mean in kube_pod_status_ready?
**Answer:** It selects only pods that are currently ready.

## 581. What is the difference between ready and desired pod count?
**Answer:** Desired is the target count; ready is the number actually able to serve.

## 582. What is cluster health monitoring?
**Answer:** It is tracking the state of nodes, pods, workloads, and core services.

## 583. What is control plane monitoring?
**Answer:** It is monitoring API server, scheduler, controller manager, and etcd health.

## 584. Why monitor etcd?
**Answer:** etcd stores cluster state, so its health is critical.

## 585. What is a failed scrape?
**Answer:** It is when Prometheus cannot successfully collect metrics from a target.

## 586. What is a scrape timeout?
**Answer:** It is the maximum time Prometheus waits for a target response.

## 587. What is relabeling in Prometheus?
**Answer:** It rewrites labels during target discovery or scraping.

## 588. What is a service discovery method?
**Answer:** It is how Prometheus finds targets automatically.

## 589. What is the benefit of dynamic service discovery?
**Answer:** It avoids manual target configuration.

## 590. What is a target endpoint path?
**Answer:** It is the URL path on which metrics are exposed, often /metrics.

## 591. What is a named port in ServiceMonitor?
**Answer:** It is the Service port name the monitor should scrape.

## 592. Why use named ports instead of port numbers?
**Answer:** Named ports are easier to maintain and less brittle.

## 593. What is observability for SREs?
**Answer:** It is the ability to understand system behavior and troubleshoot quickly.

## 594. What is a health check dashboard?
**Answer:** It shows the overall status of key services and workloads.

## 595. What is application-level observability?
**Answer:** It is monitoring business or app-specific signals in addition to infrastructure.

## 596. What is infrastructure-level observability?
**Answer:** It focuses on nodes, pods, CPU, memory, disk, and network.

## 597. What is the purpose of a runbook in observability?
**Answer:** It helps operators respond consistently to incidents.

## 598. What should be monitored first in a new cluster?
**Answer:** Cluster health, control plane, nodes, system pods, and core applications.

## 599. What is the best observability setup for Kubernetes?
**Answer:** Metrics, logs, traces, alerting, and dashboards together.

## 600. What is the main goal of observability?
**Answer:** To detect issues quickly, understand root cause, and restore service fast.
