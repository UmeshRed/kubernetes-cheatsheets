# Kubernetes Storage

## 301. What is a PersistentVolume?
A PersistentVolume (PV) is a cluster-level storage resource provisioned for Pods.

## 302. What is a PersistentVolumeClaim?
A PersistentVolumeClaim (PVC) is a request for storage made by a Pod.

## 303. What is a StorageClass?
A StorageClass defines how storage should be dynamically provisioned.

## 304. What is dynamic provisioning?
It automatically creates a PV when a PVC is created.

## 305. What is the difference between PV and PVC?
A PV is the actual storage resource; a PVC is the claim that requests it.

## 306. What are access modes in Kubernetes?
They define how a volume can be mounted: RWO, ROX, RWX, or RWOP.

## 307. What does ReadWriteOnce mean?
The volume can be mounted read-write by a single node.

## 308. What does ReadOnlyMany mean?
The volume can be mounted read-only by multiple nodes.

## 309. What does ReadWriteMany mean?
The volume can be mounted read-write by multiple nodes.

## 310. What does ReadWriteOncePod mean?
The volume can be mounted read-write by only one Pod at a time.

## 311. What is a reclaim policy?
It controls what happens to a PV after its PVC is deleted.

## 312. What are common reclaim policies?
Delete, Retain, and in some cases Recycle historically.

## 313. What does Delete reclaim policy do?
It deletes the underlying storage when the PV is released.

## 314. What does Retain reclaim policy do?
It keeps the storage even after the PVC is deleted.

## 315. What is volume binding mode?
It determines when a volume gets bound to a PV.

## 316. What is Immediate binding mode?
The PV is bound as soon as the PVC is created.

## 317. What is WaitForFirstConsumer binding mode?
The volume is bound only when a Pod that uses it is scheduled.

## 318. Why use WaitForFirstConsumer?
It helps the scheduler choose storage in the same topology zone as the Pod.

## 319. What is a CSI driver?
A Container Storage Interface driver enables Kubernetes to use external storage systems.

## 320. Why are CSI drivers important?
They make storage integration vendor-neutral and extensible.

## 321. What is an ephemeral volume?
It is a temporary volume that exists for the lifetime of a Pod.

## 322. What is emptyDir?
emptyDir is a temporary volume that is deleted when the Pod is deleted.

## 323. When is emptyDir useful?
It is useful for scratch space, caches, or temporary shared data.

## 324. What is hostPath?
hostPath mounts a file or directory from the node into the Pod.

## 325. Why is hostPath risky?
It can reduce portability and create security risks.

## 326. What is the difference between hostPath and emptyDir?
hostPath uses node storage; emptyDir uses temporary Pod storage.

## 327. What is a projected volume?
It combines data from multiple sources into one mounted directory.

## 328. Which sources can projected volumes include?
ConfigMaps, Secrets, ServiceAccount tokens, and downward API data.

## 329. What is the downward API?
It exposes Pod metadata and resource fields to containers.

## 330. What is a subPath mount?
It mounts a specific directory or file from a volume.

## 331. Why use subPath?
It lets you mount only part of a volume instead of the whole volume.

## 332. What is a local persistent volume?
It is node-specific storage used by a Pod on a particular node.

## 333. What is the downside of local storage?
The Pod becomes tied to the node that holds the data.

## 334. What is NFS storage?
It is network file system storage that can be shared across nodes.

## 335. What is the advantage of NFS?
It can be mounted by multiple Pods across nodes.

## 336. What is a StatefulSet volume template?
It creates a separate persistent volume claim for each Pod replica.

## 337. Why are StatefulSet volumes useful?
They keep stable identity and persistent data for each Pod.

## 338. What is volume expansion?
It is increasing the size of a PVC after creation.

## 339. What must be true for volume expansion?
The StorageClass and backend must support expansion.

## 340. What is a volume snapshot?
It is a point-in-time copy of a volume.

## 341. Why use snapshots?
They help with backups, restore, and cloning workflows.

## 342. What is volume cloning?
It creates a new volume from an existing PVC.

## 343. When is cloning useful?
It is useful for testing, migration, or duplicate environments.

## 344. What is a read-only volume?
It can be mounted only for reading, not writing.

## 345. Why mount a Secret read-only?
It protects the secret data from accidental changes.

## 346. What happens if a Pod uses a missing PVC?
The Pod usually stays Pending until the PVC is available.

## 347. Why might a PVC stay Pending?
No matching PV exists or dynamic provisioning failed.

## 348. What is the difference between bound and released PV?
Bound is in use by a PVC; released means the claim is gone.

## 349. What is the difference between released and available PV?
Released was previously bound; available is ready for a new claim.

