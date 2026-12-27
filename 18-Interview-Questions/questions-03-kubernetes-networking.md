# Kubernetes Networking

## 201. What is a Service?
A Service exposes a stable network endpoint for a set of Pods.

## 202. Why do Pods need Services?
Pod IPs can change, so Services provide stable discovery and load balancing.

## 203. What is ClusterIP?
ClusterIP is the default Service type for internal cluster communication.

## 204. What is NodePort?
NodePort exposes a Service on a fixed port on every node.

## 205. What is LoadBalancer?
LoadBalancer exposes a Service through an external cloud load balancer.

## 206. What is ExternalName?
ExternalName maps a Service to an external DNS name using CNAME.

## 207. What is a headless Service?
A headless Service has no cluster IP and is used for direct Pod discovery.

## 208. When would you use a headless Service?
Use it for StatefulSets or when clients need individual Pod addresses.

## 209. What is service discovery in Kubernetes?
It is the process of finding Pods or Services by name inside the cluster.

## 210. How do Services find Pods?
Services use label selectors to route traffic to matching Pods.

## 211. What are Endpoints?
Endpoints are the actual IPs and ports backing a Service.

## 212. What are EndpointSlices?
EndpointSlices are a scalable replacement for large Endpoints objects.

## 213. Why are EndpointSlices useful?
They improve scalability and watch efficiency in large clusters.

## 214. What is kube-proxy?
kube-proxy maintains network rules that enable Service traffic routing.

## 215. How does kube-proxy route Service traffic?
It programs rules such as iptables or IPVS to forward traffic to Pods.

## 216. What is a CNI plugin?
A CNI plugin provides Pod networking for Kubernetes.

## 217. Why is CNI important?
Without CNI, Pods cannot get network connectivity inside the cluster.

## 218. What is CoreDNS?
CoreDNS is the DNS server used for name resolution in Kubernetes.

## 219. What does CoreDNS resolve?
It resolves Service names and Pod-related DNS records inside the cluster.

## 220. Why is DNS important in Kubernetes?
It lets applications discover Services by stable names.

## 221. What is an Ingress?
Ingress defines HTTP or HTTPS routing rules from outside the cluster to Services.

## 222. What is an Ingress Controller?
An Ingress Controller is the component that implements Ingress rules.

## 223. Why do you need an Ingress Controller?
Ingress objects alone do nothing until a controller watches and applies them.

## 224. What is the difference between Ingress and Service?
A Service exposes backend Pods; Ingress handles HTTP routing to Services.

## 225. When would you use Ingress instead of NodePort?
Use Ingress for host-based or path-based HTTP routing with one external entry point.

## 226. What is path-based routing in Ingress?
It routes requests to different Services based on the URL path.

## 227. What is host-based routing in Ingress?
It routes requests based on the requested hostname.

## 228. What is TLS termination in Ingress?
TLS termination means the Ingress Controller handles HTTPS certificates and encryption.

## 229. What is the Gateway API?
Gateway API is a newer networking API for advanced and extensible traffic management.

## 230. How is Gateway API different from Ingress?
Gateway API separates routing, gateways, and implementation more cleanly than Ingress.

## 231. What is a Gateway in Gateway API?
A Gateway represents where traffic enters the cluster.

## 232. What is an HTTPRoute?
An HTTPRoute defines HTTP routing rules in Gateway API.

## 233. What is a GatewayClass?
A GatewayClass defines the implementation used by a Gateway.

## 234. What is the purpose of Services behind an Ingress?
They provide the stable backend endpoints that Ingress routes to.

## 235. What is a NetworkPolicy?
A NetworkPolicy controls allowed Pod ingress and egress traffic.

## 236. Why are NetworkPolicies important?
They provide Pod-level network segmentation and security.

## 237. What happens if a cluster has no NetworkPolicy support?
The NetworkPolicy objects exist but do not enforce traffic rules.

## 238. What is ingress traffic in NetworkPolicy?
Ingress traffic is traffic coming into a Pod.

## 239. What is egress traffic in NetworkPolicy?
Egress traffic is traffic leaving a Pod.

## 240. What does podSelector do in a NetworkPolicy?
It chooses which Pods the policy applies to.

## 241. What does namespaceSelector do?
It selects Pods or namespaces based on namespace labels.

## 242. What does ipBlock do?
It allows or denies traffic by CIDR range.

## 243. What does except do in ipBlock?
It excludes specific CIDR ranges from an allowed block.

## 244. How do you allow traffic only from the same namespace?
Use a NetworkPolicy with namespace-based matching and no external sources.

## 245. How do you allow DNS egress with NetworkPolicy?
Allow UDP port 53 to the namespace where DNS runs, usually kube-system.

## 246. What is a Service port?
It is the port exposed by the Service.

## 247. What is targetPort?
It is the container port that receives traffic behind the Service.

## 248. What is port in an Ingress backend?
It refers to the Service port, not the Pod port.

## 249. What is a NodePort range?
It is the range of ports reserved for NodePort Services on cluster nodes.

