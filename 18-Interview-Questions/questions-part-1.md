# Kubernetes Interview Questions — Part 1

A practical bank of 100 Kubernetes interview questions with short answers.

## 1. What is Kubernetes?
Kubernetes is an open-source container orchestration platform that automates deployment, scaling, and management of containerized applications.

## 2. Why was Kubernetes created?
It was created to solve manual container management problems such as scaling, failover, service discovery, and rolling updates.

## 3. What problem does Kubernetes solve?
It helps teams run containers reliably across clusters with self-healing, scheduling, load balancing, and declarative management.

## 4. What is a cluster?
A Kubernetes cluster is a set of machines that run containerized applications, including a control plane and worker nodes.

## 5. What is the control plane?
The control plane manages the cluster and makes scheduling and lifecycle decisions for workloads.

## 6. What is a worker node?
A worker node runs application Pods and the components needed to communicate with the control plane.

## 7. What is etcd?
etcd is Kubernetes’ distributed key-value store used to keep cluster state.

## 8. What is kube-apiserver?
The API server exposes the Kubernetes API and is the front door for all cluster operations.

## 9. What is kube-scheduler?
The scheduler assigns Pods to nodes based on resource availability and constraints.

## 10. What is kube-controller-manager?
It runs controllers that reconcile desired and current cluster state.

## 11. What is a Pod?
A Pod is the smallest deployable unit in Kubernetes and usually contains one container or tightly related containers.

## 12. Why is a Pod not the same as a container?
A Pod is a shared execution environment for one or more containers, including networking and storage.

## 13. What is a Deployment?
A Deployment manages stateless Pods and provides rolling updates and rollback.

## 14. Why use a Deployment?
It keeps the desired number of replicas running and handles updates safely.

## 15. What is a ReplicaSet?
A ReplicaSet ensures that a specified number of Pod replicas are running.

## 16. How is a Deployment related to a ReplicaSet?
A Deployment creates and manages ReplicaSets for rollout and rollback.

## 17. What is a StatefulSet?
A StatefulSet manages stateful applications with stable network identity and ordered rollout.

## 18. What is a DaemonSet?
A DaemonSet ensures one Pod runs on selected nodes, often for logging or monitoring agents.

## 19. What is a Job?
A Job runs a task to completion and is useful for one-time batch workloads.

## 20. What is a CronJob?
A CronJob runs Jobs on a schedule like a cron expression.

## 21. What is a Namespace?
A Namespace is a logical partition inside a cluster used to organize and isolate resources.

## 22. Why use namespaces?
They help with multi-tenancy, access control, and resource organization.

## 23. What is a Service?
A Service provides a stable network endpoint for a set of Pods.

## 24. Why do Pods need Services?
Pod IPs can change; a Service gives clients a stable way to reach them.

## 25. What is ClusterIP?
ClusterIP exposes a Service only inside the cluster.

## 26. What is NodePort?
NodePort exposes a Service on a port of every node.

## 27. What is LoadBalancer?
LoadBalancer exposes a Service through an external cloud load balancer.

## 28. What is a headless Service?
A headless Service has no cluster IP and is often used for StatefulSets and direct Pod discovery.

## 29. What is a label?
A label is a key-value pair used to organize and select Kubernetes objects.

## 30. What is a selector?
A selector matches resources based on labels.

## 31. Why are labels important?
They let controllers and Services find and manage the right resources.

## 32. What is a ConfigMap?
A ConfigMap stores non-sensitive configuration data.

## 33. What is a Secret?
A Secret stores sensitive data such as passwords or tokens.

## 34. How is a Secret different from a ConfigMap?
Secrets are intended for sensitive values and are handled differently from plain configuration.

## 35. What is a Volume?
A Volume is storage attached to a Pod for sharing data between containers or persisting data during Pod lifetime.

## 36. What is emptyDir?
emptyDir is a temporary volume that lives as long as the Pod exists.

## 37. What is hostPath?
hostPath mounts a file or directory from the node into a Pod.

## 38. What is a PersistentVolume?
A PersistentVolume is cluster storage provisioned for use by Pods.

## 39. What is a PersistentVolumeClaim?
A PVC is a request for storage by a user or application.

## 40. What is a StorageClass?
A StorageClass defines storage provisioning parameters and dynamic provisioning behavior.

## 41. What is RBAC?
RBAC controls who can perform which actions on which resources.

## 42. What is a Role?
A Role grants permissions within a Namespace.

## 43. What is a ClusterRole?
A ClusterRole grants permissions across the cluster.

## 44. What is a RoleBinding?
A RoleBinding attaches a Role to users, groups, or ServiceAccounts in a Namespace.

## 45. What is a ClusterRoleBinding?
A ClusterRoleBinding attaches a ClusterRole at cluster scope.

## 46. What is a ServiceAccount?
A ServiceAccount gives Pods an identity for API access.

## 47. What is a securityContext?
securityContext defines security settings for a Pod or container, such as user ID and privilege level.

## 48. Why use runAsNonRoot?
It helps prevent containers from running as root, improving security.

## 49. What is a liveness probe?
A liveness probe checks whether a container is alive and should be restarted if unhealthy.

