FROM public.ecr.aws/amazonlinux/amazonlinux:2023

# Update system and install Node.js 20
RUN dnf update -y && \
    dnf install -y nodejs npm shadow-utils && \
    dnf clean all

# Create non-root user
RUN groupadd -r appuser && useradd -r -g appuser appuser

# Set working directory
WORKDIR /app

# Copy package files
COPY --chown=appuser:appuser package*.json ./

# Install yarn and configure proxy (yarn doesn't use HTTP_PROXY env vars)
RUN (which yarn || npm install -g yarn) && \
    if [ ! -z "$HTTP_PROXY" ]; then \
      yarn config set httpProxy $HTTP_PROXY && \
      yarn config set httpsProxy $HTTPS_PROXY; \
    fi

# Install dependencies
RUN yarn install --production --frozen-lockfile || npm ci --only=production

# Copy application code
COPY --chown=appuser:appuser . .

# Switch to non-root user
USER appuser

# Expose application port
EXPOSE 3003

# Start the application
CMD ["node", "index.js"]
