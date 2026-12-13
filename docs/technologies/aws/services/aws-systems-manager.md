# Systems Manager (SSM)

A Service to manage your instances or fleet of instances (EC2 Instances, VMs in
other clouds, on-prem servers, devices, etc). It also includes features like:
patch manager (apply patches across all managed machines) and command run (run a
command across all managed machines). 

In order for an instance to be able to work with Systems Manager it needs the
SSM agent installed and running; it needs an Instance Profile with access to the
service; and access to HTTPS (it communicates with the service through port
443).

## SSM Documents

SSM Documents are the main unit of work in SSM and used for nearly everything.
They can be JSON or YAML and there are different types.

**Commands**: They are commands used by the **Run Command** and **State
Manager** features.

**Automation (runbooks)**: They are multi-step workflows used by **SSM
Automation**. AWS provides prebuild runbooks like AWS-RestartEC2Instance, or
AWS-CreateImage. Runbooks support calling **AWS APIs**, running **Lambdas**,
running scripts, branching, and wait for approvals. They are very commonly
triggered by **EventBridge** or **AWS Config Remediation** rules.

**Policy**: Used for **Inventory**.

**Session**: Used by the **Session Manager**.

## Main Features

**Session Manager**: Used to connect to managed instances without using SSH. You
can do it via browser or a terminal. Sessions can be logged to S3 or CloudWatch.
All activity is recorded in CloudTrail.

**Patch Manager**: Applies OS and application patches across all managed
instances. A **patch baseline** defines which patches are approved (including
automated approval after n days or severity baselines). Again, AWS provides
predefined baselines per OS.

**Run Command**: Runs a Command SSM Document across all managed instances.

**State Manager**: Keeps instances in a desired state through the use of
**associations**: a document (what to do), plus a target and a schedule to run.
Use cases include assuring a config is applied or an antivirus is installed.

**Inventory**: Gives a description of the current inventory of the instance: the
installed software, installed OS, network config, and running services.

**Maintenance Windows**: Scheduled periods to run disruptive **tasks** like
patches. Tasks can include 

**Compliance**: Ensuring every instance meets certain compliance needs. A very
common pattern is to use AWS Config to identify uncompliant resource and then
apply Systems Manager to remediate them

## Parameter Store

SSM Parameter Store is a key-value store used to stored configuration and
secrets for applications.