# 04 - ESP32-S3 Node Setup (Placement + Firmware Flash)

ဒီစာရွက်က RuView ကို **demo (simulated)** မဟုတ်ဘဲ **real WiFi CSI sensing** လုပ်ဖို့ ESP32-S3 node တွေကို အခန်းထဲ ဘယ်လိုနေရာချမလဲ၊ firmware ကို Docker သုံးပြီး ဘယ်လိုထည့်မလဲ (flash/provision) ကို ရှင်းပါတယ်။

> မှတ်ချက်
> - အခု workspace မှာ အရင်စမ်းထားတာက `--source simulated` (demo) ဖြစ်ပါတယ်။
> - Real sensing အတွက် ESP32-S3 node + 2.4GHz WiFi + sensing server (တူညီ LAN) လိုပါတယ်။
> - Firmware flashing/provisioning ကို host ပေါ်မှာ tool install မလုပ်ဘဲ Docker နဲ့ပဲ လုပ်နိုင်အောင် ဒီ repo ရဲ့ `romrobotics/wireless_csi_sensing:ubuntu26` image ကို upgrade လုပ်ထားပါတယ် (Python/esptool ထည့်ပြီး)။

---

## 1) ESP32-S3 node တွေကို အခန်းထဲ ဘယ်လိုနေရာချမလဲ

## အခြေခံ principle များ

- **Router/AP (2.4GHz)** က CSI source ဖြစ်ပါတယ်။ ESP32 node တွေက WiFi packets တွေကနေ CSI ကို ဖမ်းယူပြီး sensing server ဆီ UDP နဲ့ ပို့ပါတယ်။
- Node တွေကို လူသွားလာမှု/ထိုင်မှုနေရာကို **ဖြတ်သန်းဖုံးလွှမ်း** (cover) နိုင်အောင် ချပါ။
- **အမြင့် 1.0m - 1.5m** (desk/chest height) က စတင်စမ်းဖို့ ကောင်းတယ်။
- Node တွေကို **တစ်နေရာတည်း စုမထားပါနဲ့**။ ခန်းပတ်လည်/ထောင့်များစွာ ခွဲထားရင် link geometry ကောင်းလာပါတယ်။
- **Metal cabinet, TV နောက်, ရေတိုင်ကီ/အလူမီနီယမ် အတားအဆီးကြီး** နားကပ်မထားပါနဲ့။
- Power supply တည်ငြိမ်အောင် USB power ပေးပါ (အထူးသဖြင့် compact board တွေ ပူနိုင်ပါတယ်)။
- စတင်စမ်းချင်းမှာ node နေရာတွေကို ခဏခဏ မရွှေပါနဲ့ (baseline/calibration ပြောင်းသွားနိုင်ပါတယ်)။

## Setup အဆင့်လိုက် placement

### A. 1 node (ပထမဆုံး စမ်းသပ်ရန် - အလွယ်ဆုံး)

- ESP32-S3 **1 လုံး** ကို room ရဲ့ ဘေးတစ်ဖက်မှာထားပါ။
- Router/AP ကို တခြားဘက်မှာထားပါ (ကြားထဲမှာ လူသွားလာနိုင်အောင်)။
- Sensing server PC သည် တူညီ LAN ထဲရှိရုံပါပဲ (CSI packet က ESP32 -> server ကို UDP ပို့သည်)။

**ရနိုင်တာ:** basic presence/motion စမ်းသပ်ခြင်း
**ကန့်သတ်ချက်:** coverage နည်း, person count/pose/multi-person ကမတည်ငြိမ်နိုင်

### B. 2-3 nodes (ပိုကောင်းတဲ့ basic coverage)

