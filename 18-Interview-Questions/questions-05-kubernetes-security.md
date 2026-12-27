# Kubernetes Security

## 401. What is Kubernetes security?
Kubernetes security is the set of practices that protect clusters, workloads, data, and access from unauthorized use or compromise.

## 402. Why is security important in Kubernetes?
Because a cluster often runs many workloads and shared infrastructure, so one weak point can affect the whole environment.

## 403. What is a ServiceAccount?
A ServiceAccount gives an identity to Pods so they can authenticate to the Kubernetes API or other systems.

## 404. What is RBAC?
RBAC controls what users, groups, and ServiceAccounts are allowed to do in the cluster.

## 405. What is the difference between Role and ClusterRole?
A Role applies within one namespace, while a ClusterRole can apply cluster-wide.

## 406. What is the difference between RoleBinding and ClusterRoleBinding?
A RoleBinding grants permissions in one namespace; a ClusterRoleBinding grants permissions across the cluster.

## 407. What is a Pod securityContext?
securityContext sets security-related settings such as user ID, group ID, filesystem permissions, and privilege level.

## 408. What is the difference between runAsUser and runAsNonRoot?
runAsUser sets the user ID to run as, while runAsNonRoot requires the container not to run as root.

## 409. What is a readOnlyRootFilesystem?
It makes the container root filesystem read-only, reducing the chance of unwanted modifications.

## 410. Why disable privileged containers?
Privileged containers can access more of the host and increase the blast radius of compromise.

## 411. What are Linux capabilities in Kubernetes?
They are fine-grained permissions for container processes, such as NET_ADMIN or SYS_TIME.

## 412. Why drop unnecessary capabilities?
It reduces the attack surface and limits what a compromised container can do.

## 413. What is a Secret?
A Secret stores sensitive data such as passwords, tokens, or keys.

## 414. Are Kubernetes Secrets fully encrypted by default?
Not always; clusters should use encryption at rest and strong access control for real protection.

## 415. What is pod security admission?
It is the built-in admission control mechanism that enforces Pod security standards.

## 416. What is the purpose of Pod Security Standards?
They provide policy levels like privileged, baseline, and restricted for Pod hardening.

## 417. What is the restricted policy level?
It is the most strict Pod Security Standard and disallows many risky settings.

## 418. What is a NetworkPolicy from a security perspective?
It limits which Pods can talk to other Pods or external endpoints.

## 419. Why is default deny useful?
It blocks all traffic unless explicitly allowed, which is a safer starting point.

## 420. What is image signing?
It is a way to verify that a container image was produced by a trusted source.

## 421. What is image scanning?
It checks container images for known vulnerabilities or risky packages.

## 422. Why should images use fixed tags?
Fixed tags or digests reduce the risk of unexpected image changes.

## 423. What is the danger of using latest tags?
latest can change unexpectedly and make deployments non-reproducible.

## 424. What is admission control?
It is the cluster layer that can validate or mutate requests before they are stored.

## 425. What is a validating admission webhook?
It checks whether a request should be allowed or rejected.

## 426. What is a mutating admission webhook?
It can modify a request before it is stored in the cluster.

## 427. What is a PodDisruptionBudget?
It limits how many Pods can be voluntarily disrupted at once.

## 428. Why is PodDisruptionBudget important for security or availability?
It helps keep critical applications running during maintenance or node drain events.

## 429. What is namespace isolation?
It separates resources and policies so teams or environments do not interfere with each other.

## 430. Why should you avoid running everything in the default namespace?
It makes access control and troubleshooting harder.

## 431. What is resource quota from a security perspective?
It limits how much a namespace can consume and prevents resource abuse.

## 432. What is LimitRange?
It sets default or maximum resource requests and limits for Pods in a namespace.

## 433. Why limit resource requests and limits?
It improves fairness and prevents one workload from overwhelming the cluster.

## 434. What is the danger of mounting hostPath?
It can expose host files and weaken isolation.

## 435. What is the danger of mounting Docker socket?
It can give a container nearly full control over the host.

## 436. What is a Pod Security Context fsGroup?
It sets group ownership for mounted volumes.

## 437. Why use non-root containers?
They reduce the damage a compromised container can do.

## 438. What is TLS in Kubernetes?
TLS encrypts network traffic and protects data in transit.

## 439. What is the purpose of certificate rotation?
It reduces risk by regularly renewing cluster certificates.

## 440. What is etcd security?
It includes protecting etcd access, encrypting data, and restricting who can read cluster state.

## 441. What is the danger of etcd compromise?
An attacker can potentially read or modify sensitive cluster state.

## 442. What is API server authentication?
It is the process of verifying who is making the request.

## 443. What is API server authorization?
It determines what an authenticated user is allowed to do.

## 444. What is API server audit logging?
It records who did what in the cluster for security and compliance.

## 445. What is a kubeconfig file?
It stores cluster connection details, credentials, and context information.

## 446. Why protect kubeconfig files?
They can grant access to the cluster if stolen.

