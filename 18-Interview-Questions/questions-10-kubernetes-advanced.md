# Kubernetes Advanced Questions (Q901-Q1000)

## 901. What is the API server responsible for?
**Answer:** It is the central control point that exposes the Kubernetes API.

## 902. What is the scheduler responsible for?
**Answer:** It assigns pods to nodes.

## 903. What is the controller manager responsible for?
**Answer:** It runs controllers that reconcile desired and actual state.

## 904. What is etcd responsible for?
**Answer:** It stores cluster state and configuration.

## 905. What is the kubelet responsible for?
**Answer:** It ensures containers on a node are running as expected.

## 906. What is kube-proxy responsible for?
**Answer:** It handles Service networking and traffic forwarding.

## 907. What is the difference between desired state and actual state?
**Answer:** Desired state is what you want; actual state is what currently exists.

## 908. What is reconciliation?
**Answer:** It is the process of making actual state match desired state.

## 909. What is eventual consistency in Kubernetes?
**Answer:** The system converges to the desired state over time.

## 910. What is a control loop?
**Answer:** It is a process that repeatedly checks and corrects state.

## 911. What is the scheduler queue?
**Answer:** It is the set of pods waiting to be assigned to nodes.

## 912. What is scheduling latency?
**Answer:** It is the time between pod creation and assignment to a node.

## 913. What is preemption in scheduling?
**Answer:** It evicts lower-priority pods to make room for higher-priority ones.

## 914. What is a priority class?
**Answer:** It defines pod priority in scheduling and preemption.

## 915. What is topology spread?
**Answer:** It spreads pods across zones or nodes for resilience.

## 916. What is affinity?
**Answer:** It is a rule that prefers or requires placement with matching nodes or pods.

## 917. What is anti-affinity?
**Answer:** It avoids placing certain pods together.

## 918. What is node affinity?
**Answer:** It schedules pods based on node labels.

## 919. What is pod affinity?
**Answer:** It schedules pods near other pods with matching labels.

## 920. What is pod anti-affinity used for?
**Answer:** It improves availability by separating replicas.

## 921. What is a taint?
**Answer:** It marks a node so only tolerated pods can run there.

## 922. What is a toleration?
**Answer:** It allows a pod to run on a tainted node.

## 923. What is a common taint use case?
**Answer:** Keeping system or special nodes reserved for specific workloads.

## 924. What is a daemon workload pattern?
**Answer:** One pod per node, often used for logging or monitoring agents.

## 925. What is a stateful workload pattern?
**Answer:** A workload needing stable identity and persistent storage.

## 926. What is a stateless workload pattern?
**Answer:** A workload where pods are interchangeable.

## 927. What is a sidecar container pattern?
**Answer:** A helper container that runs alongside the main app container.

## 928. What is an init container pattern?
**Answer:** A container that runs before the main app starts.

## 929. Why use init containers?
**Answer:** To prepare config, wait for dependencies, or initialize data.

## 930. Why use sidecars?
**Answer:** To add logging, proxying, or helper functionality.

## 931. What is a multi-container pod?
**Answer:** A pod containing multiple tightly coupled containers.

## 932. What do containers in the same pod share?
**Answer:** Network namespace, IP, and volumes.

## 933. What is a headless service for stateful apps?
**Answer:** It gives direct DNS entries for each pod without load balancing.

## 934. What is a StatefulSet identity?
**Answer:** Stable pod names and stable network identity.

## 935. What is a volume claim template?
**Answer:** It creates persistent storage for StatefulSet replicas.

## 936. What is ordered rollout in StatefulSets?
**Answer:** Pods are created, updated, and deleted in sequence.

## 937. What is an admission controller?
**Answer:** A plugin that intercepts requests before objects are persisted.

## 938. What is a validating admission controller?
**Answer:** It checks whether a request should be allowed.

## 939. What is a mutating admission controller?
**Answer:** It modifies requests before they are saved.

## 940. What is policy enforcement?
**Answer:** It ensures workloads follow rules before they are accepted.

## 941. What is Pod Security Admission?
**Answer:** It enforces pod security standards at namespace level.

## 942. What are Pod Security Standards?
**Answer:** Baseline, restricted, and privileged security profiles.

## 943. What is baseline security?
**Answer:** A moderate set of controls for general workloads.

## 944. What is restricted security?
**Answer:** A stricter set of controls for hardened workloads.

## 945. What is privileged security?
**Answer:** It allows the most permissive pod capabilities.

## 946. What is least privilege?
**Answer:** Giving only the minimum permissions needed.

## 947. What is container hardening?
**Answer:** Reducing attack surface by limiting privileges and capabilities.

## 948. What is a read-only root filesystem?
**Answer:** A filesystem that cannot be modified by the container.

## 949. What is a dropped capability?
**Answer:** It is a Linux capability removed from the container.

## 950. What is a seccomp profile?
**Answer:** It restricts Linux system calls available to a container.

