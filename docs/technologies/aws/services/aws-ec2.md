# EC2

One of AWS's core services, managed virtual machines.

## Instance Tenancy 

**Shared**: The default tenancy level where your instances share hardware with
other client's instances. Most workloads should default to this.

**Dedicated Instance**: You get dedicated hardware for your instances in your
account. You don't have OS or socket access. Compliance use cases.

**Dedicated Host**: You get a whole physical server dedicated to you. You have
OS and socket access. For BYOL or strict compliance use cases.

## Cost Optimization

**Spot Instances**: The largest discount option on instances but AWS may be
evict them at any time with a 2 minute warning.

**Reserved Instances**: In the RI plan you commit to a specific EC2 instance
type for 1 or 3 years period. It can save up to 70%. In a **Convertible RI**
plan you can optionally convert the EC2 instance type later.

  - **Payment**: RIs comes with different payment options from cheapest to most
    expensive. You can pay **all-upfront**, **partial-upfront**, or
    **no-upfront**.

  - **Scope**: RIs can be scoped **regionally**, i.e, that discount applies to all
    instances across the region AZs, but with no capacity reservation. If you
    wan't **capacity reservation** the scope must be **zonal**, i.e, applied to
    one AZ.

**Savings Plans**: You commit to a specific hourly charge of compute. Anything
that exceeds that comitement is billed on demand. Two types exist:

  - **EC2 Savings Plan**: You cannot change instance family, only change the
    size. This gives you the biggest discount. Scoped to one regions.

  - **Compute Savings Plan**: Applies across EC2, and Lambda. You also have the
    flexibility to change the instance family, tenancy, OS, etc. This gives you
    a smaller discount. Scoped to many regions.

## Placement Groups

Defines where AWS physically places your instances on the underlying hardware.

**Cluster**: Places the instances on the same hardware rack, scoped to one AZ.
Instaces will have very low latency when communicating with each other but a
rack failure can cause an outage on the cluster.

**Spread**: Spreads the instances across hardware racks. It can span **multiple
AZs**. There is a maximum of 7 instances per group (rack).

**Partitioned**: Instances are divided into logical partitions and placed on
seperate hardware. It can span **multiple AZs**. Maximum of 7 instances per
partition.

Not all instance types support all types of placement groups.

**Auto Scaling**: You can specify the type of placement of an ASG in the
**launch template**.

## Capacity Reservation

**On Demand Capacity Reservation**: You can reserve capacity for your EC2
instances in a **signle AZ**. Capacity reservation guarantees that when you want
to launch a certain type of instance you will have guaranteed capacity to do so.
You pay for the capacity reservation whether you use it or not.

  - **Cancel at anytime**