## 447. What is the principle of least privilege?
It means giving only the minimum permissions required to do the job.

## 448. Why is least privilege important in Kubernetes?
It reduces damage if a credential or workload is compromised.

## 449. What is multi-tenancy in Kubernetes?
It is sharing a cluster safely between multiple teams or applications.

## 450. What is the biggest security mistake in many clusters?
Over-permissioned access combined with insecure workloads and weak network controls.

## 451. What is a security baseline?
It is the minimum set of required controls to keep the cluster reasonably safe.

## 452. Why should secrets not be stored in plain text YAML?
Because YAML files can be copied, logged, or committed to source control.

## 453. What is secret rotation?
It is the process of changing passwords or keys regularly.

## 454. Why is auditability important?
It helps track incidents, investigate issues, and meet compliance requirements.

## 455. What is an external secrets manager?
It is a tool that stores secrets outside Kubernetes and syncs them into the cluster.

## 456. What is supply chain security?
It is protecting the build, signing, and delivery path of container images and manifests.

## 457. Why use signed container images?
They help verify that the image really came from a trusted source.

## 458. What is network segmentation?
It is dividing traffic paths so not every workload can reach every other workload.

## 459. What is a common hardening step for Pods?
Run as non-root and drop unnecessary capabilities.

## 460. Why should containers use a minimal base image?
Smaller images usually have fewer packages and fewer vulnerabilities.

## 461. What is seccomp?
It restricts the system calls a container can make.

## 462. What is AppArmor?
It is a Linux security module that can confine container behavior.

## 463. What is SELinux?
It is a Linux security framework that enforces mandatory access control.

## 464. What is a Kubernetes threat model?
It is the analysis of possible attacks and how to reduce them.

## 465. What is runtime security?
It focuses on detecting and blocking malicious behavior while containers are running.

## 466. What is the difference between build-time and runtime security?
Build-time security checks images and code; runtime security protects the live workload.

## 467. Why are audit logs useful for incident response?
They show who accessed what, when, and from where.

## 468. What is a common cause of insecure clusters?
Leaving cluster-admin access too broad.

## 469. Why should namespaces have their own RBAC rules?
Because teams usually should not manage each other’s resources.

## 470. What is a privileged Pod?
It runs with elevated permissions and is generally unsafe unless absolutely required.

## 471. Why should privileged Pods be avoided?
They can break container isolation and increase host risk.

## 472. What is a sidecar security concern?
A sidecar can become an extra attack surface if not hardened.

## 473. What is secret exposure through logs?
It happens when sensitive values are accidentally printed into container logs.

## 474. Why should sensitive data not be passed as command-line arguments?
It can be visible in process listings and logs.

## 475. What is image pull secret security?
It is the protection of registry credentials used to fetch private images.

## 476. What is a common policy tool for security hardening?
OPA Gatekeeper or Kyverno.

## 477. Why use policy as code?
It makes security rules consistent, reviewable, and repeatable.

## 478. What is vulnerability remediation?
It is fixing or mitigating known security issues.

## 479. What is the difference between prevention and detection?
Prevention blocks bad actions; detection identifies them after or during the event.

## 480. Why is defense in depth important?
Because no single control is enough to protect a cluster.

## 481. What is a supply chain attack?
It is when an attacker compromises the build or distribution path of software.

## 482. Why is namespace-scoped access safer than cluster-wide access?
It limits damage if credentials are misused.

## 483. What is a common security rule for containers?
Do not run as root unless required.

## 484. What should you do with unused service accounts?
Disable or remove them if possible.

## 485. Why should cluster credentials be rotated?
To reduce the risk from leaked or old credentials.

## 486. What is a security benchmark?
It is a checklist of recommended hardening practices.

## 487. What is CIS Kubernetes Benchmark?
It is a widely used hardening guide for Kubernetes.

## 488. What is the goal of hardening?
To reduce attack surface and improve resilience.

## 489. What is a security exception?
It is an approved deviation from a standard rule when business needs require it.

## 490. Why should exceptions be documented?
So they can be reviewed, tracked, and removed later.

## 491. What is workload isolation?
It keeps applications separate so one workload cannot easily affect another.

## 492. What is identity in Kubernetes security?
It refers to users, service accounts, and workloads that authenticate to the cluster.

## 493. Why use short-lived credentials?
They reduce the impact if credentials are stolen.

## 494. What is the role of security review in deployment?
It catches bad settings before workloads go live.

## 495. Why is secret management often difficult?
Because secrets need to be secure, available, rotated, and auditable.

## 496. What is an insecure default setting?
A setting that is convenient but unsafe if left unchanged.

## 497. What is the best first step for a secure namespace?
Apply least privilege RBAC and default-deny network policies.

## 498. What is a common cluster-wide security control?
Admission policies that enforce safe Pod settings.

## 499. What is the final goal of Kubernetes security?
Protect the cluster, the workloads, and the data while still allowing teams to work efficiently.

## 500. What is the most important security habit?
Assume every permission, image, secret, and network path should be deliberately approved.
