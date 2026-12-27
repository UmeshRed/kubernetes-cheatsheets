# Kubernetes Autoscaling Questions (Q601-Q700)

## 601. What is autoscaling in Kubernetes?
**Answer:** Autoscaling adjusts pod or node capacity based on demand.

## 602. What is Horizontal Pod Autoscaler?
**Answer:** HPA changes the number of pod replicas based on metrics.

## 603. What metrics can HPA use?
**Answer:** CPU, memory, and custom or external metrics.

## 604. What is Vertical Pod Autoscaler?
**Answer:** VPA changes pod resource requests and limits.

## 605. What is Cluster Autoscaler?
**Answer:** It adds or removes nodes when pods cannot be scheduled or nodes are underused.

## 606. What is Karpenter?
**Answer:** Karpenter is a modern node provisioning tool that launches right-sized nodes quickly.

## 607. Why use HPA?
**Answer:** To handle workload spikes by increasing pod count.

## 608. Why use VPA?
**Answer:** To right-size pod resources over time.

## 609. Why use Cluster Autoscaler?
**Answer:** To expand cluster capacity when pods are pending due to lack of node resources.

## 610. Why use Karpenter?
**Answer:** To provision nodes faster and more flexibly than traditional autoscaling groups.

## 611. What does targetCPUUtilizationPercentage mean?
**Answer:** It is the CPU utilization threshold that triggers scaling.

## 612. What happens if HPA cannot get metrics?
**Answer:** It may stop scaling correctly or use the last known data.

## 613. What is the metrics-server role in autoscaling?
**Answer:** It provides resource metrics for HPA and kubectl top.

## 614. What happens if metrics-server is missing?
**Answer:** HPA cannot scale based on resource metrics.

## 615. What is scaleTargetRef in HPA?
**Answer:** It points HPA to the workload it should scale.

## 616. What is minReplicas in HPA?
**Answer:** It is the minimum number of replicas HPA can keep.

## 617. What is maxReplicas in HPA?
**Answer:** It is the maximum number of replicas HPA can set.

## 618. What is a scale-up event?
**Answer:** It is when autoscaling adds replicas or nodes.

## 619. What is a scale-down event?
**Answer:** It is when autoscaling reduces replicas or nodes.

## 620. What is stabilization in HPA?
**Answer:** It prevents rapid scale changes by smoothing decisions.

## 621. What is a scaling policy?
**Answer:** It defines how quickly scaling may happen.

## 622. What causes frequent HPA oscillation?
**Answer:** Unstable metrics or overly aggressive scaling settings.

## 623. Why can HPA be bad for stateful apps?
**Answer:** Stateful apps may need stable identity and storage.

## 624. When should VPA not be used with HPA on the same metric?
**Answer:** They can conflict if both try to control CPU-based scaling.

## 625. What is VPA recommendation mode?
**Answer:** VPA suggests resource requests without applying them automatically.

## 626. What is VPA update mode?
**Answer:** It controls whether VPA can update pods automatically.

## 627. What is a pending pod?
**Answer:** A pod that has not yet been scheduled onto a node.

## 628. Why do pods stay pending?
**Answer:** There may be insufficient resources, taints, or scheduling constraints.

## 629. How does Cluster Autoscaler react to pending pods?
**Answer:** It adds nodes if the pods cannot be scheduled for capacity reasons.

## 630. What are underutilized nodes?
**Answer:** Nodes with low pod density or wasted capacity.

## 631. What is consolidation in Karpenter?
**Answer:** It removes underutilized nodes and repacks pods onto fewer nodes.

## 632. What is capacity type in Karpenter?
**Answer:** It defines whether nodes are on-demand or spot.

## 633. What is a provisioner in Karpenter?
**Answer:** It defines rules for launching and managing nodes.

## 634. What is a node template in Karpenter?
**Answer:** It describes the characteristics of nodes Karpenter should create.

## 635. What is expander strategy in Cluster Autoscaler?
**Answer:** It decides how the autoscaler picks node groups to scale.

## 636. What is least-waste expander?
**Answer:** It selects the node group that leaves the least unused capacity.

## 637. What is balance-similar-node-groups?
**Answer:** It spreads scaling across similar node groups for availability.

## 638. What is scale from zero?
**Answer:** It is the ability to add nodes even when no nodes of a group are running.

## 639. What is bin packing?
**Answer:** It packs pods efficiently onto fewer nodes.

## 640. What is overprovisioning?
**Answer:** It is keeping extra capacity to reduce latency during spikes.

## 641. What is a buffer pod?
**Answer:** It is a low-priority pod used to reserve spare capacity.

## 642. What is spot capacity?
**Answer:** It is cheaper but interruptible cloud compute capacity.

## 643. What is on-demand capacity?
**Answer:** It is standard compute capacity with higher reliability and cost.

## 644. What is scale-to-zero?
**Answer:** It is reducing capacity to zero when there is no demand.

## 645. What is a custom metric?
**Answer:** It is a non-standard metric such as queue length or requests per second.

## 646. What is an external metric?
**Answer:** It comes from outside the cluster, such as a cloud queue or broker.

## 647. What is pod disruption budget relevance to autoscaling?
**Answer:** It limits how many pods can be evicted during scale-down or maintenance.

## 648. Why can autoscaling fail on a constrained node group?
**Answer:** There may be no larger or fitting instance type available.

## 649. What is a resource quota impact on autoscaling?
**Answer:** Namespace quotas can cap how much scaling can happen.

## 650. What is a limit range impact on autoscaling?
**Answer:** It can set default request and limit values for pods.

