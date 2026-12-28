FROM --platform=linux/arm64 debian:trixie
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential cmake ninja-build python3 pkg-config libsdl2-dev && rm -rf /var/lib/apt/lists/*
