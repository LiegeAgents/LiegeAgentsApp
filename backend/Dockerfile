# Pinned by digest to the Bun version CI tests with; Dependabot proposes updates.
FROM oven/bun:1.5.0-alpine@sha256:7e147893b5d516a55e86dddb9e2613c9ff255533f43d88ae870f5fc86e897645 AS base
WORKDIR /app

FROM base AS deps
COPY package.json bun.lock ./
RUN bun install --frozen-lockfile

FROM base AS runner
ENV NODE_ENV=production
# Reported by /health so a deployment can confirm which commit is serving.
ARG GIT_SHA
ENV GIT_SHA=$GIT_SHA
COPY --from=deps /app/node_modules ./node_modules
# Copy only what the service runs; secrets are injected at runtime, never baked into layers.
COPY package.json tsconfig.json ./
COPY src ./src
COPY db ./db
COPY install.sh ./install.sh
COPY skill.md ./skill.md
EXPOSE 3001
USER bun
HEALTHCHECK --interval=30s --timeout=5s --start-period=30s \
  CMD wget -qO- "http://127.0.0.1:${PORT:-3001}/health" > /dev/null || exit 1
CMD ["bun", "run", "start"]
