FROM public.ecr.aws/amazonlinux/amazonlinux:2023

RUN dnf update -y && \
    dnf install -y nodejs20 nodejs20-npm shadow-utils && \
    dnf clean all

RUN groupadd -r appuser && useradd -r -g appuser appuser

WORKDIR /app

COPY --chown=appuser:appuser package.json ./

RUN npm install --omit=dev

COPY --chown=appuser:appuser index.js ./

USER appuser

EXPOSE 3003

CMD ["node", "index.js"]
