# 02 - Build RuView App with Docker Image

This guide builds/runs RuView using the Docker image `romrobotics/wireless_csi_sensing:ubuntu26`.
All build/run commands are executed inside Docker containers (host is not modified).

## 1. Clone RuView (source only)

From `wireless_csi_research/`:

```bash
git clone --depth 1 https://github.com/ruvnet/RuView.git RuView
```

## 2. Initialize required submodules

RuView v2 uses vendored/submodule dependencies (`vendor/ruvector`, `vendor/rufield`, `v2/crates/worldgraph`, etc.).
Initialize them (source checkout only):

```bash
cd RuView
git submodule update --init --depth 1 --recursive
cd ..
```

## 3. Build the sensing server (inside Docker)

Run from `wireless_csi_research/`:

```bash
docker run --rm -it \
  -v "$PWD/RuView:/work/RuView" \
  -w /work/RuView/v2 \
  romrobotics/wireless_csi_sensing:ubuntu26 \
  cargo build --release -p wifi-densepose-sensing-server
```

Notes:

- First build downloads many Rust crates and can take a long time.
- Build artifacts are written to `RuView/v2/target/` (mounted from host workspace).

## 4. Run sensing server in simulated mode (no WiFi hardware)

This mode uses synthetic CSI data (good for first test):

```bash
docker run --rm -it \
  -p 3000:3000 -p 3001:3001 \
  -v "$PWD/RuView:/work/RuView" \
  -w /work/RuView/v2 \
  romrobotics/wireless_csi_sensing:ubuntu26 \
  ./target/release/sensing-server --source simulated --http-port 3000 --ws-port 3001
```

Then open:

- UI/API: `http://127.0.0.1:3000`

## 5. Optional: quick checks

Check binary after build:

```bash
docker run --rm \
  -v "$PWD/RuView:/work/RuView" \
  -w /work/RuView/v2 \
  romrobotics/wireless_csi_sensing:ubuntu26 \
  ls -lh target/release/sensing-server
```

Check container-side toolchain:

```bash
docker run --rm romrobotics/wireless_csi_sensing:ubuntu26 bash -lc 'rustc --version && cargo --version'
```

## 6. Troubleshooting

- **Submodule/vendor path errors during cargo build**: make sure step 2 completed successfully.
- **Build is slow**: expected on first run (dependency download + compilation).
- **Port already in use**: change host ports, e.g. `-p 13000:3000 -p 13001:3001`.
- **Need to stop a background build container**:

```bash
docker ps
docker stop <container_name>
```

## Scope

This README covers the first Docker-based build/test flow for RuView (`sensing-server`) on `ubuntu:26.04` base image.
ESP32 firmware flashing/hardware CSI capture is a separate step and requires hardware.