- အခန်းကို ထောင့်/ဘေးများကနေ ဖုံးလွှမ်းအောင် ချပါ။
- ဥပမာ (4m x 5m အခန်း):
  - Node 1: ဘယ်ဘက်နံရံ အလယ် (1.2m အမြင့်)
  - Node 2: ညာဘက်နံရံ အလယ် (1.2m အမြင့်)
  - Node 3: နောက်ဘက်နံရံ အလယ် သို့မဟုတ် ထောင့် (1.2m အမြင့်)
- Router/AP ကို ရှေ့ဘက်/တခြားထောင့်တစ်ခုမှာထားပြီး node တွေနဲ့ ချဲ့ထားပါ။

**ရနိုင်တာ:** presence/motion ပိုတည်ငြိမ်၊ zone coverage ပိုကောင်း

### C. 4-6 nodes (RuView multistatic mesh အကြံပြု)

RuView docs အရ room တစ်ခန်းအတွက် **3-6 ESP32 nodes** ကို multistatic mesh အနေနဲ့ သုံးရင် coverage/robustness ပိုကောင်းပါတယ်။

- Node 4 လုံး ဥပမာ (အခန်း ၄ ဘက်):
  - N1: မြောက်ဘက် နံရံအလယ်
  - N2: အရှေ့ဘက် နံရံအလယ်
  - N3: တောင်ဘက် နံရံအလယ်
  - N4: အနောက်ဘက် နံရံအလယ်
- Node 6 လုံးဆိုရင် ထောင့် 2 ခု ထပ်ထည့်ပါ (cross-link ပိုများမယ်)။
- Node တွေကို အားလုံး တစ်မျက်နှာတည်း မမူဘဲ အခန်းကို ဝိုင်းဖုံးလွှမ်းစေပါ။

**ရနိုင်တာ:** multistatic sensing experiments, ပိုကောင်းတဲ့ coverage/robustness
**သတိ:** pose/vitals/multi-person accuracy က environment + calibration + validation ပေါ်မူတည်ပြီး experimental ဖြစ်နိုင်ပါတယ်။

## Placement checklist

- [ ] Node အားလုံး power ON
- [ ] 2.4GHz WiFi SSID ရှိ
- [ ] Node တွေက router ကို connect လုပ်နိုင်
- [ ] Node တွေက sensing server IP ကို UDP ပို့နိုင် (default port `5005`)
- [ ] Node တွေက sensing area ကို ထောင့်စွာ/မျက်နှာချင်းဆိုင် ဖုံးလွှမ်း
- [ ] လူထိုင်မည့်/လျှောက်မည့်နေရာက link များကြားထဲ ရောက်နေ

---

## 2) Hardware လိုအပ်ချက် (ESP32 firmware flash အတွက်)

- ESP32-S3 board (ပထမဆုံး 1 လုံး)
- USB data cable (charge-only မဟုတ်ရ)
- WiFi router/AP (2.4GHz)
- Linux PC (ဒီ project workspace)
- Docker (ရှိပြီးသား)
- Serial device access (`/dev/ttyACM0` သို့ `/dev/ttyUSB0` စသည်)

Serial port စစ်ရန်:

```bash
ls /dev/ttyACM* /dev/ttyUSB* 2>/dev/null
```

---

## 3) Docker image ကို အဆင့်မြှင့်ပြီး firmware flash/provision အတွက် အသုံးပြုခြင်း

ဒီ repo မှာ ရှိတဲ့ image ကိုပဲ upgrade လုပ်သုံးပါမယ်:

- Image: `romrobotics/wireless_csi_sensing:ubuntu26`
- Dockerfile: `Dockerfile` (repo root)

Upgrade (rebuild) လုပ်ရန် (`wireless_csi_research/` မှာ run ပါ):

```bash
docker build -t romrobotics/wireless_csi_sensing:ubuntu26 -f Dockerfile .
```

ဒီ upgraded image ထဲမှာ firmware flash/provision အတွက် အောက်ပါ tools တွေ ပါဝင်လာပါတယ်:
- `python3`, `pip`
- `esptool` (ESP32 flash tool)
- `pyserial`
- `usbutils`

