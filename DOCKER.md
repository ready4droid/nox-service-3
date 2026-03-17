# Docker Container Documentation for service-3

## Overview
This document provides instructions for building and running the service-3 application in a Docker container.

## Application Details
- **Service Name**: service-3
- **Type**: Express.js REST API
- **Language**: Node.js 18
- **Framework**: Express.js v4.18.0
- **Base Image**: public.ecr.aws/amazonlinux/amazonlinux:2023

## Exposed Ports
- **3003**: HTTP API port for Express.js service

## Environment Variables

### Optional Environment Variables
| Variable | Description | Default Value | Required |
|----------|-------------|---------------|----------|
| `PORT` | HTTP server listening port | `3003` | No |

## Building the Docker Image

To build the Docker image, run the following command from the repository root:

```bash
docker build -t service-3 .
```

## Running the Container

### Basic Run Command
```bash
docker run -d -p 3003:3003 --name service-3 service-3
```

### Run with Custom Port
```bash
docker run -d -p 8080:8080 -e PORT=8080 --name service-3 service-3
```

### Run with All Options
```bash
docker run -d \
  -p 3003:3003 \
  -e PORT=3003 \
  --name service-3 \
  service-3
```

## Health Check

The application provides a health check endpoint:

```bash
curl http://localhost:3003/health
```

Expected response:
```json
{"service":"service-3","status":"ok"}
```

## API Endpoints

### GET /health
Health check endpoint that returns the service status.

**Response:**
```json
{"service":"service-3","status":"ok"}
```

### GET /data
Returns sample data from the service.

**Response:**
```json
{"source":"service-3","value":42}
```

## Container Management

### View Container Logs
```bash
docker logs service-3
```

### Follow Container Logs
```bash
docker logs -f service-3
```

### Stop the Container
```bash
docker stop service-3
```

### Remove the Container
```bash
docker rm service-3
```

### Restart the Container
```bash
docker restart service-3
```

## Security Considerations

### Secret Management
For production deployments, use AWS services to manage secrets:

- **Amazon ECS**: Use [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) to inject secrets as environment variables
- **Amazon EKS**: Use [AWS Secrets Manager](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) or KMS encryption for secret management

### Non-Root User
The container runs as a non-root user (`appuser`) for enhanced security.

## Troubleshooting

### Container Won't Start
1. Check container logs: `docker logs service-3`
2. Verify port 3003 is not already in use: `netstat -an | grep 3003`
3. Ensure Docker has sufficient resources allocated

### Port Already in Use
If port 3003 is already in use, you can map to a different host port:
```bash
docker run -d -p 8080:3003 --name service-3 service-3
```

### Application Not Responding
1. Verify the container is running: `docker ps`
2. Check application logs: `docker logs service-3`
3. Test the health endpoint: `curl http://localhost:3003/health`

## Production Deployment

### AWS ECS
For deploying to Amazon ECS:
1. Push the image to Amazon ECR
2. Create an ECS task definition with the environment variables listed above
3. Configure health checks using the `/health` endpoint
4. Set up Application Load Balancer for traffic distribution

### AWS EKS
For deploying to Amazon EKS:
1. Push the image to Amazon ECR
2. Create Kubernetes deployment and service manifests
3. Configure liveness and readiness probes using the `/health` endpoint
4. Use ConfigMaps for environment variables and Secrets for sensitive data

## Additional Notes

- The application uses console.log for logging, which outputs to stdout/stderr (container-ready)
- No persistent storage is required - this is a stateless service
- The application has no external dependencies (no database, messaging services, etc.)
- Node.js version 18 is installed from Amazon Linux 2023 repositories
