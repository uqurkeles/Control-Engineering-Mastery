# Project Catalog — Control & Hardware Design Mastery

**Güncelleme:** 2027-01-01  
**Amaç:** Konuşmalarda ortaya çıkan proje fikirlerini, içeriklerini ve birbirleriyle ilişkilerini kaybetmeden tek bir yerde tutmak.

Bu dosya sabit bir ders takvimi değildir. Buradaki projeler arasından ihtiyacımıza, merakımıza ve kariyer hedefimize göre seçim yapacağız. Numaralar kimliktir, çalışma sırası değildir. Yeni bir fikir geldiğinde ilk boş kimliği verip aşağıdaki kataloğa ekleyeceğiz. Var olan projeleri yeniden numaralandırmayacağız.

## Nasıl kullanacağız?

1. Yeni proje fikrini tam kapsamıyla bu dosyaya ekle. Henüz seçilmediyse **HAVUZDA** olarak kaydet. Yaklaşık kapsamı, öğrenilecek konuları, araçları ve önerilen çıktıyı koru.
2. Bir projeyi seçmeden önce benzer projelerle çakışan noktaları kontrol et. Başlanmamış projelerin sırasını değiştirebilir, kapsamını birlikte geliştirebiliriz.
3. Kullanıcı bir proje seçtiğinde ayrı klasör ve `PLAN.md` oluştur. Amaç, fiziksel model, kaynaklar, başlangıç koşulları, WP'ler, deneyler ve ölçülebilir kabul kriterlerini belirle. Ancak o zaman **AKTİF** olarak işaretle ve `STATE.md` dosyasına taşı.
4. Deneyler sırasında her yeni simülasyonu ayrı, anlamlı adlandırılmış dosyada sakla. Sonuçları, grafiklerin kaynağını ve ekran görüntülerini düzenli kaydet. Önceki deneyleri üzerine yazarak yok etme.
5. Proje kapanınca kataloğa rapor ve sonuç bağlantılarını ekle. Eğitim açısından kapanış ile doğrulanmış teknik PASS birbirinden ayrıdır. Kaynak, hesaplama veya simülasyon sonucu uydurma.
6. Yeni fikir eklemek otomatik olarak yeni görev başlatmaz. Mevcut 24 WP'lik başlangıç planının ilerleme yüzdesini değiştirmez. Sonraki projeler seçildikçe ayrı kapsamları belirlenir.

**Durumlar:** HAVUZDA (aday, henüz başlamadı) · AKTİF · BEKLEMEDE · ÇALIŞMA KAPANDI (eksikleri ayrıca belirtilir) · PASS (belirlenen teknik kriterler doğrulandı) · OKUMA (uygulama kaydı yok).

**Öncelikler:** A = yakın vadede donanım/power electronics becerisine güçlü katkı. B = değerli ama ihtiyaca göre seçilecek. C = kapsamlı entegrasyon. Öncelikler öneridir, zorunlu sıra değildir.

**Son kullanılan kimlik:** CP-34. Sonraki yeni proje için CP-35 kullanılabilir.

---

## 1. Başlangıç planı — CP01–CP05

Bunlar önceden tanımlanmış beş projemizdir. Ayrıntılı sözleşmeler, 24 WP ve mevcut sonuçlar [MASTER_PLAN.md](MASTER_PLAN.md) ve [STATE.md](STATE.md) içinde korunuyor.