## 951. What is AppArmor?
**Answer:** It is a Linux security module that restricts application behavior.

## 952. What is SELinux?
**Answer:** It is a Linux access control system for enforcing security policies.

## 953. What is image signing?
**Answer:** It verifies that a container image came from a trusted source.

## 954. What is supply chain security?
**Answer:** It protects code, images, dependencies, and build pipelines.

## 955. What is GitOps?
**Answer:** A workflow where Git is the source of truth for deployments.

## 956. What is reconciliation in GitOps?
**Answer:** The cluster continually matches live state to Git state.

## 957. What is drift detection in GitOps?
**Answer:** It finds differences between Git and the running cluster.

## 958. What is a progressive controller?
**Answer:** It manages gradual delivery of changes to users.

## 959. What is service mesh?
**Answer:** A layer that manages service-to-service traffic, security, and telemetry.

## 960. What is mTLS?
**Answer:** Mutual TLS, where both client and server authenticate each other.

## 961. What is traffic shaping?
**Answer:** It controls how traffic is routed or weighted across versions.

## 962. What is request routing?
**Answer:** It sends traffic to specific services or versions based on rules.

## 963. What is a canary analysis?
**Answer:** It evaluates metrics to decide whether a canary can continue.

## 964. What is a rollback signal?
**Answer:** A metric or health check that indicates a release should be stopped.

## 965. What is infrastructure as code?
**Answer:** Managing infrastructure through version-controlled code and manifests.

## 966. What is a custom resource definition?
**Answer:** It adds new object types to Kubernetes.

## 967. What is an operator?
**Answer:** A controller that manages complex applications using Kubernetes APIs.

## 968. What is the reconciliation model of an operator?
**Answer:** It continuously drives the system toward the desired state.

## 969. What is API extensibility?
**Answer:** Kubernetes can be extended with CRDs and aggregated APIs.

## 970. What is a finalizer?
**Answer:** It blocks deletion until cleanup logic completes.

## 971. What is garbage collection in Kubernetes?
**Answer:** It removes dependent resources when owners are deleted.

## 972. What is owner reference?
**Answer:** It links dependent objects to the resource that manages them.

## 973. What is a replica failure domain?
**Answer:** The set of components that may fail together.

## 974. What is a control plane failure domain?
**Answer:** The part of the system affected if control plane components fail.

## 975. What is a worker node failure domain?
**Answer:** The impact area when a node or its workloads fail.

## 976. What is a multi-cluster strategy?
**Answer:** Running workloads across multiple Kubernetes clusters.

## 977. Why use multiple clusters?
**Answer:** For isolation, compliance, geography, or resilience.

## 978. What is cluster federation?
**Answer:** Managing multiple clusters as part of a broader system.

## 979. What is service discovery across clusters?
**Answer:** Finding and communicating with services in different clusters.

## 980. What is a platform engineering use case?
**Answer:** Providing reusable internal tools and golden paths for teams.

## 981. What is a golden path?
**Answer:** A recommended, supported way to build and deploy services.

## 982. What is a developer platform?
**Answer:** A set of tools and standards that simplifies application delivery.

## 983. What is Kubernetes as a substrate?
**Answer:** Using Kubernetes as a base platform for internal services and tooling.

## 984. What is a cluster bootstrap?
**Answer:** The process of initializing the first control plane and nodes.

## 985. What is node bootstrap?
**Answer:** The process of preparing a node to join the cluster.

## 986. What is a bootstrap token?
**Answer:** A token used during node or cluster joining.

## 987. What is kubeadm?
**Answer:** A tool for bootstrapping Kubernetes clusters.

## 988. What is the purpose of manifests in operations?
**Answer:** They define cluster objects in a repeatable way.

## 989. What is the purpose of annotations in advanced workflows?
**Answer:** They store metadata used by controllers or tools.

## 990. What is a dynamic admission policy?
**Answer:** A policy that evaluates requests at admission time.

## 991. What is API server audit logging?
**Answer:** It records API requests for security and troubleshooting.

## 992. Why use audit logs?
**Answer:** They help investigate who did what and when.

## 993. What is a cluster backup strategy?
**Answer:** A plan to restore state, data, and configuration after failure.

## 994. What is a failover plan?
**Answer:** A process for switching to another healthy system after failure.

## 995. What is operational excellence in Kubernetes?
**Answer:** Running clusters with reliability, automation, observability, and safe change practices.

## 996. What is technical debt in Kubernetes operations?
**Answer:** Accumulated shortcuts that make the platform harder to manage.

## 997. What is a platform capability?
**Answer:** A reusable feature like deployment automation, monitoring, or policy control.

## 998. What is the hardest part of operating Kubernetes?
**Answer:** Managing complexity while keeping applications reliable and secure.

## 999. What is the best way to learn Kubernetes deeply?
**Answer:** Build, break, observe, and troubleshoot real clusters repeatedly.

## 1000. What is the final goal of Kubernetes in production?
**Answer:** To run applications reliably, securely, and efficiently at scale.
