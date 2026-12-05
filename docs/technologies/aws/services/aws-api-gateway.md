# API Gateway

Fully managed service for publishing and managing APIs at scale. It offloads
common concerns from your backends: authentication, throttling, request
validation, caching, versioning, TLS, CORS, and monitoring.

### API Types

### Endpoint Types

**Edge Optimized**: Integrates with Cloudfront, only works for the REST HTTP API
type. This is for clients that are geographically dispersed. ACM certificate
must be in us-east-1.

**Regional**: For clients in the same region as the API Gateway. The ACM
certificate must be in the same region as the API.

**Private**: For clients that reach from inside the VPC (VPN also) through an
interface endpoint.

### Integration Types

API Gateway integrates with different backend types, most notably AWS Lambda.

**AWS Lambda**: The most common integration. Proxy or direct.