| ID | Proje | Durum | Öğrenme ve uygulama |
|---|---|---|---|
| CP01 | [DC Motor Modeling, Identification & Control](CP-01_DC_Motor/PLAN.md) | ÇALIŞMA KAPANDI, kısmi | Motor denklemleri, TF/state-space, transient ve Bode/Nyquist, parametre tanılama, PI/PID, dijital kontrol, Simscape. |
| CP02 | [Reaction Wheel Inverted Pendulum](CP-02_Reaction_Wheel/PLAN.md) | Sayısal çalışma KAPANDI, Multibody eksik | Nonlinear model, denge, lineerleştirme, controllability/observability, LQR, observer, aktüatör sınırları. |
| CP03 | [2-DOF Robotic Arm](CP-03_Robotic_Arm/PLAN.md) | OKUMA | İleri/ters kinematik, çalışma uzayı, bağlı dinamikler, trajectory tracking, motor tork/güç boyutlandırması. |
| CP04 | [Op-Amp Stability & Compensation](CP-04_OpAmp_Stability/PLAN.md) | ÇALIŞMA KAPANDI, transient OS hedefi sağlanmadı | Açık/kapalı çevrim, loop gain, capacitive loading, dominant pole, isolation resistor, dual feedback, LT1001 modeli. [Rapor](CP-04_OpAmp_Stability/Documentation/Study_Report.qmd). |
| CP05 | [LDO Modeling & Stability](CP-05_LDO_Stability/PLAN.md) | ÇALIŞMA KAPANDI, kısmi formal doğrulama | PMOS, dropout, line/load regulation, iki kutuplu model, ESR sıfırı, load transient, gate driver optimizasyonu. [Rapor](CP-05_LDO_Stability/Documentation/Study_Report.qmd). |

Başlangıç planı ilerlemesi: 19/24 WP çalışma açısından kapandı, 8/24 formal olarak doğrulandı (bkz. STATE; bu sayıları katalog büyüdükçe yapay olarak değiştirme). 125 W Buck Converter ayrı mevcut projedir, aşağıda yeniden kopyalanmaz.

---

## 2. Uygulamalı kontrol ve analog donanım — CP06–CP11

Tüm aşağıdaki projeler **HAVUZDA**. Süreler ilk önerilen aktif çalışma tahminidir, doğrulama ve prototip süresi dahil değildir.

### CP06 — Programmable Current Sink
**A · LTspice · 1–2 saat**

Op-amp, MOSFET ve shunt ile kontrollü bir elektronik yük tasarla. Akım geri beslemesi, MOSFET gate dinamiği, compliance voltage, current loop compensation, SOA ve güç kaybını incele. CP04 ve CP05'in üzerine kurulur.  
**Çıktı:** Referans-akım ilişkisi, akım aralığı ve compliance sınırı, loop gain, transient karşılaştırması, MOSFET kayıp/SOA kontrolü. Daha sonra güç dönüştürücü yük testinde kullanılabilecek tasarım prensipleri.

### CP07 — Transimpedance Amplifier (TIA)
**B · LTspice · 1–2 saat**

Fotodiyot akımını gerilime dönüştüren yükselteç. Giriş kapasitansı, noise gain, feedback R/C, bandwidth, noise ve kararlılık arasındaki ilişki.  
**Çıktı:** Kazanç/bant genişliği hesabı, input capacitance sweep, feedback capacitor seçimi, Bode ve transient, noise karşılaştırması.

### CP08 — Current Sensing & Signal Conditioning
**A · LTspice · Altium · 2–3 saat**

Motor sürücüleri ve SMPS için akım ölçümü. Low-side/high-side sensing, shunt, diferansiyel yükselteç, common-mode voltage, CMRR, offset, tolerans ve ADC giriş filtresi.  
**Çıktı:** Ölçüm aralığı, ADC ölçekleme, hata bütçesi, filtre bandwidth-seçimi ve dinamik akım ölçüm simülasyonu.

### CP09 — Input Filter Stability
**A · MATLAB · LTspice · 2–3 saat**

DC-DC converter ile LC giriş filtresi arasındaki dinamik etkileşim. Negatif artımsal giriş direnci, source/load impedance, Middlebrook yaklaşımı, LC resonance ve passive damping.  
**Çıktı:** Empedans karşılaştırması, kararsız/ringing durumu ile damperli durumun analizi; CP14'ten farkı EMI emisyonu değil, filtre-converter kararlılığıdır.

### CP10 — Current Mode Control
**A · MATLAB · LTspice · 3–4 saat**

