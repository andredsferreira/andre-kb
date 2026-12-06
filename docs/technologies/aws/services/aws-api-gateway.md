# API Gateway

Fully managed service for publishing and managing APIs at scale. It offloads
common concerns from your backends: authentication, throttling, request
validation, caching, versioning, TLS, CORS, and monitoring.

**Stage**: A deployed snapshot of your API that clients actually call. Usually
you have three stages DEV, BENCH and PROD.

## API Types

**REST API**: Supports **WAF** integration.

**HTTP API**:

**Websocket API**:

## Endpoint Types

**Edge Optimized**: Integrates with Cloudfront, only works for the REST HTTP API
type. This is for clients that are geographically dispersed. ACM certificate
must be in us-east-1.

**Regional**: For clients in the same region as the API Gateway. The ACM
certificate must be in the same region as the API.

**Private**: For clients that reach from inside the VPC (VPN also) through an
interface endpoint.

## Integration Types

API Gateway integrates with different backend types, most notably AWS Lambda.

**AWS Lambda**: The most common integration. Includes two modes proxy, and
non-proxy. **Proxy**: passes the full request to lambda as an event. **Non-proxy
(custom)**: you use mapping templates to transform the request and response.

**HTTP**: Any public HTTP endpoint.

**AWS Service**: Directly call SQS, Kinesis, Step Functions, DynamoDB, S3,
EventBridge, etc. You bypass a Lambda entierly. It works with any AWS service
that exposes it's API (which are most of them).

**VPC Link**: API Gateway routes requests to private VPC resources. REST API
works with NLBs. HTTP API works with ALBs, NLBs, or CloudMap service.

## Security

**IAM Authorization (SigV4)**: Clients use AWS credentials. This is for clients
within AWS: other services, IAM Roles or Users, internal apps.

**Cognito User Pools**: This applies to REST APIs only. The client authenticates
with Cognito and gets a JWT.

**JWT Authorizer**: This applies to HTTP APIs. Validates a JWT against an IdP
(Cognito, Auth0, Okta, EntraID, etc).

**Lambda Authorizer**: You write a Lambda that handles authentication either
**token based**, or **request based** (analyses specific headers). Used for
custom IdPs.

**mTLS**: Authentication via client certificate (applyed to B2B).

**Resource Policies**: This applies to REST APIs only. It's an IAM Resource
Policy to control access.

## Monitoring

Some CloudWatch metrics like Count, 4XXError, 5XXError, Latency are published by
default at no extra cost.

**Access Logs**: They answer who called what and what was the response. They are
available for all API types, must be enabled per stage.

**Execution Logs**: Only present in REST APIs. Provide detailed traces of what
API Gateway did and the request and response path.



