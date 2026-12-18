# Simple Storage Service (S3)

Managed Object storage through S3 Buckets. Very high durability and
availability. Buckets are regional but must have a unique name across the S3
global namespace or account wide namespace.

## Storage Classes

## Replication

**CRR**: Cross Region Replication replicates objects to an **existing bucket**
in another region. Versioning must be enabled on both the source and destination
bucket.

**SRR**: Same Region Replication replicates objects to an **existing bucket** in
the same region. Versioning must be enabled on both the source and destination
bucket.

## Security

Every bucket should **block all public access** (on by default), and **enforce
bucket ownership**, which makes all objects owned by the bucket owner/creator.
Enforcing bucket ownership essentially disables ACLs the older control
mechanism.

### Access Control

**IAM Policies**: Dictate the access to buckets and objects. For same account
this is the only mechanism needed.

**Bucket Policy**: A policy that applies to the bucket and thus everyone who
tries to access it. Used for **cross account access** where the bucket policy
must allow the requester account.

**Pre-signed URLs**: URLs that grant temporary access to an objects or objects.
Used for temporary sharing of objects for example with external clients.

**Access Analyzer for S3**: Flags publicly enabled buckets or shared buckets.

### Encryption

**Encryption in transit** is the default the API supplies HTTPS endpoints. You
should still enforce it in the **Bucket Policy**, by denying non-TLS traffic.

By default S3 Buckets are **encrypted at rest** with SSE-S3. Different types of
encryption at rest exist.

| Encryption        | Description                                                                                                                                  |
| ----------------- | -------------------------------------------------------------------------------------------------------------------------------------------- |
| SSE-S3            | Default encryption enabled on every bucket by default. You don't contol the key or have encrypt/decrypt action auditability.                 |
| SSE-KMS           | You provide your own **KMS CMK**. You get auditability on encrypt and decrypt actions and also fine grained control to who can perform them. |
| SSE-C             | You supply the key with every request. HTTPS is mandatory.                                                                                   |
| Client Encryption | You encrypt the objects before storing them in S3.                                                                                           |

## Monitoring

Like most services supports **CloudTrail** management events (default) and data
events (opt in).

**S3 Data Events**: Triggers on object events like uploading or deleting
directly to these services: SNS, SQS, Lambda, or EventBridge.

**S3 Server Access Logs**: Gives you detailed monitoring of each request to the
bucket (includes key, requester, time, etc). It delivers this logs to **another
S3 bucket**. No extra charge (beyond the storage you use in the logs bucket).

**S3 Storage Lens**: Gives you organization wide monitoring for your buckets.
You get detailed dashboards and analytics which include number of requests,
object size, cold objects, unencrypted buckets, incomplete multi-part uploads,
etc.

## Performance

**Throughput scales according to object prefix**. You get 3500 requests per
second for PUT, COPY, POST and DELETE operations. And 5500 requests per second
for GET and HEAD operations.

**Multipart Upload**: For large objects (larger than 5GB) you use multipart
upload which allows you to upload one object in parts.

**Byte-range Fetches**: Allow you to fetch a particular byte range of an object.
Very usefull if you don't need to fetch a full object or wan't to perform
parallelized fetches on a large object (each thread can fetch a specific byte
range).
