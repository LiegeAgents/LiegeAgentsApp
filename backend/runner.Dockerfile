FROM oven/bun:1.5.0-alpine@sha256:7e147893b5d516a55e86dddb9e2613c9ff255533f43d88ae870f5fc86e897645
WORKDIR /app
COPY package.json bun.lock ./
RUN bun install --frozen-lockfile --production
COPY src/runner.ts src/runner-worker.ts ./src/
RUN mkdir /workspace && chown bun:bun /workspace
ENV NODE_ENV=production RUNNER_PORT=3200
USER bun
EXPOSE 3200
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s CMD wget -qO- http://127.0.0.1:3200/health > /dev/null || exit 1
CMD ["bun", "src/runner-worker.ts"]
