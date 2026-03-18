# Docker Instructions for service-3

## Overview
This is a Node.js Express.js REST API service that provides health check and data endpoints.

## Application Details
- **Language**: JavaScript (Node.js 18)
- **Framework**: Express.js v4.18.0
- **Default Port**: 3003

## Endpoints
- `GET /health` - Health check endpoint returning service status
- `GET /data` - Data endpoint returning JSON with service information

## Building the Docker Image

```bash
docker build -t service-3 .
```

## Running the Container

### Basic Run
```bash
docker run -d -p 3003:3003 --name service-3 service-3
```

### Run with Custom Port
```bash
docker run -d -p 8080:8080 -e PORT=8080 --name service-3 service-3
```

## Environment Variables

| Variable | Required | Default | Description |
|----------|----------|---------|-------------|
| `PORT` | No | 3003 | HTTP port for the Express.js server to listen on |

## Secret Handling

For production deployments, use AWS services to manage secrets:
- **Amazon ECS**: Use [Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) to inject secrets as environment variables
- **Amazon EKS**: Use [Secrets Manager](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) or KMS encryption for secret management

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

## Container Details
- **Base Image**: public.ecr.aws/amazonlinux/amazonlinux:2023
- **User**: appuser (non-root)
- **Working Directory**: /app
- **Exposed Port**: 3003

## Logs
View container logs:
```bash
docker logs service-3
```

Follow logs in real-time:
```bash
docker logs -f service-3
```

## Stopping and Removing the Container
```bash
docker stop service-3
docker rm service-3
```

## Notes
- The application runs as a non-root user (appuser) for security
- Logs are sent to stdout/stderr for container-native logging
- The container uses production dependencies only
