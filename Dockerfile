FROM ubuntu:24.04 AS build

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    ca-certificates \
    cmake \
    libssl-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace
COPY . .

RUN cmake -S Library/paho.mqtt.c -B /tmp/paho-build \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_INSTALL_PREFIX=/usr/local \
    -DPAHO_WITH_SSL=ON \
    -DPAHO_BUILD_SHARED=OFF \
    -DPAHO_BUILD_STATIC=ON \
    -DPAHO_BUILD_SAMPLES=OFF \
    -DPAHO_ENABLE_TESTING=OFF \
    -DPAHO_ENABLE_CPACK=OFF \
    && cmake --build /tmp/paho-build --parallel \
    && cmake --install /tmp/paho-build

RUN cmake -S . -B /tmp/power-meter-build -DCMAKE_BUILD_TYPE=Release \
    && cmake --build /tmp/power-meter-build --parallel

FROM ubuntu:24.04 AS runtime

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    libssl3 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace
COPY --from=build /tmp/power-meter-build/main /usr/local/bin/power-tag
COPY run.sh /usr/local/bin/power-tag-entrypoint

RUN chmod +x /usr/local/bin/power-tag-entrypoint

ENTRYPOINT ["/usr/local/bin/power-tag-entrypoint"]
