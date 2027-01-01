# Sayısal ölçüm kayıtları

Kullanıcının LTspice 26.2.1 .meas loglarından aktarıldı. Yeni simülasyon yoktur.

- dc_measurements.csv: WP01_03, giriş/yük taraması, 3.267 V eşiği.
- ac_measurements.csv: WP02_01, WP03_01/02/03 ve WP04_03, 37 satır. ESR 0, WP02'de açıkça ESR eklenmediğini ifade eder (simülatörün varsayılanları ayrıca ayrıştırılmadı). Sıralama gerçek log step sırasıdır.
- final_transient.csv: WP04_04, 10–100 mA yük adımı, 5–10 ve 10–15 ms ölçüm pencereleri.

LTspice AC .meas çıktısında negatif reel faz değeri `(dB,180°)` biçiminde gösterildi. Faz = -10^(dB/20), PM = 180 + faz. Örneğin 44.9465802851 dB → −176.738° → 3.262° PM. Orijinal dB değerini ve çözümlenmiş sayılarını birlikte sakladık. Tüm faz değerleri bu deneylerde negatif ve 180° kompleks argümanla raporlandı. Direnç yükleri nominal 3.3 V'a göre 10, 50, 100, 150 mA olarak adlandırılmıştır. Transient yükü bağımsız akım kaynağıdır; AC taramasındaki dirençli yük modeli ile özdeş değildir.
