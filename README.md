# Customer RFM Segmentation Pipeline (`Campaign_DS_Portfolio`)

Pipeline analisis data dan segmentasi pelanggan berbasis metode *Recency, Frequency, Monetary* (RFM) menggunakan Python untuk mendukung strategi kampanye pemasaran yang terukur.

## 1. Tujuan
Mengolah data transaksi pelanggan menjadi indikator RFM dan mengelompokkan profil pelanggan secara otomatis ke dalam tujuh segmen perilaku guna mempermudah penentuan prioritas retensi, loyalitas, dan reaktivasi pelanggan.

## 2. Struktur Data & Proyek
Dataset yang digunakan adalah data transaksi ritel/kampanye yang telah dianonimkan (tidak memuat informasi identitas pribadi sensitif seperti nama lengkap, alamat, atau nomor kontak pelanggan).

Struktur direktori repositori:
- `/data` — Dataset transaksi mentah dan data hasil pembersihan.
- `/src` — Skrip Python untuk pembersihan data, kalkulasi skor RFM, dan pemetaan segmen.
- `/output` — Artefak hasil analisis utama (`output/rfm_segments.csv`).
- `/notebooks` — Eksplorasi data awal (*Exploratory Data Analysis*) dan visualisasi distribusi segmen.

## 3. Cara Menjalankan
1. Pastikan **Python 3.9+** dan **Git** telah terpasang.
2. Clone repositori ini:
   ```bash
   git clone https://github.com/FickyMalvialudin082/Campaign_DS_Portfolio.git
   cd Campaign_DS_Portfolio
   ```
3. Pasang pustaka yang dibutuhkan:
   ```bash
   pip install pandas numpy scikit-learn matplotlib
   ```
4. Jalankan pipeline segmentasi utama:
   ```bash
   python src/rfm_segmentation.py
   ```
5. Periksa hasil segmentasi pada file `output/rfm_segments.csv`.

## 4. Hasil
Pipeline menghasilkan dataset terstruktur (`output/rfm_segments.csv`) yang memuat skor R, F, M serta label tujuh segmen pelanggan:
1. **Champions** — Pelanggan paling aktif dengan frekuensi dan nilai belanja tertinggi.
2. **Loyal Customers** — Pelanggan tetap yang merespons promosi dengan baik.
3. **Potential Loyalist** — Pelanggan baru dengan potensi transaksi berulang tinggi.
4. **Promising / New Customers** — Pelanggan baru yang belum memiliki frekuensi tinggi.
5. **Need Attention** — Pelanggan dengan nilai belanja di atas rata-rata namun mulai jarang bertransaksi.
6. **At Risk** — Pelanggan bernilai tinggi yang sudah lama tidak melakukan transaksi.
7. **Hibernating / Lost** — Pelanggan dengan frekuensi dan keterbaruan transaksi terendah.

## 5. Kontribusi
- **Ficky Malvialudin:** Pembersihan data transaksi, rekayasa fitur RFM, perancangan logika segmentasi, dan validasi hasil keluaran.

## 6. Lisensi
Kode sumber dalam repositori ini disediakan untuk keperluan pembelajaran, portofolio akademik, dan demonstrasi analisis data.

## 7. Keterbatasan
Segmentasi saat ini menggunakan pembagian kuantil berbasis aturan (*rule-based quantile scoring*) pada data historis statis dan belum mengakomodasi pembaruan aliran data *real-time* maupun variabel demografis eksternal.