Buck üzerinde peak current mode control. İç akım döngüsü, dış gerilim döngüsü, subharmonic oscillation, slope compensation ve akım sınırlama.  
**Çıktı:** Current-mode model, slope compensation öncesi/sonrası davranış, gerilim döngüsü ve transient. Mevcut 125 W buck tasarımını gereksiz yere tekrarlama.

### CP11 — Cascaded Motor Control
**A · MATLAB · Simulink · 3–4 saat**

Motorun iç akım/tork ve dış hız döngüsünü birlikte tasarla. PI, bant genişliği ayrımı, saturation, anti-windup.  
**Çıktı:** İki döngünün modelleri, tuning, step ve yük bozucusu analizi; tork/akım sınırı ve hız cevabı karşılaştırması.

---

## 3. EMI/EMC ve ileri PCB tasarımı — CP12–CP18

Tüm projeler **HAVUZDA**. Simülasyon ve PCB incelemesi bir EMC uygunluk sertifikası değildir.

### CP12 — Switching Transients & Snubber Design
**A · LTspice**

MOSFET anahtarlamadaki ringing/gerilim tepeleri. Parazitik L/C, gate direnci, dv/dt, di/dt, rezonans frekansı, RC snubber, EMI ve switching loss dengesi.  
**Çıktı:** Baz devre ve parazitli model, ringing frekansının hesabı/ölçümü, snubber ve gate direnci taraması, VDS tepe ve kayıp karşılaştırması.

### CP13 — Power Distribution Network (PDN)
**A · LTspice · MATLAB · Altium**

İşlemci/FPGA beslemesi için güç dağıtım ağı. Bulk/decoupling capacitor, ESR, ESL, self-resonant frequency, anti-resonance, target impedance, ground bounce.  
**Çıktı:** Empedans Bode grafiği, capacitor bank ve parazitik değer karşılaştırması, target impedance ve load-step droop ile PDN tasarımı.

### CP14 — Conducted EMI Analysis & Filter Design
**A · LTspice · MATLAB**

SMPS besleme hattındaki iletilen gürültü. LISN, FFT, dBµV, LC/π, insertion loss, emisyon limit eğrileri ve MIL-STD-461 CE102 test prensibi.  
**Çıktı:** Belirlenmiş model/ölçüm koşullarında filtresiz ve filtreli spektrum, insertion loss, seçilen limit eğrisiyle ön inceleme; CP09 ile giriş filtresi kararlılığı birlikte kontrol edilir.

### CP15 — Common-Mode & Differential-Mode Noise
**A · LTspice · ANSYS Maxwell (gerektiğinde uygun alan çözücü)**

CM/DM akım yolları ve kapasitif kuplaj, common-mode choke, chassis ground, galvanik izolasyon, kablo ekranlama.  
**Çıktı:** Ayrı gürültü yollarını gösteren eşdeğer devre, CM/DM ayrımı, filtre öncesi/sonrası karşılaştırması ve grounding/shield bağlantısı gerekçesi.

### CP16 — EMC-Oriented PCB Design
**A · Altium · ANSYS Q3D/HFSS · LTspice**

Aynı şematik için iki PCB yerleşiminin elektromanyetik davranışı. Return current path, hot loop, loop area, ground plane, via endüktansı, coupling, stack-up, yerleşim.  
**Çıktı:** İyi/kötü layout karşılaştırması, akım yolları, uygun araçla parazitik çıkarım veya analitik tahmin ve tasarım kuralları. Alan simülasyonu olmadıkça nicel EMI iddiası yapma.

### CP17 — Signal Integrity & Transmission Lines
**B · LTspice · Altium · ANSYS**

PCB/kablo üzerindeki dijital sinyal. Characteristic impedance, reflection, termination, crosstalk, differential pair, rise time/hat uzunluğu, eye diagram.  
**Çıktı:** Mismatch/termination karşılaştırması, near/far-end crosstalk, hat empedansı ve zaman alanı analizi; uygun olduğunda eye diagram.

### CP18 — ESD & Transient Protection
**A · LTspice · Altium**

