# Build-only container for Buildrum (Linux).
# Usage: docker build -t buildrum .
FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
        g++ make \
        libsdl2-dev libsdl2-image-dev libsdl2-mixer-dev libsdl2-ttf-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /buildrum
COPY . .
RUN ln -s build/linux/Makefile . && make