စစ်ဆေးရန်:

```bash
docker run --rm romrobotics/wireless_csi_sensing:ubuntu26 bash -lc "python3 --version && esptool.py version"
```

---

## 4) Firmware ရယူခြင်း (၂ နည်း)

### နည်း A (အကြံပြု) - RuView release firmware bundle ကို download လုပ်ပြီး flash

Firmware build toolchain (ESP-IDF) မထည့်ဘဲ binary flash လုပ်နိုင်တဲ့ နည်း입니다။

ဥပမာ (host shell မှာ download/extract လုပ်ပြီး folder ကို Docker ထဲ mount လုပ်နိုင်သည်):

```bash
mkdir -p /tmp/ruview_fw
cd /tmp/ruview_fw
# RuView release page မှ သင့် board နဲ့ ကိုက်တဲ့ bundle ကို download လုပ်ပါ
# ဥပမာ ESP32-S3 8MB bundle:
# wget <release-asset-url>
# tar -xzf esp32-csi-node-firmware-8mb.tar.gz
```

> သတိ: S3 firmware ကို C6 ပေါ်မတင်ပါနဲ့။ board/chip နဲ့ ကိုက်တဲ့ bundle ကိုသာ သုံးပါ။

### နည်း B - Source ကနေ firmware build (Docker သုံးပြီး, ESP-IDF image)

Firmware source ကို build လုပ်ချင်ရင် RuView docs အတိုင်း ESP-IDF Docker image နဲ့ build လုပ်ပါ (ဒီအဆင့်က build ပါ၊ flash မဟုတ်သေး):

```bash
docker run --rm \
  -v "$PWD/RuView/firmware/esp32-csi-node:/project" \
  -w /project \
  espressif/idf:v5.4 \
  bash -lc "idf.py set-target esp32s3 && idf.py build"
```

Build output တွေက `RuView/firmware/esp32-csi-node/build/` ထဲ ထွက်ပါမယ်။

> Note: ESP32-S3 DevKitC (display မပါ) အမျိုးအစားအချို့မှာ `sdkconfig.defaults.devkitc` overlay သုံးဖို့ RuView firmware README မှာ သတိပေးထားပါတယ်။ Board အမျိုးအစားပေါ်မူတည်ပြီး README ကိုလိုက်ပါ။

---

## 5) Firmware flash လုပ်ခြင်း (Docker image နဲ့ပဲ)

Flashing လုပ်တဲ့အခါ ESP32 board ကို USB တပ်ထားပြီး serial device ကို container ထဲ pass-through လုပ်ရပါမယ်။

### 5.1 Serial device ကို container ထဲ မြင်ရမမြင်ရ စစ်

```bash
docker run --rm --device=/dev/ttyACM0 \
  romrobotics/wireless_csi_sensing:ubuntu26 \
  bash -lc "ls -l /dev/ttyACM0 && esptool.py --port /dev/ttyACM0 chip_id"
```

`/dev/ttyUSB0` ဖြစ်ရင် path ကို ပြောင်းသုံးပါ။

### 5.2 Release bundle binaries ကို flash (ESP32-S3 8MB ဥပမာ)

Release bundle ကို extract လုပ်ထားတဲ့ folder ကို mount လုပ်ပြီး flash လုပ်ပါ (ဥပမာ `/tmp/ruview_fw`):

```bash
docker run --rm -it \
  --device=/dev/ttyACM0 \
  -v /tmp/ruview_fw:/fw \
  -w /fw \
  romrobotics/wireless_csi_sensing:ubuntu26 \
  esptool.py --chip esp32s3 --port /dev/ttyACM0 --baud 460800 \
    write_flash --flash_mode dio --flash_size 8MB \
    0x0 bootloader.bin \
    0x8000 partition-table.bin \
    0xf000 ota_data_initial.bin \
    0x20000 esp32-csi-node.bin
```

