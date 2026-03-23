# Docker Instructions for service-3

## Overview
This is a Node.js Express microservice that provides health check and data endpoints.

## Build the Docker Image

```bash
docker build -t service-3 .
```

## Run the Container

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
| PORT | HTTP port for the Express server to listen on | No | 3003 |

## Exposed Ports

- **3003**: HTTP port for Express.js API endpoints

## Endpoints

- `GET /health` - Health check endpoint
  - Returns: `{"service": "service-3", "status": "ok"}`
  
- `GET /data` - Data endpoint
  - Returns: `{"source": "service-3", "value": 42}`

## Testing the Application

After starting the container, you can test the endpoints:

```bash
# Health check
curl http://localhost:3003/health

# Data endpoint
curl http://localhost:3003/data
```

## Container Details

- **Base Image**: public.ecr.aws/amazonlinux/amazonlinux:2023
- **Node.js Version**: 18.x
- **User**: appuser (non-root)
- **Working Directory**: /app

## Security Considerations

- The application runs as a non-root user (appuser) for enhanced security
- For secret handling in production environments:
  - **ECS**: Use [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS**: Use [AWS Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

## Troubleshooting

### View Container Logs
```bash
docker logs service-3-container
```

### Access Container Shell
```bash
docker exec -it service-3-container /bin/bash
```

### Stop Container
```bash
docker stop service-3-container
```

### Remove Container
```bash
docker rm service-3-container
```

## Production Deployment

For production deployments on AWS:
- Use Amazon ECS or EKS for container orchestration
- Store the image in Amazon ECR (Elastic Container Registry)
- Configure environment variables through ECS task definitions or Kubernetes ConfigMaps
- Use AWS Secrets Manager for sensitive configuration