Elektronik kart girişlerinde geçici aşırı gerilim koruması. TVS seçimi, clamping voltage, pulse energy, surge, ESD akım yolu, koruma parazitikleri.  
**Çıktı:** Korumasız/korumalı giriş karşılaştırması, darbe ve enerji kontrolü, layout/grounding gerekçesi; gerçek laboratuvar olmadan ESD uygunluk iddiası yok.

---

## 4. Aviyonik, güvenilirlik ve sistem tasarımı — CP19–CP25

Tüm projeler **HAVUZDA**. Uygulamalar genel amaçlı güvenilir elektronik güç ve haberleşme sistemlerine yöneliktir. Gereksinim uygulanabilirliği, standart sürümü ve test koşulları proje açıldığında doğrulanır.

### CP19 — 28 V Aircraft Power Input Module
**A · LTspice · Altium · MATLAB gerektiğinde**

28 V nominal aviyonik besleme giriş katı. Reverse polarity, over/undervoltage, inrush limiting, hold-up capacitor, brownout, EMI filtre, kayıp ve komponent boyutlandırması.  
**Çıktı:** Güç giriş mimarisi, gereksinim matrisi, normal/arıza transient'leri, hold-up ve kayıp analizi, komponent seçimi. MIL-STD-704 elektrik besleme karakteristikleri referansı; EMI ayrı değerlendirilir.

### CP20 — Robust Communication Interface
**A · LTspice · Altium**

Zorlu elektromanyetik ortamlara yönelik CAN ve RS-485 arayüzü. Bus termination, common-mode voltage, izolasyon, ground potential difference, kablo ekranlama, ESD, fiziksel haberleşme hataları.  
**Çıktı:** Hat ve termination modeli, differential/common-mode sinyaller, koruma ve izolasyon topolojisi, hata senaryoları.

### CP21 — Redundant Power Supply & Power ORing
**A · LTspice · Altium**

İki bağımsız besleme kaynağı ile güç sürekliliği. Ideal diode controller, MOSFET ORing, reverse current blocking, power switchover, güç kaynağı arızası ve fault injection.  
**Çıktı:** Kaynak kesilmesi/geri gelişi testleri, besleme çakışması ve akım sınırı kontrolü, geçişte gerilim sapması ve arıza tablosu.

### CP22 — Electrothermal Design & Component Derating
**A · LTspice · MATLAB · ANSYS**

Power PCB ve yarı iletkenlerin termal/güvenilirlik tasarımı. Junction temperature, thermal resistance, transient thermal impedance, SOA, derating, soğutucu, worst case.  
**Çıktı:** Kayıp bütçesi, termal eşdeğer ağ, nominal ve köşe koşulu sıcaklık tahmini, soğutucu/PCB seçenekleri ve komponent derating tablosu.

### CP23 — Worst-Case Circuit Analysis (WCCA)
**A · LTspice · MATLAB/Python**

Manuel tolerans, Monte Carlo, worst-case analysis ve sıcaklık etkisi. Referans hatası, op-amp offset/drift, komponent yaşlanması, tasarım marjı.  
**Çıktı:** Devrenin hata bütçesi, parametre tolerans matrisi, köşe koşulları, Monte Carlo histogramları, en kötü durum ve gereksinim karşılaştırması. Dağılım ve korelasyon varsayımlarını belirt.

### CP24 — EMI/EMC Pre-Compliance Engineering
**A · LTspice · MATLAB · Altium · uygun ölçüm araçları**

Önceki EMI projelerini test ve doğrulama planına bağla: CE102 (power lead conducted emissions), CS101 (power lead susceptibility), CS114 (bulk cable injection), CS116 (damped sinusoidal transients), RE102 (electric field radiated emissions), RS103 (radiated susceptibility).  
**Çıktı:** İlgili sistem için uygulanabilirlik/test matrisi, sınır/koşul referansları, ön uyum incelemesi, test rapor taslağı ve açık eksik listesi. Fiili standart uygunluğu ancak tanımlı test koşulları ve ölçümle doğrulanabilir.

