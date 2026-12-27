# Kubernetes Troubleshooting Questions (Q701-Q800)

## 701. What is the first thing to check when a Pod is failing?
**Answer:** Check Pod status, events, and logs.

## 702. What does Pending mean?
**Answer:** The Pod has not been scheduled onto a node yet.

## 703. What does ContainerCreating mean?
**Answer:** Kubernetes is still preparing the container, volumes, or image.

## 704. What does CrashLoopBackOff mean?
**Answer:** The container keeps crashing and restarting.

## 705. What does ImagePullBackOff mean?
**Answer:** Kubernetes cannot pull the container image.

## 706. What does ErrImagePull mean?
**Answer:** The image pull failed before retries started.

## 707. What does OOMKilled mean?
**Answer:** The container was killed because it used too much memory.

## 708. What does Completed mean for a Job Pod?
**Answer:** The container ran successfully and exited.

## 709. What does NotReady mean?
**Answer:** The Pod is running but is not ready to receive traffic.

## 710. What is the best command to debug a Pod?
**Answer:** kubectl describe pod and kubectl logs.

## 711. What information does kubectl describe show?
**Answer:** It shows configuration, events, and status details.

## 712. Why are events important?
**Answer:** They often explain scheduling, image pull, or volume problems.

## 713. What is a common cause of Pending Pods?
**Answer:** Insufficient resources or scheduling constraints.

## 714. What is a common cause of CrashLoopBackOff?
**Answer:** Application error, bad config, or missing dependency.

## 715. What is a common cause of ImagePullBackOff?
**Answer:** Wrong image name, bad tag, or registry access issue.

## 716. What is the purpose of liveness probes in troubleshooting?
**Answer:** They help detect and restart unhealthy containers.

## 717. What is the purpose of readiness probes in troubleshooting?
**Answer:** They prevent traffic from reaching unready containers.

## 718. What is the purpose of startup probes in troubleshooting?
**Answer:** They give slow-starting apps time before health checks begin.

## 719. Why use kubectl logs -f?
**Answer:** To watch logs live while debugging.

## 720. Why use kubectl exec?
**Answer:** To inspect the container from inside.

## 721. What is the use of kubectl top?
**Answer:** To check live CPU and memory usage.

## 722. What does kubectl get events help with?
**Answer:** It helps identify recent cluster or workload issues.

## 723. How do you debug DNS issues?
**Answer:** Check CoreDNS, service names, and DNS resolution from a test pod.

## 724. How do you debug Service routing issues?
**Answer:** Check selectors, endpoints, labels, and pod readiness.

## 725. How do you debug a volume mount issue?
**Answer:** Check PVC status, events, StorageClass, and node access.

## 726. How do you debug RBAC issues?
**Answer:** Use kubectl auth can-i and inspect roles and bindings.

## 727. What is kubectl auth can-i used for?
**Answer:** It checks whether a user or service account can perform an action.

## 728. What is a common cause of Forbidden errors?
**Answer:** Missing RBAC permissions.

## 729. What is a common cause of FailedScheduling?
**Answer:** The scheduler cannot place the Pod on any node.

## 730. What is a node pressure issue?
**Answer:** The node is under CPU, memory, disk, or PID pressure.

## 731. What is a taint-related scheduling problem?
**Answer:** The Pod does not tolerate the node’s taint.

## 732. What is a label mismatch problem?
**Answer:** A selector does not match the expected labels.

## 733. What is a broken rollout?
**Answer:** A Deployment update that does not complete successfully.

## 734. How do you inspect a rollout?
**Answer:** Use kubectl rollout status and kubectl describe deployment.

## 735. How do you undo a bad rollout?
**Answer:** Use kubectl rollout undo.

## 736. What is a common cause of rollout failure?
**Answer:** Readiness probe failures, bad images, or configuration errors.

## 737. What is a common cause of node NotReady?
**Answer:** Kubelet, networking, disk, or control plane connectivity problems.

## 738. What is a common control plane issue?
**Answer:** API server, etcd, or controller components may be unhealthy.

## 739. Why inspect pod events before restarting it?
**Answer:** The events may show the true root cause.

## 740. What is the use of a debug pod?
**Answer:** It gives you a safe place to test networking or commands.

## 741. Why test from another pod?
**Answer:** It verifies cluster networking, DNS, and service reachability.

## 742. What is a common cause of service not reachable?
**Answer:** No endpoints, wrong selector, or failing pods.

## 743. What is a common cause of no endpoints?
**Answer:** Pod labels do not match the Service selector or pods are not ready.

## 744. What is a common cause of failing readiness probe?
**Answer:** Wrong path, wrong port, or the app is not ready yet.

## 745. What is a common cause of failing liveness probe?
**Answer:** The probe is too strict or the application is unhealthy.

## 746. What is a common cause of CPU throttling?
**Answer:** The container hits its CPU limit.

## 747. What is a common cause of memory eviction?
**Answer:** The node is under memory pressure.

## 748. Why inspect container last state?
**Answer:** It shows previous exit codes and restart reasons.

## 749. What is an exit code?
**Answer:** It is the code returned when a container exits.

## 750. What does exit code 1 usually mean?
**Answer:** A general application error.

