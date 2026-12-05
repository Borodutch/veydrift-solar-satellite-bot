FROM node:22.23.5-alpine@sha256:4e5e4d771c83a7427bf92fa7706b43a3bb0e0374ff2583319a4af2e46e05e694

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