### CP25 — Avionics Power Supply Module
**C · Altium · LTspice · MATLAB · uygun ANSYS araçları**

Genel amaçlı 28 V girişli güvenilir besleme modülü: transient/ters polarite koruması → EMI filtresi/inrush → DC-DC → LDO/PDN → 5 V ve 3.3 V besleme rayları, telemetry/protection/fault detection.  
**Çıktı:** Gereksinim dokümanı, şematik, analitik hesaplar, kararlılık analizi, EMI ön inceleme, termal/komponent seçimi, PCB, doğrulama planı. Entegrasyon projesi olarak önceki deneyleri tekrar etmeden kullanır.

---

## 5. Analog devre teorisi ve feedback control — CP26–CP34

Tüm projeler **HAVUZDA**. Amaç, devre teorisini ezber olarak değil, hesaplayıp tasarlayarak kontrol teorisine bağlamak.

### CP26 — Discrete Transistor Amplifier Design
**A · LTspice**

BJT ve MOSFET ile yükselteç. DC bias, small-signal model, kazanç, giriş/çıkış empedansı, emitter/source degeneration, Miller etkisi, negatif feedback.  
**Çıktı:** DC çalışma noktası ve (g_m), (r_o) hesabı, küçük sinyal AC modeli, bias ve degeneration karşılaştırması, bandwidth ve distorsiyon incelemesi.

### CP27 — Discrete Operational Amplifier
**A · LTspice**

Discrete differential pair, current mirror, active load, voltage amplification stage, push-pull çıkış, Miller compensation, slew rate ve CMRR. CP04'teki soyut op-amp modelinin fiziksel iç yapısı.  
**Çıktı:** Kademe kademe devreler, açık/kapalı çevrim kazancı, offset/CMRR, slew rate, compensation öncesi ve sonrası loop gain.

### CP28 — Active Filter Design
**A · LTspice · MATLAB**

Op-amp/R/C ile Sallen-Key ve multiple-feedback filtreler. Butterworth, Bessel, Chebyshev; quality factor, damping, pole placement, tolerans, phase ve group delay.  
**Çıktı:** İkinci dereceden transfer fonksiyonundan bileşen değerlerine geçiş, birkaç filtre yaklaşımının Bode ve step karşılaştırması, tolerans etkisi.

### CP29 — Analog PI/PID Controller Design
**A · LTspice · MATLAB**

Fiziksel op-amp integrator, differentiator, summing amplifier. PI/PD/PID, lead-lag compensation, saturation ve anti-windup.  
**Çıktı:** Transfer fonksiyonu katsayılarından R/C seçimi, analog kontrolcü devresi, doğrusal model ve transient karşılaştırması, doyum ve sınırlama davranışı.

### CP30 — Oscillator Design & Amplitude Control
**B · LTspice**

Pozitif feedback, Barkhausen yaklaşımı, Wien bridge, RC/LC oscillator, amplitude stabilization, startup ve harmonik distorsiyon.  
**Çıktı:** Loop gain/phase, osilasyon başlangıç koşulu, genlik sınırlama yöntemi, steady-state frekans, FFT ve THD karşılaştırması.

### CP31 — Phase-Locked Loop (PLL)
**B · LTspice · MATLAB/Simulink**

Phase detector, VCO, loop filter, lock/capture, phase error ve PLL kararlılığı. Haberleşme ve clock üretiminde circuit/control ilişkisi.  
**Çıktı:** Küçük sinyal PLL modeli, loop filter ve marj, frekans/faz basamağı, lock süreci; capture ve lock koşullarının ayrımı.

### CP32 — Automatic Gain Control (AGC)
**B · LTspice · MATLAB**

Variable gain amplifier, envelope detector, precision rectifier, attack/release time, nonlinear feedback ve dynamic range.  
**Çıktı:** Değişen giriş genliğinde çıkış regülasyonu, detector ve loop zaman sabitleri, transient, distorsiyon ve genlik hata karşılaştırması.