### 5.3 Source build output ကို flash (build/ folder က binaries)

```bash
docker run --rm -it \
  --device=/dev/ttyACM0 \
  -v "$PWD/RuView/firmware/esp32-csi-node:/project" \
  -w /project \
  romrobotics/wireless_csi_sensing:ubuntu26 \
  esptool.py --chip esp32s3 --port /dev/ttyACM0 --baud 460800 \
    write_flash --flash_mode dio --flash_size 8MB \
    0x0 build/bootloader/bootloader.bin \
    0x8000 build/partition_table/partition-table.bin \
    0xf000 build/ota_data_initial.bin \
    0x20000 build/esp32-csi-node.bin
```

> Offset တွေက partition/layout ပေါ်မူတည်နိုင်ပါတယ်။ Release bundle ထဲက README/manifest နဲ့ ကိုက်ညီအောင် သုံးပါ။

---

## 6) WiFi + Target IP provision လုပ်ခြင်း (Docker image နဲ့ပဲ)

Firmware flash ပြီးရင် ESP32 ကို WiFi ချိတ်ပြီး sensing server IP ကို ပြောပေးရပါမယ်။

`<SENSING_SERVER_IP>` = sensing-server run ထားတဲ့ PC ရဲ့ LAN IP (ဥပမာ `192.168.1.20`)

Password ကို command line မှာ တိုက်ရိုက်မထည့်ချင်ရင် password file သုံးပါ (အကြံပြု):

```bash
mkdir -p /tmp/ruview_secrets
printf '%s\n' 'YOUR_WIFI_PASSWORD' > /tmp/ruview_secrets/wifi_pass.txt
chmod 600 /tmp/ruview_secrets/wifi_pass.txt

docker run --rm -it \
  --device=/dev/ttyACM0 \
  -v "$PWD/RuView:/work/RuView" \
  -v /tmp/ruview_secrets:/secrets:ro \
  -w /work/RuView \
  romrobotics/wireless_csi_sensing:ubuntu26 \
  python3 firmware/esp32-csi-node/provision.py \
    --port /dev/ttyACM0 \
    --ssid "YOUR_WIFI_SSID" \
    --password-file /secrets/wifi_pass.txt \
    --target-ip 192.168.1.20 \
    --target-port 5005
```

### Provision ထပ်လုပ်ရာမှာ (additive mode)
RuView provision script က state file ကို သုံးပြီး merge လုပ်နိုင်ပါတယ် (အရင် settings တွေကို မဖျက်ချင်တဲ့အခါ အဆင်ပြေသည်)။
Fresh/reset လုပ်ချင်ရင် `--reset` ကို ထည့်ပါ။

---

## 7) Sensing server ကို ESP32 mode နဲ့ run မယ် (Docker)

ESP32 node(s) က UDP CSI packets ပို့လာမှာဖြစ်လို့ sensing server ကို network-accessible ဖြစ်အောင် run ပါ။

### 7.1 ESP32 UDP ingest လက်ခံဖို့ run command

```bash
docker run --rm -it \
  -p 3000:3000 -p 3001:3001 -p 5005:5005/udp \
  -e RUVIEW_ALLOW_UNAUTHENTICATED=1 \
  -e RUVIEW_UDP_ALLOW=192.168.1.0/24 \
  -v "$PWD/RuView:/work/RuView" \
  -w /work/RuView/v2 \
  romrobotics/wireless_csi_sensing:ubuntu26 \
  ./target/release/sensing-server \
    --source esp32 \
    --http-port 3000 \
    --ws-port 3001 \
    --bind-addr 0.0.0.0 \
    --udp-bind 0.0.0.0
```

`RUVIEW_UDP_ALLOW` ကို သင့် LAN subnet သို့မဟုတ် node IP အတိုင်း ပြောင်းပါ (ဥပမာ `192.168.1.50/32`).

