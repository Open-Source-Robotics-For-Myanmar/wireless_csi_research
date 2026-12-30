FROM ubuntu:26.04

ENV DEBIAN_FRONTEND=noninteractive
ENV CARGO_HOME=/opt/cargo
ENV RUSTUP_HOME=/opt/rustup
ENV PATH=/opt/cargo/bin:$PATH

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates curl git build-essential pkg-config \
    gfortran libopenblas-dev libssl-dev \
    && rm -rf /var/lib/apt/lists/*

# Install Rust toolchain (stable) via rustup
RUN curl https://sh.rustup.rs -sSf | sh -s -- -y --default-toolchain stable --profile minimal \
    && rustc --version && cargo --version

WORKDIR /work
