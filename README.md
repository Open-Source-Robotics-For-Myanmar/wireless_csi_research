# Wireless Wi-Fi CSI Research

ဤ repository သည် ESP32 နှစ်လုံးနှင့် လက်ရှိ Wi-Fi ကွန်ရက်ကို အသုံးပြုပြီး Channel State Information (CSI) ကို ဖမ်းယူ၊ ကြည့်ရှု၊ မှတ်တမ်းတင်ကာ sensing စမ်းသပ်မှုများ ပြုလုပ်ရန်အတွက် သုတေသနစာတမ်းများနှင့် လက်တွေ့လုပ်ငန်းစဉ်ကို စုစည်းထားသည်။ `research/` ထဲရှိ PDF များသည် မူရင်းထုတ်ဝေသူ/စာရေးသူများ၏ မူပိုင်ခွင့်အောက်တွင် ရှိသည်။ ပြန်လည်ဖြန့်ဝေမည်ဆိုပါက သက်ဆိုင်ရာလိုင်စင်ကို အရင်စစ်ဆေးပါ။

## စုစည်းထားသော စာတမ်းများ

| ဖိုင် | စာတမ်း | ဘာကြောင့်ဖတ်သင့်သလဲ |
|---|---|---|
| [`research/yang-zhou-liu-2013-rssi-to-csi.pdf`](research/yang-zhou-liu-2013-rssi-to-csi.pdf) | Zheng Yang, Zimu Zhou, Yunhao Liu, “From RSSI to CSI: Indoor Localization via Channel Response,” ACM Computing Surveys, 2013. | CSI နှင့် RSSI ကွာခြားချက်၊ CSI ကို indoor localization အတွက် အသုံးချနိုင်ပုံ၏ အခြေခံသုံးသပ်ချက်။ စတင်ဖတ်ရန် သင့်တော်သည်။ |
| [`research/qian-et-al-2018-widar2.pdf`](research/qian-et-al-2018-widar2.pdf) | Kun Qian et al., “Widar2.0: Passive Human Tracking with a Single Wi-Fi Link,” ACM MobiSys, 2018. | Wi-Fi link တစ်ခုမှ လူ၏ လှုပ်ရှားမှုကို ခြေရာခံရန် Doppler/CSI အချက်အလက်ကို သုံးထားသည်။ ရိုးရိုး packet capture ထက် sensing algorithm ဘယ်လိုတိုးတက်လာသည်ကို လေ့လာရန်။ |
| [`research/zheng-et-al-2019-widar3.pdf`](research/zheng-et-al-2019-widar3.pdf) | Yue Zheng et al., “Zero-Effort Cross-Domain Gesture Recognition With Wi-Fi,” ACM MobiSys, 2019 (Widar3.0). | နေရာ၊ ဦးတည်ချက်နှင့် ပတ်ဝန်းကျင် ပြောင်းလဲမှုကြား gesture recognition ကို ပိုမိုအသုံးချနိုင်ရန် Body-coordinate Velocity Profile (BVP) ကို ဖော်ထုတ်ထားသည်။ |
| [`research/zhang-et-al-2023-slnet.pdf`](research/zhang-et-al-2023-slnet.pdf) | Zheng Yang et al., “SLNet: A Spectrogram Learning Neural Network for Deep Wireless Sensing,” USENIX NSDI, 2023. | CSI-derived spectrogram များနှင့် complex-valued learning ကို အသုံးပြုသည့် ခေတ်သစ်နည်းလမ်း။ ရိုးရှင်းသော feature baseline နောက်မှ ဖတ်ရန်။ |
| [`research/chi-et-al-2022-wi-drone.pdf`](research/chi-et-al-2022-wi-drone.pdf) | Guoxuan Chi et al., “Wi-Drone: Wi-Fi-based 6-DoF Tracking for Indoor Drone Flight Control,” ACM MobiSys, 2022. | Wi-Fi sensing ကို 6-DoF tracking နှင့် control အထိ ချဲ့ထွင်ပြထားသည့် ရှေ့တန်းနမူနာ။ သာမန် ESP32 စမ်းသပ်မှုနှင့် hardware/algorithm ရှုပ်ထွေးမှုကွာခြားပုံကို နှိုင်းယှဉ်ရန်။ |