## 250. What happens if a Service selector matches no Pods?
The Service has no endpoints and cannot route traffic.

## 251. What is session affinity in a Service?
It keeps traffic from a client going to the same Pod when enabled.

## 252. What is Service load balancing?
It distributes requests across matching backend Pods.

## 253. What is DNS search path behavior in Kubernetes?
It lets short names resolve within the Pod’s namespace and cluster domains.

## 254. What is the fully qualified domain name of a Service?
It usually follows service.namespace.svc.cluster.local.

## 255. What is a Pod IP?
It is the IP address assigned to a Pod inside the cluster network.

## 256. Can Pods communicate directly?
Yes, Pods can communicate directly if network policies allow it.

## 257. What is cross-namespace traffic?
It is traffic from Pods in one namespace to Pods in another namespace.

## 258. How do you control cross-namespace traffic?
Use NetworkPolicies with namespaceSelector or podSelector rules.

## 259. What is a multi-port Service?
It is a Service exposing more than one port.

## 260. What is a named Service port?
It is a port given a name so other resources can reference it clearly.

## 261. What is a NodePort drawback?
It exposes the Service on every node and can be less flexible for routing.

## 262. What is a LoadBalancer drawback?
It depends on cloud provider support and may cost more.

## 263. What is the difference between ClusterIP and NodePort?
ClusterIP is internal only; NodePort is reachable on node IPs.

## 264. What is the difference between NodePort and LoadBalancer?
LoadBalancer usually fronts NodePort with an external cloud load balancer.

## 265. What is HTTP ingress traffic?
It is web traffic entering the cluster through an Ingress or proxy.

## 266. What is the role of a reverse proxy in Kubernetes networking?
It forwards client traffic to backend Services or Pods.

## 267. What is an application gateway?
It is a traffic entry layer that routes requests to backend Services.

## 268. What is port forwarding used for?
It temporarily forwards local traffic to a Pod or Service for debugging.

## 269. Is kubectl port-forward meant for production?
No, it is mainly for development and troubleshooting.

## 270. What is hostPort?
hostPort binds a container port directly to a port on the node.

## 271. What is hostNetwork?
hostNetwork makes a Pod use the node’s network namespace.

## 272. Why is hostNetwork risky?
It can reduce isolation and increase port conflicts.

## 273. What is DNS policy in a Pod?
It defines how DNS resolution behaves for that Pod.

## 274. What does dnsPolicy: ClusterFirst mean?
It uses cluster DNS before falling back to external resolution.

## 275. What is a default deny network policy?
It blocks traffic unless another rule explicitly allows it.

## 276. What is allow-list networking?
It allows only explicitly permitted traffic.

## 277. What is the purpose of egress DNS rules?
They allow Pods to resolve names without opening all outbound traffic.

## 278. Why do NetworkPolicies use labels?
Labels let policies target groups of Pods and namespaces dynamically.

## 279. What is east-west traffic?
It is traffic between services or Pods inside the cluster.

## 280. What is north-south traffic?
It is traffic entering or leaving the cluster boundary.

## 281. What is a sidecar proxy in networking?
It is an extra container that intercepts or controls traffic for the main app.

## 282. Why are sidecar proxies used?
They can add routing, security, or observability without changing the app.

## 283. What is service mesh networking?
It adds a managed network layer for traffic control between services.

## 284. What is mTLS?
mTLS is mutual TLS, where both sides authenticate each other.

## 285. How does a service mesh affect networking?
It can enforce encryption, retries, routing, and telemetry.

## 286. What is a DNS policy for hostNetwork Pods?
It often needs special handling because host networking changes name resolution behavior.

## 287. What is an egress gateway?
It is a controlled exit point for outbound traffic in a mesh or policy design.

## 288. What is an ingress gateway?
It is a controlled entry point for inbound traffic.

## 289. Why is service discovery easier with Services?
Services hide changing Pod IPs behind a stable name.

## 290. What is a backend selector mismatch?
It happens when a Service or Ingress points to Pods with labels that do not match.

## 291. How do you troubleshoot Service connectivity?
Check selectors, endpoints, DNS, network policies, and Pod readiness.

## 292. How do you troubleshoot Ingress connectivity?
Check the controller, host rules, paths, backend Service, and TLS.

## 293. How do you troubleshoot DNS issues?
Check CoreDNS pods, Service endpoints, and Pod DNS settings.

## 294. How do you troubleshoot NetworkPolicy issues?
Check labels, namespace selectors, policy types, and ports.

## 295. What is a Kubernetes endpoint?
It is a Pod IP and port pair behind a Service.

## 296. What is traffic policy in Services?
It controls how traffic is distributed among backend Pods.

## 297. What is internal traffic?
It is traffic within the cluster boundary.

## 298. What is external traffic?
It is traffic coming from outside the cluster.

## 299. Why is network segmentation useful?
It limits blast radius and improves security.

## 300. What is the most common networking mistake in Kubernetes?
A selector or policy mismatch that leaves no endpoints or blocks traffic.
