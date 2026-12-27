# Kubernetes Foundations

## 01. What is Kubernetes?
Kubernetes is an open-source container orchestration platform that automates deployment, scaling, and management of containerized applications.

## 02. Why was Kubernetes created?
It was created to solve the operational complexity of running containers at scale across many machines.

## 03. What problems does Kubernetes solve?
It helps with scheduling, self-healing, service discovery, scaling, rolling updates, and resource management.

## 04. What is a Kubernetes cluster?
A Kubernetes cluster is a set of machines that run containerized applications under one control plane.

## 05. What are the two main node types in a cluster?
The two main types are control plane nodes and worker nodes.

## 06. What does the control plane do?
It manages the cluster state, schedules workloads, stores configuration, and exposes the API.

## 07. What does a worker node do?
It runs the application Pods assigned by the scheduler.

## 08. What is etcd?
etcd is the distributed key-value store that keeps the cluster state.

## 09. What is the kube-apiserver?
The kube-apiserver is the front door of the cluster and handles all API requests.

## 10. What is the kube-scheduler?
It decides which worker node should run a newly created Pod.

## 11. What is the kube-controller-manager?
It runs controllers that continuously reconcile the desired and actual cluster state.

## 12. What is the cloud-controller-manager?
It integrates Kubernetes with cloud provider features such as load balancers and node management.

## 13. What is a Pod?
A Pod is the smallest deployable unit in Kubernetes and usually contains one application container.

## 14. Can a Pod contain multiple containers?
Yes, if the containers are tightly coupled and need to share the same network and storage.

## 15. What do containers in the same Pod share?
They share the same network namespace, IP address, and mounted volumes.

## 16. What is a Deployment?
A Deployment manages stateless application Pods and provides rolling updates and rollbacks.

## 17. What is a ReplicaSet?
A ReplicaSet ensures that the desired number of Pod replicas are running.

## 18. What is the relationship between Deployment and ReplicaSet?
A Deployment creates and manages ReplicaSets during rollout.

## 19. What is the difference between desired and current replicas?
Desired replicas are the target count; current replicas are the number actually running.

## 20. What is a StatefulSet?
A StatefulSet manages stateful applications that need stable identities and persistent storage.

## 21. What is a DaemonSet?
A DaemonSet ensures one Pod runs on each node, or on selected nodes.

## 22. What is a Job?
A Job runs a task to completion and ensures the Pod finishes successfully.

## 23. What is a CronJob?
A CronJob runs Jobs on a scheduled time pattern.

## 24. What is a Namespace?
A Namespace provides logical isolation inside a Kubernetes cluster.

## 25. Why use Namespaces?
They help divide cluster resources between teams, environments, or applications.

## 26. What is a Service?
A Service exposes a stable network endpoint for a set of Pods.

## 27. Why do Pods need Services?
Pod IPs can change, so Services provide stable discovery and load balancing.

## 28. What is ClusterIP?
It is the default Service type used for internal communication inside the cluster.

## 29. What is NodePort?
It exposes a Service on a static port on every node.

## 30. What is LoadBalancer?
It exposes a Service through an external cloud load balancer.

## 31. What is a label?
A label is a key-value pair attached to Kubernetes objects for identification and grouping.

## 32. What is a selector?
A selector matches objects based on labels.

## 33. Why are labels important?
They let Services, Deployments, and policies target the right objects.

## 34. What are annotations?
Annotations store non-identifying metadata such as notes or tool-specific details.

## 35. What is the difference between labels and annotations?
Labels are for selection; annotations are for extra metadata.

## 36. What is a label selector used for in Services?
It chooses which Pods a Service should route traffic to.

## 37. What is a label selector used for in Deployments?
It tells the Deployment which Pods belong to it.

## 38. What happens if a Deployment selector and Pod labels do not match?
The Deployment cannot manage the Pods correctly.

## 39. What is the difference between a Namespace and a label?
A Namespace is a cluster object for isolation; a label is metadata on objects.

## 40. What is a kubectl command?
It is a command-line instruction used to manage Kubernetes resources.

## 41. What does kubectl get do?
It lists resources such as Pods, Services, Deployments, and Nodes.

## 42. What does kubectl describe do?
It shows detailed information about a resource, including events.

## 43. What does kubectl apply do?
It creates or updates resources declaratively from a manifest.

## 44. What does kubectl delete do?
It removes a resource from the cluster.

## 45. What does kubectl logs do?
It shows the logs of a container in a Pod.

## 46. What does kubectl exec do?
It runs a command inside a running container.

## 47. What does kubectl port-forward do?
It forwards local traffic to a Pod or Service for temporary debugging.

