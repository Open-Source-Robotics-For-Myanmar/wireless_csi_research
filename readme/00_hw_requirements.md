# 00 - Hardware Requirements (RuView / WiFi CSI Sensing)

This document summarizes what is needed to run RuView well, from demo mode to real WiFi CSI sensing.

## 1. Current setup status (this workspace)

- RuView source: `RuView/` (cloned)
- Docker image: `romrobotics/wireless_csi_sensing:ubuntu26` (local build, Ubuntu 26.04 base)
- Verified mode: **simulated mode** (`sensing-server --source simulated`) inside Docker
- UI checked: `http://127.0.0.1:3000/ui/`

This means the software stack is working for demo/testing, but **no real WiFi CSI hardware is connected yet**.

## 2. Minimum requirements (demo / development, no sensing hardware)

Use this for UI/API/testing with synthetic data.

### Host PC

| Item | Minimum | Recommended |
|---|---:|---:|
| OS | Linux (Ubuntu 18.04+), macOS 10.15+, Windows 10/11 | Latest stable Linux/Ubuntu |
| CPU | 2 cores | 4+ cores |
| RAM | 4 GB | 8+ GB |
| Disk | 5 GB free (source + Docker + build cache) | 15+ GB free |
| Docker | Docker 20+ | Docker 24+ |

### Software/runtime (already handled by Docker in this repo)

- Rust toolchain (`rustc`, `cargo`) inside container
- Build deps inside container (`build-essential`, `pkg-config`, `gfortran`, `libopenblas-dev`, `libssl-dev`)
- No host-side Rust/apt install required for this repo workflow

### What works in this mode

- Sensing server + UI/API/WebSocket
- Simulated CSI stream
- Pipeline/UI development and integration testing

### What does NOT work in this mode

- Real room presence from radio signals
- Real breathing/heartbeat from real CSI
- Real pose estimation from real environment
- Hardware-specific issues (ESP32 UDP, serial flashing, mesh timing)

## 3. Hardware tiers for real sensing (important)

RuView quality depends heavily on the data source.

### Tier A - No extra hardware (RSSI only, coarse)

**Hardware:** any WiFi-capable laptop/PC

- Capability: coarse presence/motion only (RSSI-based, limited)
- Accuracy: low (not full CSI sensing)
- Good for: basic connectivity/demo checks
- Not good for: vitals, pose, reliable occupancy analytics

### Tier B - ESP32 CSI nodes (recommended entry for real CSI)

**Hardware:** ESP32-S3 (production target) or ESP32-C6 (research target)

| Item | Minimum | Recommended for better results |
|---|---:|---:|
| CSI nodes | 1 node | 3-6 nodes (mesh/multistatic) |
| Node type | ESP32-S3 | ESP32-S3 (stable target) |
| WiFi band | 2.4 GHz | 2.4 GHz with stable router/AP |
| Host machine | PC running sensing server | Dedicated mini PC / always-on host |
| Network | same LAN | stable LAN, low packet loss |

**Typical use/capabilities (real CSI, but still environment-dependent):**
- Presence/motion detection
- Breathing/heartbeat estimation (experimental, needs calibration/reference)
- Better sensing when node placement and RF environment are good

**Important limitations (from RuView docs):**
- ESP32 mesh (3-6 boards): good for presence/motion/vital-sign heuristics
- Live 17-keypoint pose is **not yet a validated capability** in the default live path
- Vital signs are **not medical measurements**

### Tier C - ESP32 multistatic mesh (advanced sensing)

**Recommended when you want stronger sensing coverage/robustness**

- 3-6 ESP32 nodes (or more for experiments)
- 1 aggregator/host PC for sensing-server
- Proper node placement (room coverage / line-of-sight diversity)
- Stable UDP network path to host (default CSI UDP port 5005)

**Benefits:**
- Better spatial coverage
- Better robustness than single-node setup
- Enables multistatic/TDM-style experiments

### Tier D - WiFi NIC CSI (Linux, research/advanced)

**Hardware:** Intel 5300 / Atheros AR9580 (or compatible CSI-capable NIC)

- Capability: full CSI (MIMO), Linux only
- Needs: compatible laptop/driver/toolchain and more setup effort
- Good for: research-grade CSI experiments

## 4. ESP32 hardware details (if you choose real CSI)

## 4.1 Board options

| Board | Status | Notes |
|---|---|---|
| ESP32-S3 | Production target | Best first choice |
| ESP32-C6 | Research target (Wi-Fi 6 / 802.15.4 features in project roadmap) | Supported by firmware project, but treat as research/target-specific |
| ESP32-C5 | Experimental candidate | Not fully qualified for stable sensing cadence/accuracy |

## 4.2 Firmware flashing / dev tools (for ESP32 path)

- USB data cable (not charge-only)
- ESP32 USB-UART driver (e.g. CP210x, depending on board)
- `esptool` / Python for flashing/provisioning (can be run on a dev machine; flashing is separate from server host)
- Docker (for reproducible firmware build, recommended by RuView docs)

## 4.3 Network requirements (ESP32 -> sensing server)

- ESP32 nodes and sensing-server host must reach each other over IP network
- UDP port for CSI stream reachable (default `5005/udp`)
- Known host IP to provision into ESP32 nodes
- Stable WiFi (2.4 GHz) and router

## 5. Optional hardware (feature-specific)

These are **not required** to start, only for specific features:

| Optional hardware | Purpose |
|---|---|
| mmWave sensor (project-supported modules, feature-specific) | Sensor fusion / presence augmentation experiments |
| Camera (for supervised training workflows) | Ground-truth data collection / training pipeline (not required for inference demo) |
| Cognitum Seed / edge module hardware | Edge intelligence / persistent local AI workflows (project-specific) |
| Multiple ESP32s + calibrated placement rig | Better multistatic experiments / reproducible data collection |

## 6. Recommended practical setups

### Setup 1 - "I just want to test now" (current)

- 1 PC + Docker
- No ESP32
- Run `simulated` mode
- Use for UI/API/software validation

### Setup 2 - "I want real CSI sensing (basic)"

- 1x ESP32-S3
- 1x WiFi router (2.4 GHz)
- 1x host PC (Docker/RuView sensing server)
- Same LAN, UDP 5005 reachable

### Setup 3 - "I want better real sensing results"

- 3-6x ESP32-S3 nodes
- 1x stable 2.4 GHz WiFi network
- 1x always-on host PC (Linux recommended) for sensing-server
- Planned node placement + calibration/testing time

## 7. Software/hardware checklist before moving beyond simulation

- [ ] Docker image built: `romrobotics/wireless_csi_sensing:ubuntu26`
- [ ] `sensing-server` builds in container
- [ ] Simulated UI works (`/ui/`)
- [ ] Decide sensing target: presence only / vitals / multistatic research
- [ ] Buy/select ESP32-S3 board(s)
- [ ] Confirm WiFi router and LAN reachability
- [ ] Confirm UDP 5005 path from node to host
- [ ] Plan node placement and power (USB adapters/cables)

## 8. Reality check (to avoid wrong expectations)

- "Running in Docker" does **not** mean real sensing is active.
- Real sensing quality depends on hardware, node placement, RF noise, room layout, and calibration.
- RuView is strong for sensing experiments, but some features (especially live pose/vitals) should be treated as experimental unless validated in your environment.

## 9. Suggested next step for this project

If the goal is real CSI testing (not only simulation), start with:

1. **1x ESP32-S3** + existing WiFi router
2. Flash/provision firmware and stream CSI to the sensing server
3. Validate presence/motion first
4. Add more nodes (3-6) only after single-node pipeline is stable