စာတမ်းများကို အထက်ပါအစဉ်အတိုင်း ဖတ်ပါ။ ပထမစာတမ်းက အခြေခံအယူအဆကို ပေးပြီး၊ Widar2/3 က လူလှုပ်ရှားမှုဆိုင်ရာ ရလဒ်များကို၊ SLNet နှင့် Wi-Drone က နောက်ပိုင်းပိုမိုအဆင့်မြင့်သော နည်းလမ်းများကို ပြသည်။

## ယခင်အလုပ်များက ပြသထားသည်

- **CSI သည် RSSI ထက် အသေးစိတ်သည်။** CSI သည် OFDM subcarrier အလိုက် channel response ၏ amplitude နှင့် phase အချက်အလက်ကို ပေးနိုင်သဖြင့် လူလှုပ်ရှားမှုကဲ့သို့ အသေးစား channel ပြောင်းလဲမှုများကို လေ့လာနိုင်သည်။ သို့သော် အချက်အလက်ပိုများခြင်းသည် ရလဒ်အလိုအလျောက်ကောင်းမည်ဟု မဆိုလိုပါ။
- **Widar2.0** သည် commodity Wi-Fi link တစ်ခုမှ passive human tracking ကို ပြသခဲ့သည်။ **Widar3.0** သည် BVP ကို အသုံးပြုပြီး domain မတူသည့်နေရာများအကြား gesture recognition ကို ပိုမိုရွှေ့ပြောင်းအသုံးချနိုင်ကြောင်း ပြသခဲ့သည်။ “နေရာတိုင်းတွင် သုညအလုပ်ဖြင့် အတိအကျအောင်မြင်သည်” ဟု အဓိပ္ပာယ်မယူသင့်ပါ။ အခြားပတ်ဝန်းကျင်တွင် ထပ်မံစမ်းသပ်မှု လိုအပ်ဆဲဖြစ်သည်။
- **SLNet** က wireless sensing အတွက် spectrogram နှင့် complex-valued neural network သုံးသည့် နည်းလမ်းကို တင်ပြထားသည်။ **Wi-Drone** က Wi-Fi ဖြင့် drone ၏ 6-DoF tracking ကို စမ်းသပ်ခဲ့သည်။ ယင်းတို့သည် စွမ်းဆောင်ရည်တိုးတက်နိုင်ကြောင်း ပြသသော်လည်း ESP32 နှစ်လုံးပေါ်တွင် တိုက်ရိုက်ပြန်လုပ်နိုင်မည်ဟု မဆိုလိုပါ။ အဆိုပါစာတမ်းများတွင် ပိုမိုစနစ်တကျ စမ်းသပ်ထားသော စက်ပစ္စည်းနှင့် signal-processing pipeline လိုအပ်သည်။
- **Espressif ESP-CSI project** တွင် ESP32 CSI receive/send ဥပမာ၊ router မှ CSI ဖမ်းယူခြင်း၊ data parse လုပ်ရန် tool များနှင့် human activity detection demo ရှိသည်။ ၎င်းသည် စမ်းသပ်မှုစတင်ရန် အလွန်အသုံးဝင်သော်လည်း မိမိသုံးမည့် chip၊ ESP-IDF version၊ router နှင့် channel အပေါ် အကျိုးရလဒ်ကို ကိုယ်တိုင်စစ်ဆေးရမည်။

### မဖြေရှင်းရသေးသော အခက်အခဲများ

