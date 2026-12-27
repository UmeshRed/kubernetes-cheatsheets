# Kubernetes Workloads

## 101. What is the difference between Deployments and StatefulSets?
Deployments are for stateless apps with interchangeable Pods. StatefulSets are for stateful apps that need stable identities and ordered rollout.

## 102. What is the difference between a Deployment and a ReplicaSet?
A ReplicaSet keeps a fixed number of Pods running. A Deployment manages ReplicaSets and supports rollouts and rollbacks.

## 103. When would you use a DaemonSet?
Use a DaemonSet when you need one Pod per node, such as log collection, monitoring agents, or node-level networking tools.

## 104. When would you use a Job?
Use a Job for a task that should run to completion, such as batch processing, migrations, or one-time cleanup.

## 105. When would you use a CronJob?
Use a CronJob when a Job must run on a schedule, such as backups or periodic maintenance.

## 106. What is a rolling update?
A rolling update replaces old Pods gradually with new ones, reducing downtime during deployments.

## 107. What is rollout pause used for?
It pauses a Deployment rollout so you can inspect or manually control the transition.

## 108. What is rollout resume used for?
It continues a paused rollout and lets Kubernetes finish the update.

## 109. What is rollout undo used for?
It restores a Deployment to a previous revision.

## 110. What is maxSurge in a Deployment?
It defines how many extra Pods can be created above the desired number during an update.

## 111. What is maxUnavailable in a Deployment?
It defines how many Pods can be unavailable during a rollout.

## 112. What does revisionHistoryLimit control?
It limits how many old ReplicaSets a Deployment keeps for rollback.

## 113. What does replicas mean in a Deployment?
It defines how many Pod copies Kubernetes should keep running.

## 114. What does selector mean in a Deployment?
It tells the Deployment which Pods belong to it.

## 115. What does template mean in a Deployment?
It defines the Pod spec that the Deployment will create.

## 116. What is the role of labels in a Deployment?
Labels let the Deployment and other resources identify the correct Pods.

## 117. What is the role of annotations in a workload?
Annotations store extra metadata that tools and controllers can use.

## 118. Why do Deployments use ReplicaSets?
ReplicaSets provide the actual replica management for the Pods.

## 119. Why are StatefulSets ordered?
StatefulSets create, update, and delete Pods in a predictable order.

## 120. Why do StatefulSets need stable network identities?
Stateful applications often rely on persistent hostnames or consistent Pod names.

## 121. What is a headless Service used with StatefulSets?
It provides DNS records for each Pod instead of load balancing to a single virtual IP.

## 122. What is a volumeClaimTemplate in a StatefulSet?
It creates a separate PersistentVolumeClaim for each Pod.

## 123. What is pod management policy in StatefulSets?
It controls whether Pods are started in ordered or parallel fashion.

## 124. What is a sidecar container?
It is a helper container that runs alongside the main container in the same Pod.

## 125. What is an init container?
It runs before the main containers start and performs setup work.

## 126. Why use init containers?
They help prepare files, check dependencies, or wait for services before the app starts.

## 127. What is the difference between init containers and sidecars?
Init containers run first and exit; sidecars run alongside the main app container.

## 128. What is a multi-container Pod?
It is a Pod that runs more than one container sharing the same network and storage.

## 129. Why share containers inside a Pod?
Containers in the same Pod can communicate locally and share files efficiently.

## 130. What is a CrashLoopBackOff?
It means a container keeps failing and restarting with exponential backoff.

## 131. What is ImagePullBackOff?
It means Kubernetes could not pull the container image repeatedly.

## 132. What causes a Pod to stay Pending?
Common reasons include insufficient resources, scheduling constraints, or missing storage.

## 133. What is OOMKilled?
It means a container was killed because it used too much memory.

## 134. What is a Pod restart policy?
It tells Kubernetes when to restart containers in a Pod.

## 135. What is the default restart policy for a Pod?
The default is Always.

## 136. What is a Pod phase?
It is the high-level lifecycle state such as Pending, Running, Succeeded, Failed, or Unknown.

## 137. What is the difference between phase and condition?
Phase is a broad status; conditions give more detailed readiness and scheduling information.

## 138. What does kubectl describe pod show?
It shows detailed Pod status, events, containers, volumes, and reasons for failure.

## 139. What does kubectl logs show?
It prints the logs from a container.

## 140. What does kubectl exec do in troubleshooting?
It opens a shell or runs commands inside a running container.

## 141. How do you debug a Pod that never starts?
Check events, describe the Pod, inspect images, probes, resources, and scheduling constraints.

## 142. How do you debug a rollout failure?
Check Deployment status, ReplicaSets, Pod events, and container logs.

## 143. What is a readiness probe failure?
It means the container is running but not ready to receive traffic.

## 144. What is a liveness probe failure?
It means the container is considered unhealthy and is restarted.

## 145. What is a startup probe failure?
It means the application did not become healthy within the startup window.

## 146. Why use resource requests?
Requests help the scheduler choose a suitable node.

