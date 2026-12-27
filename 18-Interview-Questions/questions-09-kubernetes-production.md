# Kubernetes Production Questions (Q801-Q900)

## 801. What is production readiness in Kubernetes?
**Answer:** It means the application and cluster are configured for reliability, observability, security, and scaling.

## 802. What is high availability?
**Answer:** It is the ability of a system to keep running even when some components fail.

## 803. Why run multiple replicas in production?
**Answer:** Multiple replicas improve availability and allow load distribution.

## 804. What is a rolling update strategy?
**Answer:** It updates pods gradually while keeping service available.

## 805. What is a blue-green deployment?
**Answer:** It keeps two environments and switches traffic from old to new.

## 806. What is a canary deployment?
**Answer:** It sends a small portion of traffic to the new version before full rollout.

## 807. What is progressive delivery?
**Answer:** It is a deployment approach that increases traffic to new versions gradually.

## 808. Why use readiness probes in production?
**Answer:** They prevent traffic from going to pods that are not ready.

## 809. Why use liveness probes in production?
**Answer:** They restart hung or broken containers.

## 810. Why use startup probes in production?
**Answer:** They help slow-starting apps avoid premature restarts.

## 811. What is a PodDisruptionBudget?
**Answer:** It limits how many pods can be voluntarily disrupted at once.

## 812. Why is PDB important?
**Answer:** It helps protect availability during maintenance or autoscaling.

## 813. What is resource planning in production?
**Answer:** It is setting realistic CPU and memory requests and limits.

## 814. Why tune requests and limits carefully?
**Answer:** Bad values cause waste, throttling, or OOM kills.

## 815. What is namespace isolation?
**Answer:** It separates workloads, policies, and resource quotas by team or app.

## 816. What is multi-tenancy?
**Answer:** Multiple teams share a cluster with logical separation and controls.

## 817. What is workload density?
**Answer:** It is how many pods are packed onto nodes.

## 818. What is cost optimization in production?
**Answer:** It is running workloads with enough capacity while minimizing waste.

## 819. Why use spot instances in production?
**Answer:** They reduce cost for fault-tolerant workloads.

## 820. Why avoid spot instances for some workloads?
**Answer:** They can be interrupted unexpectedly.

## 821. What is node diversification?
**Answer:** It is spreading workloads across node types or zones.

## 822. Why use multiple availability zones?
**Answer:** It improves resilience against zone failure.

## 823. What is a production SLO?
**Answer:** It is a reliability target for a service in production.

## 824. Why define SLOs?
**Answer:** They guide alerting, planning, and release decisions.

## 825. What is capacity planning?
**Answer:** It is forecasting how much compute, memory, and storage are needed.

## 826. What is an upgrade strategy?
**Answer:** It is the plan for updating cluster or application versions safely.

## 827. What is version skew?
**Answer:** It is a mismatch between control plane, nodes, or client versions.

## 828. Why test upgrades in staging?
**Answer:** It reduces the risk of production outages.

## 829. What is disaster recovery?
**Answer:** It is the process for restoring service after a major failure.

## 830. Why backup etcd?
**Answer:** etcd contains the cluster’s desired and current state.

## 831. Why back up persistent volumes?
**Answer:** They hold application data that must survive failures.

## 832. What is an application backup plan?
**Answer:** It is a repeatable method to save and restore app data and config.

## 833. What is secret rotation?
**Answer:** It is regularly changing credentials or keys.

## 834. Why rotate secrets?
**Answer:** It reduces the impact of credential leakage.

## 835. What is image provenance?
**Answer:** It is knowing where an image came from and whether it is trusted.

## 836. Why use pinned image tags or digests?
**Answer:** It avoids unexpected changes from mutable tags.

## 837. What is admission control useful for in production?
**Answer:** It enforces policy before resources are created.

## 838. Why use image scanning?
**Answer:** It helps detect vulnerable container images.

## 839. Why use namespace quotas?
**Answer:** They prevent one team from consuming all cluster resources.

## 840. Why use NetworkPolicies in production?
**Answer:** They reduce lateral movement and limit traffic blast radius.

## 841. Why use RBAC least privilege?
**Answer:** It limits the damage from compromised identities.

## 842. Why use separate service accounts per app?
**Answer:** It isolates permissions and audits better.

## 843. What is production logging strategy?
**Answer:** Centralize logs and keep enough context for debugging.

## 844. What is production monitoring strategy?
**Answer:** Track metrics, logs, traces, and alerts for critical paths.

## 845. What is a runbook in production operations?
**Answer:** It is a document that explains how to handle common incidents.

## 846. What is a maintenance window?
**Answer:** It is a planned time for upgrades or disruptive operations.

## 847. Why avoid changing too many things at once?
**Answer:** It makes root cause analysis much harder.

## 848. What is canary rollback?
**Answer:** It is quickly reverting a bad canary release.

## 849. What is a kill switch?
**Answer:** It is a quick way to disable a risky feature or traffic path.