- **ပတ်ဝန်းကျင်ပြောင်းလဲမှု:** နေရာ၊ လူ၏ ဦးတည်ချက်/အကွာအဝေး၊ ပရိဘောဂနှင့် အခြားလူများက multipath ကို ပြောင်းစေပြီး model ၏ domain shift ဖြစ်စေသည်။
- **စက်ပစ္စည်းနှင့် firmware ကွာခြားမှု:** Chip မော်ဒယ်၊ antenna၊ ESP-IDF version၊ Wi-Fi channel/bandwidth နှင့် CSI format မတူလျှင် data များ တိုက်ရိုက်နှိုင်းယှဉ်ရန် ခက်နိုင်သည်။ Phase data တွင် hardware/packet ဆိုင်ရာအမှားများ ပါနိုင်သည်။
- **Packet နှင့် interference:** Packet ပျောက်ခြင်း၊ ရောက်ချိန်မညီခြင်း၊ အနီးအနား Wi-Fi traffic နှင့် channel ပြောင်းခြင်းတို့ကို မှတ်တမ်းတင်မထားပါက ရလဒ်ကို ပြန်လည်ထုတ်လုပ်ရန် ခက်သည်။
- **Dataset နှင့် evaluation:** Label မမှန်ခြင်း၊ class မညီမျှခြင်း၊ train/test ကို packet များအလိုက်သာ ကျပန်းခွဲ၍ တူညီသည့် session/person ပါသွားခြင်းက accuracy ကို အတုအယောင်မြင့်စေနိုင်သည်။ လူ၊ session သို့မဟုတ် နေရာအလိုက် သီးခြားခွဲစမ်းသပ်ပါ။
- **အထွေထွေသုံးနိုင်မှုနှင့် privacy:** လူတစ်ဦး၊ အခန်းတစ်ခန်းတွင်သာ ကောင်းသောရလဒ်ရခြင်းသည် အများသုံးပတ်ဝန်းကျင်တွင် အောင်မြင်သည်ဟု မဆိုလိုပါ။ CSI သည် လူရှိမှု/လှုပ်ရှားမှုကို ခန့်မှန်းနိုင်သောကြောင့် စမ်းသပ်သူ၏ သဘောတူညီချက်၊ data အနည်းဆုံးသိမ်းဆည်းမှုနှင့် ရှင်းလင်းသော အသုံးပြုရည်ရွယ်ချက် လိုအပ်သည်။

## ESP32 နှစ်လုံးဖြင့် လေ့လာပြီး တည်ဆောက်ရန် အစီအစဉ်

### အဆင့် ၁: ရည်မှန်းချက်နှင့် စမ်းသပ်မှုကို သတ်မှတ်ပါ

ပထမဆုံးလုပ်ဆောင်ချက်ကို **လှုပ်ရှားမှုရှိ/မရှိ ခွဲခြားခြင်း** သို့မဟုတ် **တည်ငြိမ်နေခြင်း/လမ်းလျှောက်ခြင်း/လက်ဝှေ့ယမ်းခြင်း** ကဲ့သို့ class ၂–၃ ခုသာ သတ်မှတ်ပါ။ အစမှာ လူကိုခွဲခြားသိရှိခြင်း၊ အကွာအဝေးကို စင်တီမီတာအတိအကျတိုင်းခြင်း သို့မဟုတ် gesture အများအပြားကို ရည်မှန်းခြင်း မလုပ်ပါနှင့်။ မေးခွန်းတစ်ခုနှင့် တိုင်းတာချက်တစ်စုကိုသာ စတင်သတ်မှတ်ပါ။ ဥပမာ:

- CSI receiver ပေါ်တွင် packet count, packet loss နှင့် CSI ကို အချိန်လိုက် graph ပြပါ။
- နောက်တစ်ဆင့်တွင် လှုပ်ရှားမှု ရှိ/မရှိကို ခွဲခြားပြီး သီးခြားစမ်းသပ် session များတွင် confusion matrix, precision/recall ကို တိုင်းပါ။

### အဆင့် ၂: အခြေခံကို လေ့လာပါ

1. **Wi-Fi/OFDM:** channel, bandwidth, subcarrier, packet, RSSI နှင့် multipath အခြေခံကို လေ့လာပါ။
2. **CSI:** raw CSI အတွဲ I/Q သို့မဟုတ် complex value၊ subcarrier အလိုက် amplitude/phase နှင့် packet metadata ကို နားလည်ပါ။ CSI က “ပတ်ဝန်းကျင်တိုင်းတာချက်” မဟုတ်ဘဲ ပေးပို့/လက်ခံထားသော packet တစ်ခုစီအတွက် channel တုံ့ပြန်ချက်ဖြစ်သည်။
3. **Signal processing:** amplitude ထုတ်ယူခြင်း, phase unwrap လုပ်ခြင်း (လိုအပ်မှ), outlier/packet gap စစ်ခြင်း, moving-average သို့မဟုတ် band-pass filter အသုံးပြုခြင်းကို ရိုးရှင်းသော notebook တွင် စမ်းပါ။
4. **Evaluation:** label, baseline, confusion matrix, precision/recall, session/person split နှင့် စမ်းသပ်မှု ပြန်လည်လုပ်ဆောင်နိုင်ရေး အခြေခံများကို လေ့လာပါ။

### အဆင့် ၃: Hardware နှင့် software ကို တည်ငြိမ်အောင်လုပ်ပါ

