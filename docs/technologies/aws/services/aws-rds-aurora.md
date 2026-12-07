# RDS & Aurora

**RDS & Aurora** is the service for managed relational DBMS for various DB
engines. AWS manages the hardware behind DB instances, including patching
concerns and availability and scaling. Aurora is the AWS database engine for
more performant workloads and it scores higher across availabilty and fault
tolerance. Aurora is only compatible with Postgres or MySQL.

The compute behind RDS are EC2 instances. The storage behind RDS are EBS
volumes. **Compute and storage are coupled**. Meaning the database instance type
you choose will condition the storage volume (gp2/3 or io2/3).

**DB Instance**: It represents the DB and it's an AZ scoped resource. It needs
to be deployed in a **DB Subnet Group**, which should include two subnets in at
least two AZs (even if Multi-AZ deployment is not enabled). These subnets should
absolutely be private.

Multi-AZ deployments are the default for production environments. For testing
environments you can use **Single-AZ Deployments** to drive the costs down.

## Main Features

**Multi-AZ Instance Deployments**: Provides availability by deploying an
instance in two AZs. A **primary active** instance is in one AZ and a
**secondary passive** failover instance is on another AZ. **Failover is
automatic** ranging from 60 to 120 seconds. Replication is **synchronous**.

**Multi-AZ Cluster Deployments**: Only available for Postgres and MySQL engines.
You have one **primary** and two **readable secondaries** split across 3 AZs.
Failover is automatic taking up to 35 seconds maximum. Replication is
**semi-synchronous**.

**Automatic Backups**: RDS includes automatic daily backups on databases. These
automatic backups have a retention period of **35 days**, and also they allow
**PITR**.

**Cross-Region Automatic Backups**: RDS can automatically copy the automatic
backups to another region. You can then perform PITR in that region (again 35
days durability).

**Manual Snapshots**: You can take manual snapshots of your DB. These will last
until you delete them. They don't support PITR. They are regional and you can
copy to another region to restore a DB there, or share across accounts.

**Read Replicas**: For scaling reading workloads you can deploy extra read
replicas. One of the main ways to provide **cross region** fault tolerance is to
have a read replica in another region. Replication to the read replicas is
**asyncrhonous**. Read replicas can be promoted to standalone instances.

**Blue-Green Deployments**: You can perform blue-green deployments with RDS. The
main use cases are doing risky schema updates or DB engine version bumps.

**Storage Autoscaling**: You can enable autoscaling for storage capacity when
creating a DB. When the DB reaches 90% capacity increases it.

**Export to S3**: RDS supports exports to S3 as apache parquet. Works for
automated backups, manual backups, or AWS Backup backups.

## Security

**Security Groups** are mandatory when creating a database, they control network
traffic. You should only allow traffic from your application tier instances to
the DB (by referencing their SGs).

**Default Authentication**: Access is controled via users and **passwords**.
These credentials should be stored in **Secrets Manager**.

**IAM Database Authentication**: Users still exist inside the database but
passwords are replaced with short lived **tokens** provided by IAM. Crucially
the database user must be associated with IAM; The caller (EC2 instance, Lambda,
etc) must have authorization in it's policy to connect to the DB.

**Encryption at rest** can only be enabled at database creation. All production
databases should be encrypted.

**Encryption in transit** is supported through TLS. To verify certificates
however you should download the RDS bundle to your workload and configure the
SSL mode on your DB engine.

## RDS Proxy

RDS Proxy is a connection pooler. It allows you to pool connections so spiky
workloads don't perform TLS handshake everytime. It is specially important when
**Lambdas** are accessing your database since each Lambda must open a new
connection, and RDS proxy pools that for you. It also crucially **shortens
failover** times.

## RDS Custom

Allows you access to the underlying OS that the DB instance runs on. This is
only available for **Oracle** and **SQL Server** engines.

## Aurora

Aurora is AWS's own database engine that speaks the Postgres or MySQL wire
protocol. It is only compatible with those two engines. The main difference from
standard RDS is the **compute and storage decoupling**. It is also more
**performant** than RDS counterparts. Storage is not backed by EBS volumes but
it's specifically designed to be **shared and distributed**.

**Aurora Serverless v2**: Compute autoscales in ACU units. It can mix with
provsioned instances.

**Aurora Global Database**: Provides replication in up to **5 regions**. RPO
typically is **under 1 second**. RTO is usually **1 minute or less**. It also
supports **write forwarding**: secondary clusters may accept writes and forward
them to the primary cluster (the cluster in the main region). The main cluster
is the one that still executes the writes though.

### Aurora Storage

Data in Aurora is **replicated six ways across three AZs**. Cluster volumes
autoscale storage automatically in increments of 10GB.

Two different storage configurations exist. **Standard** and **IO Optimized**.