## 651. What is the difference between pod scaling and node scaling?
**Answer:** Pod scaling changes replicas; node scaling changes cluster capacity.

## 652. Why do you need both HPA and Cluster Autoscaler?
**Answer:** HPA handles workload growth, while Cluster Autoscaler adds node capacity.

## 653. Why do you need HPA and VPA carefully together?
**Answer:** They can conflict if both try to control the same resource dimension.

## 654. What does CPU throttling mean for autoscaling?
**Answer:** The container is limited by CPU quota and may perform worse.

## 655. What is a memory pressure event?
**Answer:** It is when a node or pod is low on memory and may evict workloads.

## 656. What is a scale-up cooldown?
**Answer:** It is a waiting period before another scale-up action is taken.

## 657. What is a scale-down cooldown?
**Answer:** It is a waiting period before reducing capacity again.

## 658. What is a node drain in autoscaling?
**Answer:** It removes pods from a node so the node can be terminated.

## 659. What is a PDB effect on node termination?
**Answer:** It may block eviction if too many pods would go unavailable.

## 660. What is a right-sized node?
**Answer:** A node that closely matches workload requirements without excess waste.

## 661. What is instance category selection?
**Answer:** It filters node types such as general purpose or compute optimized.

## 662. What is instance size selection?
**Answer:** It filters the CPU and memory shape of nodes.

## 663. What is topology aware scaling?
**Answer:** It spreads capacity across zones or racks for resilience.

## 664. What is multi-AZ autoscaling?
**Answer:** It provisions nodes across multiple availability zones.

## 665. What is pod packing density?
**Answer:** It is how efficiently pods are placed onto nodes.

## 666. Why are requests important for autoscaling?
**Answer:** Autoscalers use requests to estimate required capacity.

## 667. What is over-requesting resources?
**Answer:** It is asking for more CPU or memory than the app actually needs.

## 668. What is under-requesting resources?
**Answer:** It is asking for too little, which can cause contention or throttling.

## 669. What is a burst workload?
**Answer:** It is a workload that spikes suddenly and then drops.

## 670. What is a steady workload?
**Answer:** It is a workload with relatively stable resource usage.

## 671. What is an autoscaling trigger?
**Answer:** It is the condition that causes scaling to begin.

## 672. What is a target utilization?
**Answer:** It is the desired level of resource usage HPA aims for.

## 673. What is an autoscaling metric lag?
**Answer:** It is the delay between actual load change and scaling reaction.

## 674. What is a scale recommendation?
**Answer:** It is the suggested replica or resource count from autoscaling logic.

## 675. What is a disruption from autoscaling?
**Answer:** It is a temporary unavailability caused by pod rescheduling or node replacement.

## 676. What is a node pool?
**Answer:** It is a group of nodes with similar configuration.

## 677. What is a node group?
**Answer:** It is a set of nodes managed together, often by cloud autoscaling.

## 678. What is the relationship between nodes and pods in autoscaling?
**Answer:** Pods need nodes, and autoscaling ensures there is enough node capacity.

## 679. Why do pending pods matter to autoscaling?
**Answer:** They indicate the cluster needs more capacity or different scheduling rules.

## 680. What is a fit failure in scheduling?
**Answer:** It means a pod cannot fit on any node due to resource or constraint mismatch.

## 681. What is a cluster wide limit?
**Answer:** It is an overall cap on resources or scaling across the cluster.

## 682. What is a namespace limit?
**Answer:** It is a resource cap inside a namespace.

## 683. What is autoscaling cost optimization?
**Answer:** It is reducing waste while still meeting performance needs.

## 684. Why can autoscaling increase cost?
**Answer:** More replicas or nodes consume more cloud resources.

## 685. How does consolidation reduce cost?
**Answer:** It removes underused nodes and packs workloads more efficiently.

## 686. What is a workload priority impact on autoscaling?
**Answer:** Higher priority pods are more likely to stay running during pressure.

## 687. What is a high availability impact on autoscaling?
**Answer:** Autoscaling must keep enough capacity across zones and failures.

## 688. What is a burstable app?
**Answer:** It is an app that needs brief high capacity rather than constant scale.

## 689. What is a low latency scaling need?
**Answer:** It is the need to react quickly to traffic spikes.

## 690. What is a slow scale-up issue?
**Answer:** Capacity arrives too late, causing pending pods or latency spikes.

## 691. What is a slow scale-down issue?
**Answer:** Capacity remains longer than needed, increasing cost.

## 692. What is resource fragmentation?
**Answer:** It is leftover unused capacity spread across nodes.

## 693. What is a descheduler relation to autoscaling?
**Answer:** Descheduler can help rebalance pods, but it does not add nodes.

## 694. What is the main benefit of autoscaling?
**Answer:** It matches capacity to demand automatically.

## 695. What is the main risk of autoscaling?
**Answer:** Misconfiguration can cause instability, waste, or outages.

## 696. What is autoscaling observability?
**Answer:** It is watching scaling events, metrics, and pod placement results.

## 697. What should be monitored in autoscaling?
**Answer:** Desired replicas, current replicas, pending pods, node capacity, and scaling events.

## 698. What is a good autoscaling strategy for a flash sale?
**Answer:** HPA for pods, Cluster Autoscaler or Karpenter for nodes, and spare capacity.

## 699. What is the core goal of autoscaling?
**Answer:** To maintain performance while minimizing wasted resources.

## 700. What is the most important autoscaling principle?
**Answer:** Scale based on real demand and keep enough headroom for bursts.
