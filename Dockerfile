FROM node:22-alpine

WORKDIR /app
COPY app.js config.js ./

# Retrait de npm et npx : inutiles a l'execution, ils portent les dernieres CVE CRITICAL.
# Removal of npm and npx: not needed at runtime, they carry the last CRITICAL CVEs.
RUN rm -rf /usr/local/lib/node_modules/npm /usr/local/bin/npm /usr/local/bin/npx

USER node
EXPOSE 3000
CMD ["node", "app.js"]
