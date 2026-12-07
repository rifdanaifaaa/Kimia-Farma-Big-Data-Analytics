
# Kimia Farma Big Data Analytics (2020–2023)

## 📌 Latar Belakang

Project ini merupakan Final Task dari program Project-Based Virtual Internship Big Data Analytics Kimia Farma bersama Rakamin Academy.

Analisis dilakukan untuk mengevaluasi kinerja bisnis Kimia Farma selama periode 2020–2023 melalui pengolahan data menggunakan Google BigQuery dan visualisasi dashboard interaktif menggunakan Looker Studio.

## 🎯 Tujuan Analisis

- Menganalisis perkembangan pendapatan perusahaan dari tahun ke tahun.
- Mengidentifikasi performa transaksi dan penjualan berdasarkan provinsi.
- Mengevaluasi kontribusi profit terhadap kinerja bisnis.
- Menganalisis hubungan antara rating cabang dan rating transaksi.
- Memberikan insight dan rekomendasi bisnis berdasarkan hasil analisis data.

## 🛠️ Tools yang Digunakan

- Google BigQuery — Pengolahan dan analisis data.
- SQL — Transformasi, validasi, dan eksplorasi data.
- Google Looker Studio — Visualisasi dashboard interaktif.
- Microsoft PowerPoint — Penyajian hasil analisis.
- GitHub — Dokumentasi project.

## 📂 Dataset

Project ini menggunakan empat dataset utama:

- `kf_final_transaction` — Data transaksi penjualan.
- `kf_kantor_cabang` — Data kantor cabang.
- `kf_product` — Data produk.
- `kf_inventory` — Data inventori.

## 🔍 Metodologi Analisis (Framework OSEMN)

### 1. Obtain (Pengumpulan Data)

Mengumpulkan dan mengimpor empat dataset Kimia Farma ke Google BigQuery sebagai sumber data analisis.

### 2. Scrub (Pembersihan dan Validasi Data)

Melakukan pemeriksaan kualitas data untuk memastikan konsistensi dan keakuratan hasil analisis, meliputi:

- Validasi persentase diskon.
- Validasi hasil perhitungan.
- Pemeriksaan kualitas data.
- Validasi penggabungan tabel.
- Validasi data inventori.
- Validasi akhir tabel analisis.

### 3. Explore (Eksplorasi Data)

Melakukan eksplorasi data menggunakan SQL untuk memahami karakteristik transaksi, performa penjualan, profitabilitas, dan kinerja cabang berdasarkan wilayah.

### 4. Model (Pemodelan Data)

Membangun tabel analisis menggunakan SQL melalui penggabungan dataset yang relevan serta menerapkan logika bisnis untuk menghitung:

- Persentase gross profit.
- Nett sales setelah diskon.
- Nett profit.
- Indikator kinerja bisnis lainnya.

Tahapan ini berfokus pada pemodelan data untuk kebutuhan analisis bisnis.

### 5. Interpret (Interpretasi Hasil)

Menyajikan hasil analisis melalui dashboard interaktif Looker Studio, mengidentifikasi insight bisnis, serta menyusun rekomendasi berdasarkan temuan analisis.

## 📊 Dashboard Analisis

Dashboard menyajikan visualisasi kinerja bisnis Kimia Farma selama periode 2020–2023, meliputi:

- Ringkasan indikator kinerja bisnis (KPI).
- Perbandingan pendapatan tahunan.
- Top 10 provinsi berdasarkan total transaksi.
- Top 10 provinsi berdasarkan nett sales.
- Analisis rating cabang dan rating transaksi.
- Distribusi geografis profit.

## 📎 Project Resources

- [Dashboard Looker Studio](https://datastudio.google.com/reporting/04b01198-a453-4a31-90f6-21093200283a)
- [Video Presentasi](https://drive.google.com/file/d/13Ye8DGrrcMOaCI_McfBgGjiKf4yAiyOi/view?usp=sharing)
- [SQL Query](kimia_farma_analysis.sql)
- [File Presentasi](https://docs.google.com/presentation/d/1HmrVhArPR4WJyNf1msGpKFiCJC5BRsV0/edit?usp=sharing&ouid=113058216636886110802&rtpof=true&sd=true)

## 📝 Kesimpulan

Project ini menunjukkan penerapan SQL dan visualisasi data dalam mengevaluasi kinerja bisnis perusahaan. Hasil analisis diharapkan dapat mendukung pengambilan keputusan berbasis data serta membantu mengidentifikasi peluang peningkatan kinerja bisnis Kimia Farma.
