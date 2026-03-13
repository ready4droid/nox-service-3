# Docker Container Documentation for service-3

## Overview
This is a Node.js Express.js REST API service that provides health check and data endpoints.

## Container Details

### Base Image
- **Image**: `public.ecr.aws/amazonlinux/amazonlinux:2023`
- **Runtime**: Node.js 18.x
- **Package Manager**: npm

### Exposed Ports
- **3003**: HTTP port for the Express.js REST API

### User
The application runs as a non-root user (`appuser`) for security best practices.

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
| `PORT` | No | `3003` | HTTP port for the Express server to listen on |

## API Endpoints

### Health Check
- **Endpoint**: `GET /health`
- **Response**: `{"service": "service-3", "status": "ok"}`

### Data Endpoint
- **Endpoint**: `GET /data`
- **Response**: `{"source": "service-3", "value": 42}`

## Testing the Container

After starting the container, you can test the endpoints:

```bash
# Health check
curl http://localhost:3003/health

# Data endpoint
curl http://localhost:3003/data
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

### Secret Management
For production deployments on AWS:
- **ECS**: Use [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) to inject secrets as environment variables
- **EKS**: Use [AWS Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) for secret management

### Best Practices
- The container runs as a non-root user (`appuser`)
- Only production dependencies are installed
- Sensitive files are excluded via `.dockerignore`

## Troubleshooting

### Container Won't Start
1. Check logs: `docker logs service-3-container`
2. Verify port availability: `netstat -an | grep 3003`
3. Ensure no port conflicts with other services

### Connection Refused
- Verify the container is running: `docker ps`
- Check port mapping: `docker port service-3-container`
- Ensure firewall rules allow traffic on port 3003

## Production Deployment

### AWS ECS
The container is ready for deployment to Amazon ECS. Configure task definitions with:
- Port mappings for port 3003
- Environment variables as needed
- Health check using `/health` endpoint

### AWS EKS
Deploy using Kubernetes manifests with:
- Service exposing port 3003
- Liveness probe: `GET /health`
- Readiness probe: `GET /health`

## Dependencies
- **express**: ^4.18.0 (Web framework)

## Notes
- The application uses console logging which outputs to stdout/stderr for container log visibility
- No persistent storage required
- No external service dependencies (database, cache, etc.)
