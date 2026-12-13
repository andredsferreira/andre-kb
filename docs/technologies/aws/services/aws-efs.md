# Elastic File System (EFS)

Managed NFS filesystem that can be used by many Linux only clients in parallel.

**EFS Replication**: Replicates to another file system in the same region or
**cross-region**. The other file system is **read only** but it can be promoted
to primary during failover.

## Storage Classes

| Storage Class | Description                                             |
| ------------- | ------------------------------------------------------- |
| Standard      | Multi-AZ. For frequently accessed items.                |
| Standard-IA   | Multi-AZ. For infrequently accessed items.              |
| Archive       | Multi-AZ. Archive for items acessed a few times a year. |
| One-Zone      | One AZ. For items only in one AZ.                       |
| One-Zone IA   | One AZ. For infrequently acessed items in one AZ.       |

## Performance Mode

**General Purpose**: The default and recommended mode. Lowest latency per
operation.

**Max I/O**: Older legacy mode. Shouldn't use this. It scales with IOPS.

## Throughput Mode

**Elastic**: Throughput is auto provisioned, scales up and down. This is the
default for most workloads. For unknown or spiky workloads.

**Provisioned**: You specify the amount of throughput independent of storage
size.

**Burstable**: Scales with the amount of storage in Standard class. It has burst
credits aswell. 

## Authorization

**POSIX Permissions**: The filesystem supports the POSIX (UID, mode bits)
permissions natively. Works just like a Linux filesystem.

**IAM**: Identity policies control who can mount, write or administer. EFS also
has a resource based policy commonly used to deny non-TLS connections.

**Access Points**: Specific access points for your applications where you can
define a **fixed POSIX UID** or **root directory**. Offloads UID management on
the clients.

## Monitoring
