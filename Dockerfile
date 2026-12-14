FROM ubuntu:24.04

ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
	tzdata git make gdb \
	libbsd-dev libc6-dev gcc-multilib linux-libc-dev \
	pkg-config libfuse2 libfuse-dev fuse \
	&& rm -rf /var/lib/apt/lists/*

WORKDIR /fisopfs