## 48. What does kubectl rollout status do?
It checks whether a rollout is progressing successfully.

## 49. What does kubectl rollout undo do?
It rolls a Deployment back to a previous version.

## 50. What is declarative configuration?
It means describing the desired state in YAML and letting Kubernetes reconcile it.

## 51. What is imperative configuration?
It means telling Kubernetes exactly what action to perform right now.

## 52. What is the benefit of declarative manifests?
They are easier to version, review, and repeat consistently.

## 53. What is YAML used for in Kubernetes?
YAML defines resource manifests such as Pods, Services, and Deployments.

## 54. What is the API version in a manifest?
It identifies which Kubernetes API group and version the object uses.

## 55. What is kind in a manifest?
It specifies the type of Kubernetes object, such as Pod or Service.

## 56. What is metadata in a manifest?
It holds identifying data such as name, namespace, labels, and annotations.

## 57. What is spec in a manifest?
It describes the desired state of the object.

## 58. What is status in a Kubernetes object?
It reflects the current observed state of the object.

## 59. What is self-healing in Kubernetes?
Kubernetes restarts or replaces unhealthy Pods automatically.

## 60. What is rolling update?
It is a strategy for updating application versions gradually with minimal downtime.

## 61. What is rollback?
It is the process of returning to a previous stable version.

## 62. What is resource request?
It is the minimum CPU or memory a container asks for.

## 63. What is resource limit?
It is the maximum CPU or memory a container can use.

## 64. Why are resource requests important?
They help the scheduler place Pods on nodes with enough capacity.

## 65. Why are resource limits important?
They help prevent one container from consuming too many resources.

## 66. What happens if a container exceeds its memory limit?
It can be killed by the kernel or runtime.

## 67. What happens if a container exceeds its CPU limit?
It is throttled and gets less CPU time.

## 68. What is a node?
A node is a machine that runs Pods in the Kubernetes cluster.

## 69. What is a cluster IP address?
It is an internal virtual IP assigned to a Service.

## 70. What is DNS in Kubernetes?
It provides service and pod name resolution inside the cluster.

## 71. What is CoreDNS?
CoreDNS is the DNS server typically used inside Kubernetes clusters.

## 72. What is kube-proxy?
It maintains network rules that enable Service routing to Pods.

## 73. What is CNI?
CNI is the Container Network Interface used to implement Pod networking.

## 74. What is container runtime?
It is the software that runs containers on a node.

## 75. What is containerd?
containerd is a common container runtime used by Kubernetes nodes.

## 76. What is an imagePullPolicy?
It controls when Kubernetes pulls a container image.

## 77. What is a readiness probe?
It checks whether a container is ready to receive traffic.

## 78. What is a liveness probe?
It checks whether a container is still healthy.

## 79. What is a startup probe?
It gives slow-starting containers more time before health checks begin.

## 80. Why are probes useful?
They help Kubernetes detect failure and route traffic safely.

## 81. What is a ConfigMap?
A ConfigMap stores non-sensitive configuration data.

## 82. What is a Secret?
A Secret stores sensitive data such as passwords or tokens.

## 83. How do you mount a ConfigMap?
You can mount it as files or inject it as environment variables.

## 84. How do you use a Secret?
You can mount it as files or inject it as environment variables.

## 85. What is a PersistentVolume?
A PersistentVolume is cluster storage provisioned for workloads.

## 86. What is a PersistentVolumeClaim?
A PersistentVolumeClaim is a request for storage from a Pod.

## 87. What is a StorageClass?
It defines how storage is dynamically provisioned.

## 88. What is emptyDir?
emptyDir is temporary storage that exists for the lifetime of a Pod.

## 89. What is hostPath?
hostPath mounts a file or directory from the node into the Pod.

## 90. What is the danger of hostPath?
It can create security and portability issues.

## 91. What is a ServiceAccount?
It represents an identity for processes running in Pods.

## 92. What is RBAC?
RBAC controls who can do what in the cluster.

## 93. What is a Role?
A Role grants permissions within a single Namespace.

## 94. What is a ClusterRole?
A ClusterRole grants permissions at cluster scope.

## 95. What is a RoleBinding?
It grants a Role to a user, group, or ServiceAccount in a Namespace.

## 96. What is a ClusterRoleBinding?
It grants a ClusterRole at cluster scope.

## 97. What is a NetworkPolicy?
It defines traffic rules for Pods.

## 98. What is the purpose of a NetworkPolicy?
It restricts and controls Pod communication.

## 99. What is ingress traffic?
Ingress traffic is incoming traffic to a Pod.

## 100. What is egress traffic?
Egress traffic is outgoing traffic from a Pod.
