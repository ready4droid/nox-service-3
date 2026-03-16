# Docker Container Documentation for service-3

## Overview
This document provides instructions for building and running the service-3 Node.js application in a Docker container.

## Application Details
- **Service Name**: service-3
- **Framework**: Express.js
- **Language**: Node.js 18
- **Base Image**: Amazon Linux 2023

## Endpoints
- `GET /health` - Health check endpoint returning service status
- `GET /data` - Data endpoint returning JSON with value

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
| PORT | No | 3003 | HTTP port for the Express server to listen on |

## Secret Handling

For production deployments, use AWS services to manage secrets securely:

- **Amazon ECS**: Use [ECS Secrets](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) with AWS Secrets Manager to inject secrets as environment variables
- **Amazon EKS**: Use [EKS Secrets](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) with AWS Secrets Manager or KMS encryption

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

- **User**: Runs as non-root user `appuser`
- **Working Directory**: `/app`
- **Exposed Port**: 3003
- **Logging**: Application logs are sent to stdout/stderr for container log collection

## Troubleshooting

### View Container Logs
```bash
docker logs service-3
```

### View Real-time Logs
```bash
docker logs -f service-3
```

### Access Container Shell
```bash
docker exec -it service-3 /bin/bash
```

### Stop Container
```bash
docker stop service-3
```

### Remove Container
```bash
docker rm service-3
```

## Production Considerations

1. **Resource Limits**: Set appropriate CPU and memory limits for your deployment environment
2. **Health Checks**: Configure container health checks using the `/health` endpoint
3. **Logging**: Ensure log aggregation is configured to capture stdout/stderr
4. **Monitoring**: Set up monitoring for the application metrics and container health
5. **Security**: Keep the base image and dependencies updated regularly
