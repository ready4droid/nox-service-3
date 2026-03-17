# Docker Documentation for service-3

## Overview
This is a containerized Node.js Express microservice that provides health check and data endpoints.

## Application Details
- **Service Name**: service-3
- **Framework**: Express.js
- **Language**: Node.js 18
- **Base Image**: public.ecr.aws/amazonlinux/amazonlinux:2023

## Exposed Ports
- **3003**: HTTP server port for the Express application

## Environment Variables

### Optional Environment Variables
| Variable | Description | Default Value | Required |
|----------|-------------|---------------|----------|
| `PORT` | HTTP server listening port for the Express application | `3003` | No |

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

## Testing the Application

### Health Check Endpoint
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

## Security Considerations
- The application runs as a non-root user (`appuser`) for enhanced security
- Only production dependencies are installed to minimize the attack surface
- No secrets or credentials are hardcoded in the image

## Secret Handling
For production deployments with secrets or sensitive environment variables:
- **AWS ECS**: Use [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) to inject secrets at runtime
- **AWS EKS**: Use [AWS Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) for secure secret management

## Deployment on AWS

### Amazon ECS
The container is ready for deployment on Amazon ECS. Configure the task definition with:
- Container port: 3003
- Environment variables as needed
- Health check: HTTP GET /health

### Amazon EKS
Deploy using a Kubernetes deployment manifest with:
- Container port: 3003
- Service type: LoadBalancer or ClusterIP
- Liveness probe: HTTP GET /health
- Readiness probe: HTTP GET /health

## Troubleshooting

### Container Fails to Start
Check the logs:
```bash
docker logs service-3-container
```

### Port Already in Use
Change the host port mapping:
```bash
docker run -p 8080:3003 service-3
```

### Application Not Responding
Verify the container is running:
```bash
docker ps | grep service-3
```

Check if the port is accessible:
```bash
docker exec service-3-container curl http://localhost:3003/health
```

## Build Artifacts
Detailed build logs are available in the **Artifacts** section (left panel) for further inspection.
