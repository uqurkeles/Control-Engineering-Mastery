# CP05 çalışma dokümanı

Ana dosya: [Study_Report.qmd](Study_Report.qmd). Rapor CP04'teki A4 Quarto + Typst düzenini, numaralı bölümleri ve Libertinus Serif tipografisini kullanır. WP01–WP04'ü tasarım kararlarının neden-sonuç ilişkisiyle anlatır.

- `Sections/`: çalışma hikâyesi ve teknik açıklamalar.
- `Figures/`: 12 gerçek LTspice grafik/ölçüm paneli, 3 yeniden çizilmiş devre şeması, 4 ölçüm logundan üretilen grafik (19 şekil).
- `Data/`: DC, AC ve nihai transient sayısal ölçümleri.
- [Devre indeksi](../SIMULATION_FILES.md): özgün 11 ASC ve görevleri.

## Önizleme

Quarto ve Typst kuruluysa bu klasörde:

```powershell
quarto preview Study_Report.qmd --to typst
```

Rapor yeni simülasyon içermez. Nominal DC hedefi ve dirençli yüklerde faz marjı doğrulandı. Nihai load transient iyileşti, ancak genel bir transient toleransı tanımlanmadı. Üretici modeli, Cout/PVT toleransı ve 150 mA worst-case transient doğrulaması yapılmadı.
