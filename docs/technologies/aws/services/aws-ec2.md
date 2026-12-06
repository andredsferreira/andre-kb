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

  - **Scope**: RIs can be scoped regionally, i.e, that discount applies to all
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

