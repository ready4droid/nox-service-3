# Docker Instructions for service-3

## Overview
This is a Node.js Express application that provides REST API endpoints for health checks and data retrieval.

## Application Details
- **Service Name**: service-3
- **Framework**: Express.js
- **Runtime**: Node.js 18
- **Default Port**: 3003

## Endpoints
- `GET /health` - Health check endpoint returning service status
- `GET /data` - Data endpoint returning JSON response

## Building the Docker Image

```bash
docker build -t service-3 .
```

## Running the Container

### Basic Run
```bash
docker run -d -p 3003:3003 --name service-3 service-3
```

### With Custom Port
```bash
docker run -d -p 8080:8080 -e PORT=8080 --name service-3 service-3
```

## Environment Variables

| Variable | Required | Default | Description |
|----------|----------|---------|-------------|
| PORT | No | 3003 | HTTP port for the Express server to listen on |

## Testing the Application

### Health Check
```bash
curl http://localhost:3003/health
```

Expected response:
```json
{"service":"service-3","status":"ok"}
```

### Data Endpoint
```bash
curl http://localhost:3003/data
```

Expected response:
```json
{"source":"service-3","value":42}
```

## Container Management

### View Logs
```bash
docker logs service-3
```

### Stop Container
```bash
docker stop service-3
```

### Remove Container
```bash
docker rm service-3
```

## Security Considerations

### Secret Management
For production deployments, use AWS services to manage sensitive environment variables:

- **Amazon ECS**: Use [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) to inject secrets at runtime
- **Amazon EKS**: Use [AWS Secrets Manager](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) or KMS encryption for secret management

### Non-Root User
The container runs as a non-privileged user (`appuser`) for enhanced security.

## Deployment on AWS

### Amazon ECS
The application is ready for deployment on Amazon ECS. The container exposes port 3003 and logs to stdout/stderr for CloudWatch integration.

### Amazon EKS
The application can be deployed on Amazon EKS using standard Kubernetes deployment manifests.

## Troubleshooting

### Container Won't Start
- Check logs: `docker logs service-3`
- Verify port availability: `netstat -an | grep 3003`

### Port Already in Use
Change the host port mapping:
```bash
docker run -d -p 8080:3003 --name service-3 service-3
```

## Production Considerations

1. **Resource Limits**: Set appropriate CPU and memory limits in your orchestration platform
2. **Health Checks**: Use the `/health` endpoint for container health monitoring
3. **Logging**: Application logs to stdout/stderr, compatible with CloudWatch Logs
4. **Scaling**: The application is stateless and can be horizontally scaled