## 147. Why use resource limits?
Limits prevent a container from consuming too many resources.

## 148. What happens if a container exceeds CPU limits?
It is throttled and gets less CPU time.

## 149. What happens if a container exceeds memory limits?
It can be terminated by the kernel or runtime.

## 150. What is a PodDisruptionBudget?
It protects a minimum number of Pods from voluntary disruptions.

## 151. Why use a PodDisruptionBudget?
It helps keep applications available during maintenance or node drains.

## 152. What is node drain?
It evicts Pods from a node so the node can be maintained or removed.

## 153. What is a cordon?
It marks a node unschedulable for new Pods.

## 154. What is tainting a node?
It repels Pods unless they have matching tolerations.

## 155. What is a toleration?
It allows a Pod to be scheduled onto a tainted node.

## 156. What is node affinity?
It schedules Pods based on node labels and rules.

## 157. What is pod affinity?
It tries to place Pods near other Pods with matching labels.

## 158. What is pod anti-affinity?
It tries to keep Pods away from other Pods with matching labels.

## 159. What is topology spread?
It distributes Pods across failure domains like zones or nodes.

## 160. Why use topology spread?
It improves availability and avoids concentration on one node or zone.

## 161. What is a PriorityClass?
It defines the relative importance of Pods.

## 162. Why use a PriorityClass?
Higher priority Pods can be scheduled first during resource contention.

## 163. What is preemption?
Kubernetes can evict lower priority Pods to make room for higher priority ones.

## 164. What is a scheduler profile?
It customizes scheduling behavior for a cluster.

## 165. What is a custom scheduler?
It is a scheduler implementation with custom rules or plugins.

## 166. What is the difference between desired state and actual state?
Desired state is what you declare; actual state is what is currently running.

## 167. What does reconciliation mean?
It is the process of continuously aligning actual state with desired state.

## 168. What is self-healing in workloads?
Kubernetes replaces unhealthy or missing Pods automatically.

## 169. What is horizontal scaling?
It adds or removes Pods to handle load changes.

## 170. What is vertical scaling?
It changes the resources allocated to a Pod or container.

## 171. What is autoscaling at the workload level?
It adjusts replica count based on metrics such as CPU or custom signals.

## 172. What is cluster autoscaling?
It adds or removes nodes based on cluster demand.

## 173. What is Karpenter?
It is a node provisioning system that launches fit-for-purpose nodes quickly.

## 174. What is the difference between Karpenter and Cluster Autoscaler?
Karpenter provisions nodes more dynamically; Cluster Autoscaler works with predefined node groups.

## 175. What is a container image?
It is a packaged filesystem and metadata used to run a container.

## 176. What is an image tag?
It is a version label applied to a container image.

## 177. Why avoid using latest tags?
They are mutable and can make deployments less predictable.

## 178. What is image digest?
It is a content-based immutable identifier for an image.

## 179. What is image pull secret?
It lets Kubernetes pull images from private registries.

## 180. What is the default Service type for a Pod selector?
Services select Pods with labels and route traffic to them.

## 181. What is a headless Deployment setup?
It usually means using a Deployment with a headless Service for discovery.

## 182. What is the difference between Job backoffLimit and restartPolicy?
backoffLimit controls retries of the Job; restartPolicy controls container restarts.

## 183. What is completion in a Job?
It means the task finished successfully.

## 184. What is parallelism in a Job?
It controls how many Pods can run at the same time.

## 185. What is concurrencyPolicy in a CronJob?
It controls whether overlapping runs are allowed.

## 186. What is startingDeadlineSeconds in a CronJob?
It limits how late a missed scheduled run can still start.

## 187. What is suspend in a CronJob?
It temporarily stops the CronJob from creating new Jobs.

## 188. What is successfulJobsHistoryLimit?
It limits how many successful Job histories a CronJob keeps.

## 189. What is failedJobsHistoryLimit?
It limits how many failed Job histories a CronJob keeps.

## 190. What is a termination grace period?
It is the time given to a container to shut down gracefully before force kill.

## 191. What is preStop?
It is a lifecycle hook that runs before the container stops.

## 192. What is postStart?
It is a lifecycle hook that runs after the container starts.

## 193. What is a lifecycle hook useful for?
It helps with graceful shutdown and startup tasks.

## 194. What is a sidecar pattern used for?
It is used for logging, proxies, adapters, or auxiliary tasks.

## 195. What is the adapter pattern in Kubernetes?
It uses a sidecar to transform or expose data in a different format.

## 196. What is an ephemeral container?
It is a temporary debugging container added to a running Pod.

## 197. Why use ephemeral containers?
They help troubleshoot a live Pod without changing the workload spec.

## 198. What is a static Pod?
It is a Pod managed directly by the kubelet on a node.

## 199. Where are static Pods commonly used?
They are often used for control plane components.

## 200. What is the difference between a manifest and a running object?
A manifest is the desired configuration; the running object is the live cluster instance.
