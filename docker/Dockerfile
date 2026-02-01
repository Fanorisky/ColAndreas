# ColAndreas/docker/Dockerfile
FROM ubuntu:18.04

ENV DEBIAN_FRONTEND=noninteractive

# Base deps
RUN apt-get update && apt-get install -y \
    wget \
    build-essential \
    g++-multilib \
    git \
    gnupg \
    software-properties-common \
    && rm -rf /var/lib/apt/lists/*

# Install CMake modern from Kitware
RUN wget -O - https://apt.kitware.com/keys/kitware-archive-latest.asc | apt-key add - \
 && apt-add-repository 'deb https://apt.kitware.com/ubuntu/ bionic main' \
 && apt-get update \
 && apt-get install -y cmake \
 && rm -rf /var/lib/apt/lists/*

# Verify cmake (optional but nice)
RUN cmake --version

# Download dan compile Bullet Physics
WORKDIR /root
RUN wget https://github.com/bulletphysics/bullet3/archive/2.83.5.tar.gz && \
    tar -xzf 2.83.5.tar.gz && \
    rm 2.83.5.tar.gz

WORKDIR /root/bullet3-2.83.5
RUN mkdir build && cd build && \
    export CFLAGS="-m32" && \
    export CXXFLAGS="-m32" && \
    cmake -DBUILD_EXTRAS=OFF \
          -DBUILD_BULLET3=OFF \
          -DBUILD_UNIT_TESTS=OFF \
          -DBUILD_BULLET2_DEMOS=OFF \
          -DBUILD_CPU_DEMOS=OFF \
          -DCMAKE_INSTALL_PREFIX=../output .. && \
    make -j$(nproc) && \
    make install

WORKDIR /root
