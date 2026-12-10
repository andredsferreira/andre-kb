# Amazon FSx

FSx is family of fully managed file systems. There are different file systems
depending on your needs, both open source or popular third party.

All FSx filesystems are deployed on your VPC and are accessed via an **ENI**.
You must attach SGs to control networking.

## Main Features (All Filesystems)

**Scaling**: You can adjust **throughput** and **storage capacity** usually without
downtime.

**Backups**: Backups can be of two types. Backups can also integrate with AWS
Backup. All backups are stored on S3 but you don't have direct access to that
bucket.

  - **Automatic**: They are created daily or during a backup window you set. You
    **choose the retention period**.

  - **Manual**: You initiate them and they are kept **until deleted**. Even if
    the filesystem is deleted the backup can still exist.

**Snapshots**: They are different from backups, they **don't survive filesystem
deletion**. They are only shadow copies inside the filesystem.

## FSx for Windows File Server

**Protocol**: **SMB** with a native **NFTS filesystem**.

**Deployment**: **Single-AZ** or **Multi-AZ** with failover capabilities
(usually under 30 seconds). 

**Storage Type**: **SSD** based or **HDD** based.

**Active Directory Integration**: The main feature of this FSx. It integrates
directly with AD either **AWS Managed (AWS Managed Microsoft AD)** or
**self-managed** (on-prem or EC2).

**Use Cases**: Workloads needing Windows filesystems or AD integration; SQL
Server file shares.

## FSx for Lustre

**Protocol**: **POSIX** via the Lustre Client. Its backed by the **Lustre
filesystem**.

**Deployment**: A deployment of FSx for Lustre is always scoped to **one AZ**.
It supports two types of deployments:

  - **Scratch**: For **short-term processing**. Data is not replicated and can
    be losted.

  - **Persistent**: For **long lived workloads**. Data is replicated in the AZ.

**Native S3 Integration**: Can directly integrate with S3 Buckets replicating
the data to them. A common pattern is to have a Scratch deployment for the
processing and synchronizing to S3 for durable storage.

**Use Cases**: HPC workloads requiring extremely low latency and high
throughput.

## FSx for NetApp ONTAP

The most expensive and flexible filesystem of FSx. Runs on **real ONTAP**.

**Protocol**: **NFS**, **SMB**, **iSCSI** and **NVMe/TCP**. It's multi-protocol.
Crucially it allows exposure of the same data via **NFS and SMB** at the same
time.

**Deployment**: **Single-AZ** or **Multi-AZ**.

**Automatic Tiering**: Hot data stays on SSD and cold data moves to a cheaper
capacity pool.

**Use Cases**: Mixed protocol workloads or workloads wanting NetApp's ONTAP
capabilities.

## FSx for OpenZFS

**Protocol**: **NFS** (supporting different versions), and also **SMB** in newer
versions (still it's only used for Linux workloads).

**Deployment**: **Single-AZ** or **Multi-AZ**.

It supports OpenZFS features like **point-in-time snapshots**, **instant
clones** and **compression**.

**Use Cases**: For Linux only workloads wanting OpenZFS.