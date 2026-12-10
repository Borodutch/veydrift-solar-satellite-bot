FROM node:22.24.0-alpine@sha256:2dcba0c1231f6aeb65339ab6c76a46f4c1e5f697de5a48243abdcbf50edbc498

WORKDIR /app
COPY package*.json ./
RUN --mount=type=cache,target=/root/.npm npm ci --omit=dev
# The bot runs on plain node, so drop the image's bundled npm: its dependencies
# carry CVEs that no Node 22 release fixes.
RUN rm -rf /usr/local/lib/node_modules/npm /usr/local/bin/npm /usr/local/bin/npx
COPY src ./src
RUN mkdir .state /handover && chown node:node .state /handover

USER node
CMD ["node", "src/index.js"]