## 751. What does exit code 137 usually mean?
**Answer:** The process was killed, often due to OOM or SIGKILL.

## 752. What does exit code 143 usually mean?
**Answer:** The process received SIGTERM and exited gracefully.

## 753. What is the meaning of restart count?
**Answer:** It shows how many times the container restarted.

## 754. How do you debug a missing config map issue?
**Answer:** Check the name, namespace, and mount or env reference.

## 755. How do you debug a missing secret issue?
**Answer:** Check the secret name, namespace, and RBAC access.

## 756. How do you debug a bad image tag?
**Answer:** Verify the image name, tag, and registry path.

## 757. How do you debug a service account token issue?
**Answer:** Check service account settings and RBAC permissions.

## 758. What is a common ingress problem?
**Answer:** Wrong host, path rule, backend service, or controller issue.

## 759. How do you debug ingress problems?
**Answer:** Check ingress rules, controller logs, service, and endpoints.

## 760. What is a common network policy problem?
**Answer:** Traffic is blocked because no allow rule matches.

## 761. How do you debug network policy issues?
**Answer:** Check pod selectors, namespace selectors, ports, and policy types.

## 762. What is a common scheduling resource issue?
**Answer:** The Pod requests more resources than the node can provide.

## 763. What is a common PVC issue?
**Answer:** The claim is not bound to a volume.

## 764. How do you debug PVC issues?
**Answer:** Check StorageClass, access mode, size, and provisioning events.

## 765. What is a common StatefulSet issue?
**Answer:** Ordered startup or volume attachment may block progress.

## 766. What is a common DaemonSet issue?
**Answer:** Taints, node selectors, or resource constraints may prevent scheduling.

## 767. What is a common Job issue?
**Answer:** The task exits with an error or never completes.

## 768. What is a common CronJob issue?
**Answer:** The schedule is wrong or the Job template fails.

## 769. What is a common HPA issue?
**Answer:** The metrics are missing or the target is misconfigured.

## 770. What is a common VPA issue?
**Answer:** VPA recommendations may not be applied as expected.

## 771. What is a common Cluster Autoscaler issue?
**Answer:** Node groups cannot scale or pod requirements do not fit available nodes.

## 772. What is a common Karpenter issue?
**Answer:** Provisioner rules, subnet tags, or IAM permissions may be wrong.

## 773. What is a common Prometheus target problem?
**Answer:** The scrape target is DOWN or unreachable.

## 774. What is a common Grafana problem?
**Answer:** The datasource or query is wrong.

## 775. What is a common alert problem?
**Answer:** The rule is too sensitive or incorrectly written.

## 776. Why use canary debugging?
**Answer:** It limits risk while testing a new version.

## 777. Why use blue-green debugging?
**Answer:** It keeps the old version ready while the new version is tested.

## 778. What is a common config rollout issue?
**Answer:** Pods are not restarted after a ConfigMap or Secret change.

## 779. What is a common resource quota issue?
**Answer:** The namespace has reached its CPU, memory, or object limit.

## 780. What is a common limit range issue?
**Answer:** Default limits may be too small or too large.

## 781. What is a common namespace issue?
**Answer:** The resource exists in the wrong namespace.

## 782. What is a common service discovery issue?
**Answer:** DNS name or Service name is incorrect.

## 783. What is a common multi-container pod issue?
**Answer:** One sidecar or helper container is unhealthy.

## 784. What is a common init container issue?
**Answer:** The init container is failing, so the pod never starts.

## 785. What is a common hostPath issue?
**Answer:** The path does not exist or the mount is unsafe.

## 786. What is a common emptyDir issue?
**Answer:** Data disappears when the pod is rescheduled.

## 787. What is a common Secret mount issue?
**Answer:** The secret is missing or the key is wrong.

## 788. What is a common ConfigMap mount issue?
**Answer:** The config data key or file path is wrong.

## 789. What is a common API server issue?
**Answer:** Requests may fail if the control plane is unhealthy.

## 790. What is a common etcd issue?
**Answer:** Cluster state may become unavailable or slow.

## 791. What is a common kubelet issue?
**Answer:** Pods may stop reporting status or containers may fail to start.

## 792. What is a common CNI issue?
**Answer:** Pods may not get networking or cannot reach other pods.

## 793. What is a common CoreDNS issue?
**Answer:** DNS resolution fails or is slow.

## 794. What is a common node disk issue?
**Answer:** Disk pressure may prevent scheduling or cause evictions.

## 795. What is a common node memory issue?
**Answer:** Memory pressure can evict pods or kill containers.

## 796. What is a common node CPU issue?
**Answer:** High CPU can cause latency, throttling, or slow scheduling.

## 797. What is the first step in root cause analysis?
**Answer:** Reproduce the issue and gather events, logs, and metrics.

## 798. What should you collect during incident debugging?
**Answer:** Pod status, events, logs, metrics, and recent changes.

## 799. What is the goal of troubleshooting?
**Answer:** To find the root cause and restore service safely.

## 800. What is the best mindset for troubleshooting?
**Answer:** Check symptoms, narrow scope, verify assumptions, and test one change at a time.