## 850. What is feature flagging?
**Answer:** It allows turning features on or off without redeploying.

## 851. Why use horizontal scaling for web apps?
**Answer:** It lets you add more pods to handle traffic.

## 852. Why use vertical scaling for some apps?
**Answer:** Some apps perform better with larger individual pods.

## 853. What is a production bottleneck?
**Answer:** It is the resource or dependency that limits throughput or latency.

## 854. What is load testing?
**Answer:** It is testing how a system performs under expected or peak load.

## 855. What is stress testing?
**Answer:** It is pushing the system beyond normal capacity to see how it fails.

## 856. Why do you need synthetic checks?
**Answer:** They validate user-facing functionality from the outside.

## 857. What is real user monitoring?
**Answer:** It measures actual user experience in production.

## 858. What is an error budget policy?
**Answer:** It defines how much risk can be taken when reliability is below target.

## 859. Why are postmortems important?
**Answer:** They help teams learn from incidents and improve the system.

## 860. What should a postmortem include?
**Answer:** Timeline, impact, root cause, contributing factors, and action items.

## 861. Why use immutable infrastructure?
**Answer:** It reduces configuration drift and makes deployments repeatable.

## 862. What is drift?
**Answer:** It is when actual system state differs from intended configuration.

## 863. Why use GitOps in production?
**Answer:** It makes changes auditable and reproducible.

## 864. What is a declarative production workflow?
**Answer:** It applies desired state from version-controlled manifests.

## 865. Why use separate environments?
**Answer:** They reduce risk by isolating dev, staging, and production.

## 866. What is a staging environment for?
**Answer:** It validates changes before production.

## 867. What is a production namespace boundary?
**Answer:** It isolates prod workloads from non-prod workloads.

## 868. Why is secret management critical?
**Answer:** Secrets protect sensitive access to databases, APIs, and infrastructure.

## 869. Why is observability critical?
**Answer:** It helps detect and diagnose issues before users are heavily impacted.

## 870. What is a common production anti-pattern?
**Answer:** Running everything as cluster-admin or root.

## 871. What is a production-ready manifest?
**Answer:** A manifest with sensible resources, probes, labels, and security settings.

## 872. Why document dependencies?
**Answer:** It helps understand how a service can fail or be impacted.

## 873. What is a dependency outage?
**Answer:** A failure in another service that affects your app.

## 874. What is graceful shutdown?
**Answer:** It allows an app to finish in-flight requests before exiting.

## 875. Why use preStop hooks?
**Answer:** They give pods time to shut down cleanly.

## 876. What is terminationGracePeriodSeconds?
**Answer:** It is the time Kubernetes waits before forcefully killing a pod.

## 877. Why is startup time important?
**Answer:** Slow startups can affect readiness and autoscaling behavior.

## 878. What is service mesh value in production?
**Answer:** It can add traffic management, security, and telemetry.

## 879. Why might service mesh be too heavy?
**Answer:** It adds complexity and operational overhead.

## 880. What is a production ingress requirement?
**Answer:** It should handle TLS, routing, and availability reliably.

## 881. Why use TLS in production?
**Answer:** It encrypts data in transit.

## 882. Why use certificate automation?
**Answer:** It avoids expired certificates and manual renewals.

## 883. What is a scaling headroom strategy?
**Answer:** It keeps spare capacity for sudden spikes.

## 884. What is a capacity buffer?
**Answer:** It is extra unused capacity reserved for spikes or failures.

## 885. Why is version control important in production?
**Answer:** It tracks what changed and who changed it.

## 886. What is config drift detection?
**Answer:** It identifies configuration changes that were not intended.

## 887. What is the purpose of change approvals?
**Answer:** They reduce risk for production changes.

## 888. What is production incident triage?
**Answer:** It is quickly determining severity, scope, and next actions.

## 889. Why keep a rollback plan?
**Answer:** It lets you recover quickly if a deployment fails.

## 890. What is release gating?
**Answer:** It is blocking a release until health checks or tests pass.

## 891. What is a production readiness review?
**Answer:** It checks whether a service is ready for production use.

## 892. What should be reviewed before launch?
**Answer:** Security, observability, reliability, backup, scaling, and rollback.

## 893. Why use separate node pools?
**Answer:** It isolates workloads by size, type, or criticality.

## 894. What is a critical workload?
**Answer:** It is a workload that must stay available for the business.

## 895. What is a non-critical workload?
**Answer:** It can tolerate interruption or delay.

## 896. Why classify workloads by criticality?
**Answer:** It helps assign the right resources and protections.

## 897. What is the goal of production engineering?
**Answer:** To keep systems reliable, secure, scalable, and maintainable.

## 898. What is the goal of stable releases?
**Answer:** To reduce user impact while changing software safely.

## 899. What is the ultimate production metric?
**Answer:** User experience and service availability.

## 900. What is the most important production principle?
**Answer:** Make safe changes, observe them, and roll back quickly if needed.
