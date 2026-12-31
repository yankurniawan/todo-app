FROM public.ecr.aws/docker/library/node:24-trixie-slim
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev
COPY src ./src
RUN mkdir -p /etc/todos && chown node:node /etc/todos
USER node
EXPOSE 3000
CMD ["node", "src/index.js"]
