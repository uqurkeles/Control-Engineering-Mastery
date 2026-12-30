# CP04 çalışma dokümanı

`Study_Report.qmd` ana Quarto dosyasıdır. Bölümler `Sections/` altında konu bazında tutulur; `Figures/` yalnızca raporda kullanılan görselleri içerir.

Mevcut sürüm: **v0.2**, WP01 açık ve kapalı çevrim MATLAB kodu ve grafik incelemesi. Öğrencinin hazırladığı çalışma ilerledikçe ilgili bölüm güncellenir; henüz yapılmamış deneylerin sonuçları yazılmaz.

## PDF üretimi

Quarto ve Typst destekli bir Quarto kurulumu ile bu klasörde:

```powershell
quarto render Study_Report.qmd --to typst
```

Çıktı `Study_Report.pdf` olur. Jeneratör raporundaki gibi A4, 2.4 cm yatay ve 2.5 cm düşey kenar boşlukları, Libertinus Serif, bölümler ve numaralı denklemler kullanılır. Libertinus Serif yoksa kurun ya da QMD'deki `mainfont` alanını değiştirin.

Grafik, eğitim modelinin denkleminden üretilen analitik referanstır; öğrencinin MATLAB sonucu yerine geçmez. WP tamamlandığında gerçek sonuç ve doğrulama notları ilgili bölüme eklenir.
