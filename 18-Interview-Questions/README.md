# Kubernetes Interview Questions

## Core Concepts
1. What is the difference between a Pod and a Deployment?
2. What is the difference between a ReplicaSet and a Deployment?
3. Why do we need labels and selectors in Kubernetes?
4. What is the difference between a Namespace and a cluster-wide resource?
5. What happens if a Pod has no resource requests?

## Networking
6. What is the difference between ClusterIP, NodePort, and LoadBalancer?
7. What is a headless Service and when would you use it?
8. How does DNS work inside a Kubernetes cluster?
9. What is the purpose of a NetworkPolicy?
10. How do you allow traffic only from the same namespace?

## Configuration and Storage
11. What is the difference between a ConfigMap and a Secret?
12. How do you mount a ConfigMap into a Pod?
13. What is the difference between PV, PVC, and StorageClass?
14. What is the difference between emptyDir and hostPath?
15. What happens to data when a Pod using emptyDir is deleted?

## Scheduling and Autoscaling
16. What is the difference between nodeSelector and nodeAffinity?
17. What are taints and tolerations?
18. What is a PriorityClass?
19. What is the difference between HPA, VPA, and Cluster Autoscaler?
20. Why would a Pod stay in Pending state?

## Security and Access Control
21. What is the difference between Role and ClusterRole?
22. What is the difference between RoleBinding and ClusterRoleBinding?
23. Why do we use ServiceAccounts?
24. What is the purpose of securityContext?
25. How do Pod Security Standards help secure a cluster?

## Troubleshooting
26. What causes CrashLoopBackOff?
27. What causes ImagePullBackOff?
28. How do you debug a Pod that is not starting?
29. How do you check logs of a container in a Pod?
30. How do you describe a Deployment rollout failure?