## 350. What is a storage topology?
It is the zone or region awareness of the underlying storage.

## 351. Why does topology matter for storage?
Pods and volumes often must be scheduled in the same zone.

## 352. What is PVC access mode mismatch?
It happens when the requested access mode is not supported by the PV.

## 353. What is a storage provisioner?
It is the component that creates storage dynamically from a StorageClass.

## 354. What is the difference between static and dynamic provisioning?
Static provisioning pre-creates PVs; dynamic provisioning creates them on demand.

## 355. What is a filesystem volume?
It stores data in a mounted file system structure.

## 356. What is a block volume?
It exposes raw block storage to a container.

## 357. When use block storage?
Use it when an application needs direct access to raw device data.

## 358. What is an init container used for in storage workflows?
It can prepare directories or permissions before the main container starts.

## 359. Why are volume permissions important?
Containers often need correct ownership or access mode on mounted paths.

## 360. What is fsGroup?
It sets group ownership on mounted volumes for container access.

## 361. What is a volume mount?
It attaches a volume into the container filesystem.

## 362. What is a volume source?
It is the backing storage definition for a volume.

## 363. What is the difference between volume and volumeMount?
A volume defines the storage; a volumeMount attaches it inside a container.

## 364. What is a persistent storage best practice?
Use PVCs and StorageClasses rather than raw node paths.

## 365. Why avoid storing data in the container filesystem?
Container files are ephemeral and can be lost on restart or reschedule.

## 366. What is backup in Kubernetes storage terms?
It is a copy of data that can be restored after failure or deletion.

## 367. What is restore?
It is bringing data back from a backup or snapshot.

## 368. What is the CSI snapshot controller?
It manages snapshot resources for CSI volumes.

## 369. What is a VolumeSnapshotContent?
It is the actual backing object for a volume snapshot.

## 370. What is a VolumeSnapshotClass?
It defines how snapshots are created by a CSI driver.

## 371. What is the difference between snapshot and clone?
A snapshot is point-in-time protection; a clone is a new volume created from existing data.

## 372. What is storage overcommit?
It is allocating more requested storage than physically available, depending on backend behavior.

## 373. What is thin provisioning?
It allocates storage as needed instead of reserving everything upfront.

## 374. What is thick provisioning?
It reserves the full storage capacity at allocation time.

## 375. What is PVC resizing risk?
Not all filesystems or backends support safe online expansion.

## 376. What is a mounted secret volume?
A Secret exposed as files inside a container.

## 377. What is a mounted ConfigMap volume?
A ConfigMap exposed as files inside a container.

## 378. What is an in-memory volume?
It is a tmpfs-backed volume stored in memory.

## 379. When use memory-backed volumes?
Use them for sensitive temporary data or fast ephemeral storage.

## 380. What is a storage class provisioner parameter?
It passes backend-specific settings to the provisioner.

## 381. What is a PV node affinity?
It restricts the PV to a particular node or topology.

## 382. What is a PVC selector?
It lets a claim match specific PV labels.

## 383. What is a common PVC troubleshooting step?
Check whether a suitable StorageClass and PV exist.

## 384. What is a common PV troubleshooting step?
Check reclaim policy, capacity, access mode, and topology.

## 385. What is a common storage mount failure reason?
The volume plugin or CSI driver failed to attach or mount the disk.

## 386. What does volume attach mean?
The storage backend is attached to the node.

## 387. What does volume mount mean?
The attached storage is mounted into the container filesystem.

## 388. What is a multi-attach error?
It happens when a volume that supports only one writer is attached to multiple nodes.

## 389. Why do databases often need persistent volumes?
They must keep data across Pod restarts and rescheduling.

## 390. Why do caches often use emptyDir?
Because cache data is temporary and does not need to survive Pod deletion.

## 391. What is the difference between data and state in storage design?
State must survive restarts; temporary data does not need persistence.

## 392. What is a read-write-many backend useful for?
Shared file storage across multiple replicas.

## 393. What is a common storage security practice?
Use least privilege and restrict direct node filesystem mounts.

## 394. What is a common backup strategy?
Combine snapshots with off-cluster backup copies.

## 395. What is a common production storage concern?
Data durability, failover, and recovery time.

## 396. Why test storage failover?
To ensure the application can survive node or volume failure.

## 397. What is the difference between storage performance and capacity?
Performance is speed and IOPS; capacity is the amount of usable space.

## 398. What is IOPS?
Input/output operations per second, a storage performance metric.

## 399. What is latency in storage?
The time it takes storage to respond to a read or write request.

## 400. What is the main storage interview takeaway?
Choose the right volume type, provisioner, access mode, and lifecycle for the workload.
