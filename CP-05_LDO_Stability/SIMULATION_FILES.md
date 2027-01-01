# CP05 — LTspice dosyaları

11 ayrı ASC kaynak dosyası, tek bir eğitim devresinin adım adım geliştirilmesini korur. Aynı dosyanın üzerine yazılmamıştır.

| Dosya | Amaç | Kanıt |
|---|---|---|
| [WP01_01_OperatingPoint.asc](WP01/WP01_01_OperatingPoint.asc) | 5 V / 3.3 V DC çalışma noktası | Evidence/WP01_01_OperatingPoint.webp |
| [WP01_02_InputSweep.asc](WP01/WP01_02_InputSweep.asc) | VIN taraması, dropout ve gate clamp | Documentation/Figures/input_sweep.png |
| [WP01_03_LoadSweep.asc](WP01/WP01_03_LoadSweep.asc) | VIN/RL taraması ve line/load regulation | Evidence/WP01_03_Measurements.txt |
| [WP02_01_TwoPole_LoopGain.asc](WP02/WP02_01_TwoPole_LoopGain.asc) | 100 Hz gate kutbu, çıkış kutbu, loop gain | Documentation/Data/ac_measurements.csv |
| [WP03_01_ESR_Sweep.asc](WP03/WP03_01_ESR_Sweep.asc) | 33 Ω yükte sekiz ESR | Documentation/Data/ac_measurements.csv |
| [WP03_02_Load_Stability.asc](WP03/WP03_02_Load_Stability.asc) | 2.2 Ω ESR ile dört yük | Documentation/Data/ac_measurements.csv |
| [WP03_03_ESR_Optimization.asc](WP03/WP03_03_ESR_Optimization.asc) | 20 ESR/yük kombinasyonu | Documentation/Figures/pm_matrix.svg |
| [WP04_01_Load_Transient.asc](WP04/WP04_01_Load_Transient.asc) | ESR taramasında 10–100 mA yük adımı | Documentation/Figures/initial_transient.png |
| [WP04_02_Gate_Driver_Optimization.asc](WP04/WP04_02_Gate_Driver_Optimization.asc) | Cgate 100/10/1 nF taraması | Documentation/Figures/gate_sweep.png |
| [WP04_03_Final_LoopGain.asc](WP04/WP04_03_Final_LoopGain.asc) | 3.3 Ω ESR, 1 nF Cgate, dört dirençli yük | Documentation/Data/ac_measurements.csv |
| [WP04_04_Final_Transient.asc](WP04/WP04_04_Final_Transient.asc) | Nihai 10–100 mA geçişi, 10 ns max adım | Documentation/Data/final_transient.csv |

`WP02_02_SinglePole_LoopGain.asc` bilinçli olarak oluşturulmadı. Kullanıcı ayrı bir tek kutuplu test dosyasına gerek görmedi. Geçici çalışma dosyaları rapora dahil edilmedi. Keza mevcut .db dosyaları ve ASC kaynakları değiştirilmedi. Tüm devreler kullanıcı tarafından çalıştırılmış, loglar/grafikler raporda belirtildiği kadarıyla incelenmiştir. Kaynak dosyalar statik olarak kontrol edilmiştir, yeniden simüle edilmemiştir.

Nihai ayarlar: VIN=5 V, VREF=1.2 V, R1=17.5 kΩ, R2=10 kΩ, A0=1000, Cout=10 µF, ESR=3.3 Ω, Rg=15.915 kΩ, Cg=1 nF. Transient dosyasındaki enjeksiyon kaynağı AC=1 olsa da transient'te AC parametresi kullanılmaz ve DC değeri sıfırdır.
