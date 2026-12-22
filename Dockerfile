FROM node:26-trixie-slim AS node

FROM node AS app
WORKDIR /app
COPY package.json package-lock.json tsconfig.json ./
RUN npm ci
COPY src src
RUN npx tsc && npm prune --omit=dev

FROM debian:trixie-slim AS stockfish
ARG STOCKFISH_VERSION=sf_7
ARG STOCKFISH_ARCH=x86-64-modern
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl g++ make && rm -rf /var/lib/apt/lists/*
WORKDIR /build
RUN curl -fsSL https://github.com/official-stockfish/Stockfish/archive/refs/tags/${STOCKFISH_VERSION}.tar.gz | tar xz --strip-components=1
RUN make -C src build ARCH=${STOCKFISH_ARCH} -j"$(nproc)" && make -C src install PREFIX=/usr/local

FROM python:3.13-slim-trixie
RUN apt-get update && apt-get install -y --no-install-recommends libatomic1 && rm -rf /var/lib/apt/lists/*
COPY requirements.txt /tmp/requirements.txt
RUN python -m venv /opt/venv && /opt/venv/bin/pip install --no-cache-dir -r /tmp/requirements.txt
COPY --from=node /usr/local/bin/node /usr/local/bin/node
COPY --from=stockfish /usr/local/bin/stockfish /usr/local/bin/stockfish
WORKDIR /app
COPY --from=app /app/node_modules node_modules
COPY --from=app /app/dist dist
COPY package.json config.base.json ./
COPY ChessReanalysis ChessReanalysis
RUN mkdir /data && chown 10001:10001 /data
ENV NODE_ENV=production \
    PYTHONUNBUFFERED=1 \
    CR_PYTHON_BIN=/opt/venv/bin/python \
    CR_ENGINE_PATH=/usr/local/bin/stockfish \
    CR_DATA_DIR=/data
USER 10001:10001
CMD ["node", "dist/index.js"]
