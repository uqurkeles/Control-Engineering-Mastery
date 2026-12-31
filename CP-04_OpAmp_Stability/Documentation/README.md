# CP04 çalışma dokümanı

Ana dosya: `Study_Report.qmd`. Konular `Sections/` klasöründe, raporun görselleri ve bunların kaynakları `Figures/` klasöründe yer alıyor.

**Sürüm v1.1**: WP01–WP04 çalışmasının tamamını bir araya getiriyor. 17 gerçek MATLAB/LTspice grafik paneli, 8 yeniden çizilmiş vektör devre şeması ve 4 analitik veya log verisinden üretilmiş grafik olmak üzere 29 şekil içeriyor. Analitik hesapları simülasyon sonuçlarından ayrı gösterdik.

## Önizleme

Quarto ve Typst kuruluysa bu klasörde çalıştır:

```powershell
quarto preview Study_Report.qmd --to typst
```

Rapor A4, Libertinus Serif, 2.4 cm yatay ve 2.5 cm düşey kenar boşlukları, numaralı bölümler, şekiller ve denklemler kullanıyor. Görsellerin kökeni [Figures/SOURCES.md](Figures/SOURCES.md) dosyasından takip edilebilir.

LT1001 için nominal faz marjı hedefi sağlandı, ancak LOAD overshoot hedefi sağlanmadı. Fiziksel donanım veya sıcaklık/tolerans doğrulaması yapılmadı. Yeni sürümde deneyler tekrar çalıştırılmadı.

Sayfa düzeni Pandoc ve Typst ile oluşturulmuş bağımsız PDF önizlemesinde kontrol edildi. Tam Quarto önizlemesi bu ortamda çalıştırılamadı.
