# Docker Instructions for service-3

## Overview
This is a Node.js Express microservice that provides health check and data endpoints.

## Image Information
- **Base Image:** public.ecr.aws/amazonlinux/amazonlinux:2023
- **Node.js Version:** 18.x
- **Application Port:** 3003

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

| Variable | Description | Required | Default |
|----------|-------------|----------|---------|
| PORT | HTTP port for the Express.js service to listen on | No | 3003 |

## Exposed Ports
- **3003** - HTTP API port for Express.js service

## Available Endpoints

### Health Check
```bash
curl http://localhost:3003/health
```
Response:
```json
{"service":"service-3","status":"ok"}
```

### Data Endpoint
```bash
curl http://localhost:3003/data
```
Response:
```json
{"source":"service-3","value":42}
```

## Container Management

### View Logs
```bash
docker logs service-3-container
```

### Stop Container
```bash
docker stop service-3-container
```

### Remove Container
```bash
docker rm service-3-container
```

## Security Notes
- The application runs as a non-root user (`appuser`) for enhanced security
- No secrets or credentials are hardcoded in the application
- All environment variables can be provided at runtime

## Secret Management
For production deployments, use:
- **Amazon ECS:** [Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **Amazon EKS:** [Secrets Manager](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) or KMS encryption

## Deployment Considerations
- This is a standalone service with no external dependencies (no database, messaging services, etc.)
- The service will start successfully without any additional configuration
- No persistent storage volumes are required
- Logging is configured to stdout and is container-compatible

## Troubleshooting

### Container won't start
Check the logs:
```bash
docker logs service-3-container
```

### Port already in use
Use a different host port:
```bash
docker run -p 8080:3003 service-3
```

### Check container status
```bash
docker ps -a | grep service-3
```
