# Docker Instructions for service-3

## Overview
This is a Node.js Express microservice that provides health check and data endpoints.

## Image Information
- **Base Image:** public.ecr.aws/amazonlinux/amazonlinux:2023
- **Node.js Version:** 18.x
- **Application Port:** 3003
- **User:** appuser (non-root)

## Building the Image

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

## Exposed Ports
- **3003** - HTTP port for Express.js service endpoints (/health, /data)

## Endpoints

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

## Deployment Considerations

### AWS ECS/EKS Deployment
- The application logs to stdout/stderr (ECS/EKS compatible)
- No persistent storage required (stateless service)
- No external dependencies (databases, message queues, etc.)
- Health check endpoint available at `/health`

### Resource Requirements
- **Memory:** Minimum 128MB recommended
- **CPU:** 0.25 vCPU recommended for light workloads

### Security
- Container runs as non-root user (appuser)
- No secrets or credentials required
- No hardcoded sensitive values

## Troubleshooting

### Container Won't Start
Check logs for errors:
```bash
docker logs service-3-container
```

### Port Already in Use
Change the host port mapping:
```bash
docker run -p 8080:3003 service-3
```

### Network Issues
Ensure the port is properly exposed and not blocked by firewall rules.

## Production Recommendations

1. **Health Checks:** Configure container orchestration to use the `/health` endpoint
2. **Logging:** Logs are sent to stdout/stderr for centralized log aggregation
3. **Scaling:** This is a stateless service and can be horizontally scaled
4. **Monitoring:** Monitor the `/health` endpoint for service availability

## Notes
- The application is stateless and requires no persistent volumes
- No database or external service dependencies
- Suitable for microservices architecture
- Can be deployed in container orchestration platforms (ECS, EKS, Kubernetes)
