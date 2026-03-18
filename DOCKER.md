# Docker Instructions for service-3

## Overview
This is a Node.js Express.js REST API service that provides health check and data endpoints.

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
| `PORT` | HTTP port for the Express.js server to listen on | No | 3003 |

## Exposed Ports

- **3003**: HTTP port for Express.js REST API

## Available Endpoints

- `GET /health` - Health check endpoint
- `GET /data` - Data endpoint

## Testing the Application

Once the container is running, you can test the endpoints:

```bash
# Health check
curl http://localhost:3003/health

# Data endpoint
curl http://localhost:3003/data
```

## Container Details

- **Base Image**: Amazon Linux 2023
- **Node.js Version**: 18.x
- **Package Manager**: npm
- **User**: appuser (non-root)
- **Working Directory**: /app

## Security Considerations

### Secret Management
For production deployments, use AWS services to manage secrets:
- **ECS**: Use [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) to inject secrets as environment variables
- **EKS**: Use [AWS Secrets Manager](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) or KMS encryption for secret management

Never hardcode secrets in the Dockerfile or pass them as plain text environment variables in production.

## Logs

Application logs are sent to stdout and can be viewed using:

```bash
docker logs <container-id>
```

## Stopping the Container

```bash
docker stop service-3-container
```

## Removing the Container

```bash
docker rm service-3-container
```

## Troubleshooting

### Container fails to start
- Check logs: `docker logs <container-id>`
- Verify port 3003 is not already in use
- Ensure Docker has sufficient resources

### Cannot connect to the application
- Verify the container is running: `docker ps`
- Check port mapping is correct
- Ensure firewall rules allow traffic on the specified port
