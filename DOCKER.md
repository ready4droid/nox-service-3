# nox-service-3 — Docker Instructions

## Overview

`nox-service-3` is a lightweight Express.js HTTP service exposing two endpoints:

- `GET /health` — returns `{ "service": "service-3", "status": "ok" }`
- `GET /data` — returns `{ "source": "service-3", "value": 42 }`

The service listens on port **3003**.

---

## Build

From the root of the extracted source directory:

```bash
docker build -t nox-service-3 .
```

---

## Run

```bash
docker run -p 3003:3003 nox-service-3
```

---

## Verify

```bash
# Health check
curl http://localhost:3003/health

# Data endpoint
curl http://localhost:3003/data
```

---

## Environment Variables

No environment variables are required to run this service.

---

## Notes

- The container runs as a non-root user (`appuser`) for security.
- Only production dependencies are installed (`npm install --omit=dev`).
- For secret handling in production, use [ECS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) (ECS) or [EKS Secrets Manager / KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) (EKS).
