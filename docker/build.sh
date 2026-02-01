#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
IMAGE_NAME="colandreas-builder"

echo "Building ColAndreas..."

echo "Building Docker image..."
docker build -t $IMAGE_NAME $PROJECT_ROOT/docker

echo "Compiling..."
docker run --rm \
    -v "$PROJECT_ROOT:/workspace" \
    -w /workspace \
    $IMAGE_NAME \
    sh -c "
        rm -rf build &&
        mkdir build &&
        cd build &&
        export CFLAGS='-m32' &&
        export CXXFLAGS='-m32' &&
        cmake -DCMAKE_BUILD_TYPE=Release \
              -DBULLET_ROOT=/root/bullet3-2.83.5/output \
              -DCOLANDREAS_STATIC=ON .. &&
        make -j\$(nproc)
    "

echo "Build completed! File saved > $PROJECT_ROOT/build/"
