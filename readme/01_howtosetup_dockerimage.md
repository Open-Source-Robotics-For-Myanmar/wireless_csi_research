# 01 - Docker Image Setup (Ubuntu 26.04 base)

This project uses Docker for testing RuView so host packages/tools are not installed on the host.

## Requested image name

Requested name:

- `romrobotics/wireless_csi_sensing:ubuntu26`

If this image is not available in Docker Hub/local registry, build a local image with the same name using the Dockerfile in this repo.

## Files

- Dockerfile: `../Dockerfile`
- Base image: `ubuntu:26.04`

## What the image includes

The Dockerfile installs only build dependencies needed for RuView v2 (Rust) builds:

- `ca-certificates`, `curl`, `git`
- `build-essential`, `pkg-config`
- `gfortran`, `libopenblas-dev` (for crates that use OpenBLAS/LAPACK)
- `libssl-dev`
- Rust stable toolchain via `rustup` (`rustc`, `cargo`)

No RuView source is baked into the image. Source is mounted at runtime.

## Build the image

Run from the repository root (`wireless_csi_research/`):

```bash
docker build -t romrobotics/wireless_csi_sensing:ubuntu26 -f Dockerfile .
```

## Verify the image

```bash
docker image inspect romrobotics/wireless_csi_sensing:ubuntu26 --format '{{.RepoTags}} {{.Size}}'
docker run --rm romrobotics/wireless_csi_sensing:ubuntu26 bash -lc 'rustc --version && cargo --version'
```

## Notes

- This setup is intended to keep host clean (no host-side Rust/apt dependency install for RuView build).
- The first Rust build inside container will download crates and may take time.
- If Docker cannot pull `ubuntu:26.04`, check Docker/network access first.
