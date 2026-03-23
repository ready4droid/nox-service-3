# Docker Instructions for service-3

## Overview
This is a Node.js Express microservice that provides health check and data endpoints.

## Application Details
- **Service Name:** service-3
- **Framework:** Express.js
- **Language:** JavaScript (Node.js 18)
- **Default Port:** 3003

## Endpoints
- `GET /health` - Health check endpoint returning service status
- `GET /data` - Returns JSON data with source and value

## Building the Docker Image

```bash
docker build -t service-3 .
```

## Running the Container

### Basic Run
```bash
docker run -p 3003:3003 service-3
```

### Run with Custom Port
```bash
docker run -p 8080:8080 -e PORT=8080 service-3
```

### Run in Detached Mode
```bash
docker run -d -p 3003:3003 --name service-3-container service-3
```

## Environment Variables

| Variable | Required | Default | Description |
|----------|----------|---------|-------------|
| PORT | No | 3003 | HTTP port for the Express.js service to listen on |

## Secret Handling

For production deployments, it's recommended to use:
- **[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)**: Integrate with AWS Secrets Manager to securely inject secrets as environment variables
- **[EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)**: Use AWS Secrets Manager or KMS encryption for secure secret management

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
- **Base Image:** public.ecr.aws/amazonlinux/amazonlinux:2023
- **User:** appuser (non-root)
- **Working Directory:** /app
- **Exposed Port:** 3003

## Logs
View container logs:
```bash
docker logs service-3-container
```

Follow logs in real-time:
```bash
docker logs -f service-3-container
```

## Stopping the Container
```bash
docker stop service-3-container
docker rm service-3-container
```

## Notes
- The application runs as a non-root user (appuser) for security
- Only production dependencies are installed
- Logging is configured to output to stdout for container compatibility