### CP33 — Isolated Power Supply Feedback
**A · LTspice · MATLAB**

İzole güç kaynağında TL431, optocoupler, CTR, Type II compensation, galvanik izolasyon, sıcaklık ve tolerans.  
**Çıktı:** Hata yükselteci/optocoupler modeli, feedback transfer fonksiyonu, nominal ve CTR köşe koşullarında loop gain ve transient; CP04/CP05 ve buck deneylerinin devamı.

### CP34 — Active RLC Damping
**B · LTspice · MATLAB**

RLC resonance, enerji transferi, passive/active damping, virtual resistance, pole placement, closed-loop impedance.  
**Çıktı:** Pasif ve aktif sönümleme için rezonans, damping, step/frequency response ve kayıp karşılaştırması. İnverter filtreleri ve güç sistemlerindeki kullanımına geçiş.

---

## 6. Bağlantılar ve önerilen seçimler

Numaraya göre ilerlemek zorunda değiliz. Örnek geçişler:

- CP04 → CP05 → CP06 → CP07 → CP27 → CP29: feedback control ve analog devre teorisi.
- CP05 → mevcut 125 W Buck Converter → CP09 / CP10 → CP12 / CP14: güç elektroniği, kompanzasyon ve EMI.
- CP12 → CP15 → CP16 → CP18 → CP24: gürültü kaynağı, yayılma yolu, layout, koruma ve test.
- CP13 → CP19 → CP21 / CP22 / CP23 → CP25: besleme mimarisi ve güvenilir donanım.
- CP08 → CP20 / CP17: analog ölçüm ve haberleşme arayüzleri.
- CP26 → CP27 → CP28 / CP29 / CP30 → CP31 / CP32: devreyi transistörden sisteme doğru geliştirme.
- CP09 / CP10 / CP33 / CP34: converter ve filtre kontrolü.

Başlangıçta önerdiğimiz yüksek öncelikli adaylar CP06, CP12–CP16, CP19, CP23, CP24, CP27, CP28, CP29 ve CP33'tür. Aktif projeyi kullanıcı seçer; öncelik önerisi seçim yerine geçmez.

### Yeni proje ekleme şablonu

```markdown
### CPxx — Proje adı
**HAVUZDA · Öncelik A/B/C · Araçlar**

Fiziksel problem ve tasarım amacı.
Öğrenilecek ve uygulanacak konular.
**Çıktı:** Yapılabilecek deneyler ve beklenen tasarım/analiz kanıtı.
**Bağlantı:** İlgili projeler, ön koşullar veya mevcut çalışmalar.
```

## 7. Eğitim ve dokümantasyon standardı

Her proje, CP04/CP05'te uyguladığımız gibi bir tasarım hikâyesi olmalı: Nedir, neden başlıyoruz, hedefimiz nedir, nereden başlıyoruz, parametreleri neden seçtik, ilk deney ne gösterdi, sonraki deney neden gerekli, hangi çözümü denedik ve ne öğrendik?

KCL/KVL, Thévenin/Norton, bias, small-signal model, transfer fonksiyonları, fiziksel varsayımlar ve tasarım kararlarını gerektiği yerde öğreniriz. Analitik hesap, gerçek simülasyon çıktısı ve donanım ölçümü farklı tutulur. İlk tasarım ile değiştirilmiş tasarım aynı koşullarda karşılaştırılır. LTspice ASC, MATLAB/Simulink, Altium veya ANSYS kaynakları uygun olduğunda korunur. Görseller ve ölçüm verileri doğrudan deneylere bağlanır. Son rapor doğal Türkçe, Quarto + Typst düzeniyle hazırlanabilir.

Çalışma süresi tahminleri esnek; her adayın resmi gereksinimi, WP planı ve kabul kriteri **seçildiğinde** oluşturulur. Bu katalog fikirleri unutmayı önleyen ana kaynak, STATE ise yürütülen işin güncel kaydıdır.