## 50. What is a readiness probe?
A readiness probe checks whether a container is ready to receive traffic.

## 51. What is a startup probe?
A startup probe gives slow-starting containers extra time before liveness checks begin.

## 52. What is a taint?
A taint repels Pods from a node unless they tolerate it.

## 53. What is a toleration?
A toleration allows a Pod to be scheduled onto a tainted node.

## 54. What is nodeSelector?
nodeSelector places a Pod on a node that matches labels.

## 55. What is nodeAffinity?
nodeAffinity gives more flexible scheduling rules than nodeSelector.

## 56. What is podAffinity?
podAffinity tries to place Pods near other Pods with matching labels.

## 57. What is podAntiAffinity?
podAntiAffinity tries to keep matching Pods apart.

## 58. What is a PriorityClass?
A PriorityClass assigns scheduling priority to Pods.

## 59. What is HPA?
Horizontal Pod Autoscaler changes the number of Pod replicas based on metrics.

## 60. What is VPA?
Vertical Pod Autoscaler changes CPU and memory recommendations or requests.

## 61. What is Cluster Autoscaler?
Cluster Autoscaler adds or removes nodes when the cluster lacks capacity or has extra unused nodes.

## 62. What is Karpenter?
Karpenter is a node provisioning system that dynamically launches right-sized nodes for pending Pods.

## 63. What is a NetworkPolicy?
A NetworkPolicy controls traffic flow to and from Pods.

## 64. What happens without a NetworkPolicy?
Pods usually communicate freely unless the CNI plugin enforces policies.

## 65. What is DNS in Kubernetes?
DNS lets Pods resolve Services and other cluster names using a cluster DNS system.

## 66. What is CoreDNS?
CoreDNS is the default DNS server used in many Kubernetes clusters.

## 67. What is kube-proxy?
kube-proxy helps implement Service networking by routing traffic to Pod endpoints.

## 68. What is a CNI plugin?
A CNI plugin provides Pod networking for the cluster.

## 69. What is a sidecar container?
A sidecar is a helper container that runs alongside the main application container in the same Pod.

## 70. What is an init container?
An init container runs before app containers start and performs setup work.

## 71. What is a rolling update?
A rolling update gradually replaces old Pods with new ones.

## 72. What is a rollback?
A rollback returns a workload to a previous version after a bad release.

## 73. What is a canary deployment?
A canary deployment exposes a new version to a small part of traffic first.

## 74. What is a blue-green deployment?
Blue-green uses two environments and switches traffic from one to the other.

## 75. What is a PodDisruptionBudget?
A PDB limits how many Pods can be voluntarily disrupted at once.

## 76. What is a finalizer?
A finalizer blocks deletion until cleanup logic runs.

## 77. What is a Helm chart?
A Helm chart packages Kubernetes manifests for reusable deployment.

## 78. What is the benefit of Helm?
Helm makes packaging, versioning, and parameterizing manifests easier.

## 79. What is Prometheus used for?
Prometheus scrapes and stores metrics for monitoring and alerting.

## 80. What is Grafana used for?
Grafana visualizes metrics and dashboards.

## 81. What is a ServiceMonitor?
A ServiceMonitor tells Prometheus Operator how to discover and scrape a Service.

## 82. What is a PodMonitor?
A PodMonitor tells Prometheus Operator how to discover and scrape Pods directly.

## 83. What is a PrometheusRule?
A PrometheusRule defines recording and alerting rules.

## 84. What is an Ingress?
Ingress exposes HTTP and HTTPS routes into the cluster.

## 85. What is an Ingress Controller?
An Ingress Controller implements the Ingress resource and handles routing.

## 86. What is Gateway API?
Gateway API is a newer and more expressive networking API than Ingress.

## 87. What is Istio?
Istio is a service mesh that adds traffic management, security, and observability.

## 88. What is a service mesh?
A service mesh manages service-to-service communication using infrastructure components.

## 89. What is the difference between requests and limits?
Requests are guaranteed scheduling resources; limits are the maximum allowed.

## 90. What happens if a container exceeds its memory limit?
It is usually killed by the kernel or runtime and may restart.

## 91. What is CrashLoopBackOff?
It means a container keeps crashing and restarting with backoff delay.

## 92. What is ImagePullBackOff?
It means Kubernetes cannot pull the container image.

## 93. What does Pending mean for a Pod?
The Pod is waiting to be scheduled or to get required resources.

## 94. What is OOMKilled?
The container was killed because it exceeded memory usage.

## 95. How do you inspect a Pod?
Use kubectl describe pod and kubectl logs to inspect status and logs.

## 96. How do you inspect a Deployment rollout?
Use kubectl rollout status and kubectl describe deployment.

## 97. How do you check endpoints of a Service?
Use kubectl get endpoints or kubectl describe service.

## 98. How do you apply a manifest?
Use kubectl apply -f <file>.

## 99. How do you delete a resource?
Use kubectl delete -f <file> or kubectl delete <type> <name>.

## 100. What is the most important Kubernetes habit for interviews?
Understand the core objects, how they connect, and how to debug them with kubectl.