Browser:
- `http://127.0.0.1:3000/ui/`

### 7.2 Auto mode (ESP32 ရှိရင်သုံး၊ မရှိရင် fallback မလုပ်စေချင်ရင် esp32 mode သုံး)

`--source auto` က hardware မတွေ့ရင် အခြေအနေအလိုက် fail/behavior ပြောင်းနိုင်သလို demo/simulated မရောက်ချင်ရင် `--source esp32` ကို ပိုရှင်းပါတယ်။

---

## 8) စစ်ဆေးရန် (Verification)

### Server health

```bash
curl -s http://127.0.0.1:3000/health
```

### UDP port listen ဖြစ်/မဖြစ်

```bash
ss -lunp | grep 5005
```

### ESP32 ဘက်ကနေ packet ရောက်/မရောက် (server host ပေါ်)

```bash
sudo tcpdump -ni any udp port 5005
```

### UI မှာဘာကြည့်မလဲ
- Node/device online ဖြစ်လာခြင်း
- CSI stream/update ဝင်လာခြင်း
- presence/motion metrics ပြောင်းလဲခြင်း

---

## 9) အဖြစ်များတဲ့ ပြဿနာများ

### A) `permission denied` / serial port မဖွင့်ရ
- User ကို `dialout` group ထည့်ရန် (host ပေါ်):
  ```bash
  sudo usermod -aG dialout $USER
  # logout/login ပြန်လုပ်ပါ
  ```
- သို့မဟုတ် container run မှာ device permission ပြဿနာကို စစ်ပါ။

### B) Docker container ထဲ ESP32 မမြင်ရ
- `--device=/dev/ttyACM0` (သို့ `/dev/ttyUSB0`) ထည့်မထားလို့ ဖြစ်တတ်
- Cable က data cable မဟုတ်တာလည်း ဖြစ်နိုင်

### C) Firmware flash ပြီးပေမဲ့ CSI မဝင်
- WiFi SSID/password မှား
- `--target-ip` မှား (sensing server IP မဟုတ်)
- Server က `--source esp32` မဟုတ် / UDP 5005 မဖွင့်
- `RUVIEW_UDP_ALLOW` မကိုက်
- Firewall/Network isolation ရှိ

### D) CSI rate နည်း / မတည်ငြိမ်
- Router/AP channel/traffic အခြေအနေကြောင့် CSI cadence ပြောင်းနိုင်
- Node placement ပြောင်းကြည့်ပါ
- Node နဲ့ router ကြား လူသွားလာ path ကို ပိုရှင်းအောင် စမ်းပါ

### E) Build/flash နည်းလမ်း ရောထွေးခြင်း
- **Firmware build** (source -> .bin): ESP-IDF Docker image (`espressif/idf:v5.4`) နဲ့ လွယ်
- **Firmware flash/provision** (bin -> board): ဒီ repo ရဲ့ upgraded `romrobotics/wireless_csi_sensing:ubuntu26` image နဲ့ လုပ်နိုင်

---

## 10) အကြံပြု အစဉ် (practical)

1. Simulation mode အဆင်ပြေကြောင်း အရင်စစ် (ပြီးแล้ว)
2. ESP32-S3 **1 လုံး** နဲ့ စတင် (presence/motion + UDP stream)
3. Link quality/stability ကောင်းလာမှ 3-6 nodes mesh တိုး
4. Pose/vitals ကို production truth အဖြစ် မယူသေးဘဲ calibration/validation နဲ့ စမ်း

---

## ကိုးကား (Repo ထဲက docs)

- `RuView/firmware/esp32-csi-node/README.md` (flash/provision/build)
- `RuView/docs/user-guide.md` (ESP32-S3 quick start / multistatic / docker UDP notes)
- `RuView/docs/adr/ADR-029-ruvsense-multistatic-sensing-mode.md` (multistatic sensing concept)
