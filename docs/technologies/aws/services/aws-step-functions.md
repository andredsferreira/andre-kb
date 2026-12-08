# AWS Step Functions

Step Functions is AWS's **workflow orchestrator**, workflows are defined as
**state machines**. It is not an execution engine it just coordinates actions to be
done. The main features include **conditional execution**, **if else
branching**, **map sets** (parallel execution), **human approval**.

**Task**: It's the main state the service. Commonly is a run a Lambda, but it
can be call an AWS Service, or run an ECS Task.

## Map State

Map is a state that executes over an array of items executing the same Tasks.

  - **Inline Map**: It runs inside the parent execution and it has low
    concurrency. It only reads from state.

  - **Distributed Map**: It runs as seperate child workflow execution. Supports
    very high concurrency (up to 10k). It can read from state or S3. It can also
    output to S3. Main use case 

## Workflow Types

When you create a state machine you must define the worklflow type. There are
two.

**Standard**: For durable long running workflows (up to a year). Full queryable
history for up to 90 days.

**Express**: For high volume short lived workflows. You don't get history only
if you enable CloudWatch logs.