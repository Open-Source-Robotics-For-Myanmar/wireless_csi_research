FROM ubuntu:26.04

ENV DEBIAN_FRONTEND=noninteractive
ENV CARGO_HOME=/opt/cargo
ENV RUSTUP_HOME=/opt/rustup
ENV PATH=/opt/cargo/bin:$PATH
ENV PIP_BREAK_SYSTEM_PACKAGES=1

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates curl git build-essential pkg-config \
    gfortran libopenblas-dev libssl-dev \
    python3 python3-pip python3-venv python3-serial \
    usbutils \
    && rm -rf /var/lib/apt/lists/*

# ESP32 flashing/provisioning tools (used inside container)
RUN python3 -m pip install --no-cache-dir --upgrade pip \
    && python3 -m pip install --no-cache-dir esptool==4.8.1 \
    && esptool.py version || esptool version || true

# Install Rust toolchain (stable) via rustup
RUN curl https://sh.rustup.rs -sSf | sh -s -- -y --default-toolchain stable --profile minimal \
    && rustc --version && cargo --version

WORKDIR /work