- ESP32 board နှစ်ခု၏ တိကျသော မော်ဒယ်/antenna ကို မှတ်တမ်းတင်ပါ။ Espressif ၏ [ESP-CSI example](https://github.com/espressif/esp-csi) မှ `csi_send`/`csi_recv` သို့မဟုတ် လက်ရှိ router topology နှင့် ကိုက်ညီသော example ကို အရင် build/flash လုပ်ပါ။ ကိုယ့် ESP-IDF release နှင့် board အတွက် example README, CSI API support ကို စစ်ပါ။
- စတင်စမ်းသပ်မှုတွင် တစ်ခုကို packet sender, တစ်ခုကို CSI receiver အဖြစ် သတ်မှတ်ပါ။ ရနိုင်သော router ရှိလျှင် သီးခြားပြန်စမ်းရန် router-sender/ESP32-receiver topology ကိုလည်း စမ်းနိုင်သည်။ နှစ်မျိုးကို တစ်ပြိုင်နက်မရောပါနှင့်။
- Receiver callback မှ raw CSI နှင့် metadata ကို ရယူပါ။ အနည်းဆုံး timestamp, sequence number, source/destination MAC (ရရှိနိုင်သည့်အတိုင်း), RSSI, channel, noise floor နှင့် CSI raw value များကို host သို့ ထုတ်ပါ။ `esp_wifi_set_csi_config`, CSI receive callback/enable API များကို ကိုယ့် ESP-IDF version ၏ documentation နှင့် တိုက်ဆိုင်စစ်ဆေးပါ။
- အစပိုင်းတွင် USB serial မှတစ်ဆင့် laptop သို့ ပို့ခြင်းက အလွယ်ကူဆုံးဖြစ်သည်။ နောက်ပိုင်း လိုအပ်ပါက UDP/Wi-Fi stream ကို ထည့်ပါ။ CSI packet ကို လျှော့ချခြင်း သို့မဟုတ် ပြုပြင်ခြင်းပြုပါက raw data မဟုတ်ကြောင်း မှတ်သားပါ။
- ESP-IDF version, board ID, Wi-Fi channel/bandwidth, sender rate, ESP တပ်ဆင်ထားသည့်နေရာ/ဦးတည်ချက်နှင့် စမ်းသပ်မှုအခြေအနေကို အတူသိမ်းပါ။

### အဆင့် ၄: အချက်အလက်စုဆောင်းခြင်းနှင့် Visualization app

Desktop prototype ကို Python အသုံးပြုပြီး အောက်ပါအစိတ်အပိုင်းများဖြင့် စတင်ပါ: serial reader, CSI decoder, real-time plot, CSV logger နှင့် session/label control. ပထမဦးစွာ data pipeline ကို command-line သို့မဟုတ် notebook ဖြင့် စစ်ဆေးပြီးမှ UI framework ကို ရွေးချယ်ပါ။

- တ raw အချက်အလက်နှင့် ပြုပြင်ပြီးအချက်အလက်ကို သီးခြားသိမ်းပါ။ CSV/JSONL တစ်ခုချင်းတွင် session ID, label, timestamp, sequence, RSSI, channel, CSI array, board/firmware config ထည့်ပါ။
- App တွင် packet rate, dropped packet, RSSI နှင့် subcarrier amplitude ကို ပြပါ။ အချက်အလက်နည်း/ပြတ်တောက်နေချိန်တွင် အမှားအခြေအနေကို ရှင်းလင်းစွာပြပါ။
- အရင်ဆုံး “Replay” mode ဖြင့် အရင်သိမ်းထားသော CSI ကို ပြန်ဖွင့်ပါ။ ထို့နောက် “Live capture” ထည့်ပါ။ ၎င်းက app bug နှင့် radio capture အတက်အကျကို သီးခြားစစ်ဆေးနိုင်စေသည်။
- စမ်းသပ်သူ၊ session၊ နေရာ၊ ဦးတည်ချက်၊ ပတ်ဝန်းကျင်အပြောင်းအလဲကို ခွင့်ပြုချက်ဖြင့် မှတ်တမ်းတင်ပါ။ Label ကို စတင်ချိန်/ပြီးဆုံးချိန်နှင့် ချိတ်ဆက်ပါ။

### အဆင့် ၅: စမ်းသပ်မှုကို ထိန်းချုပ်ပြီး baseline တည်ဆောက်ပါ

1. လူမရှိသော အခန်းတွင် ၅–၁၀ မိနစ် CSI ဖမ်းပြီး noise, packet rate နှင့် packet loss ကို baseline အဖြစ် သတ်မှတ်ပါ။
2. ESP32 နှစ်ခု၏ နေရာ၊ အမြင့်၊ antenna ဦးတည်ချက်၊ Wi-Fi channel/bandwidth နှင့် sender packet rate ကို သတ်မှတ်ပြီး အားလုံးမှတ်တမ်းတင်ပါ။ ပထမစမ်းသပ်မှုများတွင် တစ်ကြိမ်လျှင် variable တစ်ခုသာ ပြောင်းပါ။
3. စမ်းသပ်မှုအမျိုးအစားတစ်ခုစီကို အကြိမ်များစွာနှင့် session မတူအောင် စုဆောင်းပါ။ အခန်း/လူ/ဦးတည်ချက်တစ်ခုတည်းပေါ် အားလုံးမမှီပါစေနှင့်။
4. မော်ဒယ်မတိုင်မီ ရိုးရှင်းသော baseline ထည့်ပါ: RSSI-only threshold, CSI amplitude variance/energy, ထို့နောက် Logistic Regression သို့မဟုတ် Random Forest. Deep learning ကို data ပိုများပြီး baseline ထက် တကယ်တိုးတက်မှ စမ်းပါ။
5. Train/validation/test ကို packet အဆင့် ကျပန်းခွဲမည့်အစား session အလိုက် ခွဲပါ။ အသစ်သော session/နေရာတွင် စွမ်းဆောင်ရည်ကို သီးခြားအစီရင်ခံပါ။ Accuracy တစ်ခုတည်းမဟုတ်ဘဲ confusion matrix, precision, recall, F1, false-alarm rate ကိုလည်း ထုတ်ပါ။

### အဆင့် ၆: တိုးချဲ့ခြင်းနှင့် သုတေသနအစီရင်ခံခြင်း

Baseline တည်ငြိမ်ပြီးနောက် ပတ်ဝန်းကျင်အသစ်၊ အကွာအဝေး/ဦးတည်ချက်အသစ်၊ လူအသစ် သို့မဟုတ် gesture အသစ်ကို **တစ်ခုစီ** ထည့်ပြီး generalization ကို စမ်းသပ်ပါ။ အကျိုးရှိပါက Doppler/spectrogram, BVP စသည့် Widar နည်းလမ်းများကို လေ့လာပါ။ စမ်းသပ်မှုတစ်ခုစီတွင် ရည်မှန်းချက်၊ hardware/software version, setup, dataset ခွဲပုံ, metric, failure case နှင့် ပြန်လုပ်နိုင်ရန် လိုအပ်သောဖိုင်များကို မှတ်တမ်းတင်ပါ။

## အကြံပြုထားသော ပထမဆုံး milestone များ

1. `csi_recv` example ကို ကိုယ့် board ပေါ်တွင် အလုပ်လုပ်စေပြီး serial output ထဲ CSI packet များရောက်ကြောင်း စစ်ပါ။
2. Sender/receiver တည်ငြိမ်သော setup ဖြင့် ၁၀ မိနစ် capture, CSV သိမ်းဆည်းမှုနှင့် replay/plot လုပ်နိုင်ပါစေ။
3. လူမရှိ/လူလှုပ်ရှား data ကို သီးခြား session အနည်းဆုံးအချို့တွင် စုဆောင်းပြီး packet loss နှင့် false alarm ကို စစ်ပါ။
4. ရိုးရှင်းသော feature baseline ကို session-separated test set ပေါ်တွင် တိုင်းပါ။ ရလဒ်က baseline ထက် မတိုးတက်သေးလျှင် neural network မထည့်ဘဲ capture/label/setup ကို ပြန်စစ်ပါ။

## မူရင်းအရင်းအမြစ်များ

- Espressif, [ESP-CSI source, examples and guidance](https://github.com/espressif/esp-csi)
- Espressif, [ESP-IDF Wi-Fi CSI guide](https://docs.espressif.com/projects/esp-idf/en/latest/esp32/api-guides/wifi.html#wi-fi-channel-state-information)
- Tsinghua, [Widar project, dataset and publications](https://tns.thss.tsinghua.edu.cn/widar3.0/)
- Tsinghua, [Widar3.0 dataset paper and data page](https://ieee-dataport.org/open-access/widar-30-wifi-based-activity-recognition-dataset)