FROM node:22-bookworm-slim
WORKDIR /app
COPY doom-karts-server.cjs THIRD-PARTY-LICENSES.txt ./
ENV NODE_ENV=production PORT=8080
USER node
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=5s CMD node -e "fetch('http://127.0.0.1:' + process.env.PORT + '/health').then(r => { if (!r.ok) process.exit(1) }).catch(() => process.exit(1))"
CMD ["node", "doom-karts-server.cjs"]
