# Digest-pinned base image, kept current by Dependabot (docker ecosystem)
FROM node:26-slim@sha256:0266f6c9d930c7e62881a56f737231ea23fc02b0e96703da0784a09032f71389

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci --omit=dev && npm cache clean --force

COPY index.js ./
COPY src ./src

# Run as the unprivileged `node` user: it owns the mount points so a fresh
# named volume is writable, while the app code stays root-owned (read-only).
RUN mkdir -p /app/input /app/output && chown node:node /app/input /app/output
USER node

VOLUME ["/app/input", "/app/output"]
EXPOSE 4080

ENTRYPOINT ["node", "index.js"]
CMD ["-i", "input", "-o", "output", "-p", "4080"]
