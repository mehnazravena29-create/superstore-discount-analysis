# Superstore Sales Analysis: Dampak Diskon terhadap Profit

Analisis data penjualan toko ritel di Excel dan SQL untuk menjawab satu pertanyaan bisnis: **apakah diskon besar menurunkan profit, dan di mana dampaknya paling besar?**

## Masalah

Toko ritel memberi diskon untuk mendorong penjualan, tetapi tidak semua diskon menguntungkan. Proyek ini mencari kategori dan sub-kategori produk yang paling terdampak oleh diskon besar, lalu merumuskan usulan kebijakan diskon.

## Data

- **Sumber:** Sample - Superstore (Kaggle)
- **Ukuran:** 9.994 baris pesanan dari 5.009 pesanan unik
- **Kolom utama:** Order Date, Category, Sub-Category, Region, Sales, Discount, Profit
- **Ringkasan:** total penjualan 2.297.200,86, total profit 286.397,02, margin keseluruhan 12,5%
- **Catatan:** angka dihitung per baris pesanan, bukan per pesanan unik

## Proses

1. Memeriksa kualitas data (duplikat, nilai kosong, format tanggal). `TODO: tulis hasil pemeriksaan Anda di sini`
2. Menambahkan tiga kolom bantu di Excel:
   - `Bulan`: `=TEXT([@[Order Date]],"yyyy-mm")`
   - `Margin Profit`: `=[@Profit]/[@Sales]`
   - `Kelompok diskon`: `=IF([@Discount]=0,"0%",IF([@Discount]<=0.2,"1-20%",">20%"))`
3. Membuat pivot table: profit per kategori, profit per sub-kategori Furniture, dan profit per kelompok diskon untuk tiap kategori.
4. Memverifikasi hasil pivot dengan `SUMIFS` (profit Furniture = 18.451,27, sama dengan pivot).
5. **Mengulang analisis dengan SQL (SQLite)** dan mencocokkan hasilnya dengan Excel. Total baris, total profit, dan profit per kelompok diskon sama persis. SQL juga dipakai untuk menelusuri sub-kategori, yang sulit dilihat dari pivot saja.
6. Menyusun grafik dan ringkasan temuan.

## Temuan

**1. Diskon di atas 20% merugi di ketiga kategori.**

| Kategori | 0% | 1-20% | >20% |
|---|---|---|---|
| Furniture | 58.133,08 | 14.795,95 | **-54.477,76** |
| Office Supplies | 130.506,11 | 39.124,83 | **-47.140,14** |
| Technology | 132.348,42 | 46.864,69 | **-33.758,16** |

Hanya 13,9% baris (1.393 dari 9.994) memakai diskon di atas 20%, tetapi kelompok ini rugi bersih 135.376, setara 47% dari total profit.

**2. Furniture punya margin terendah.** Margin Furniture hanya 2,5%, jauh di bawah Office Supplies (17,0%) dan Technology (17,4%). Penyebabnya dua sub-kategori yang merugi: Tables (-17.725) dan Bookcases (-3.473). Chairs (+26.590) dan Furnishings (+13.059) tetap untung.

**3. Tables paling terdampak di Furniture.** Sebanyak 55% baris Tables (176 dari 319) didiskon di atas 20%, dengan rata-rata rugi sekitar 174 per baris. Tanpa diskon, Tables rata-rata untung sekitar 184 per baris.

**4. Machines menjelaskan kerugian Technology.** Technology rugi sekitar 197 per baris pada diskon >20%, dan hampir seluruhnya berasal dari Machines: 53 baris dengan rata-rata rugi sekitar 558 per baris. Tanpa diskon, baris Machines rata-rata untung sekitar 936.

**5. Pola yang sama muncul di sub-kategori lain.** Rata-rata profit per baris turun tajam saat diskon membesar:

| Sub-kategori | Tanpa diskon | Diskon 1-20% | Diskon >20% |
|---|---|---|---|
| Machines (Technology) | +935,79 | +175,83 | **-557,65** |
| Binders (Office Supplies) | +116,66 | +51,34 | **-62,82** |
| Tables (Furniture) | +184,39 | -4,28 | **-174,42** |

Binders dan Machines untung secara keseluruhan, tetapi berbalik rugi pada baris dengan diskon besar.

![Profit per kelompok diskon](images/grafik-profit-diskon.png)

## Rekomendasi

Uji batas diskon maksimal 20%, mulai dari Tables, Machines, dan Binders. Wajibkan persetujuan khusus untuk diskon di atas batas itu, dan pantau profit, volume penjualan, serta jumlah pelanggan selama uji coba.

## Keterbatasan

- Analisis ini menunjukkan **hubungan**, bukan sebab-akibat. Produk yang didiskon besar bisa saja memang lebih sulit laku atau berbiaya tinggi.
- Jumlah dihitung per baris pesanan, bukan pesanan unik.
- Baris Machines pada diskon >20% hanya 53, jadi angkanya sensitif terhadap beberapa transaksi besar dan perlu dikonfirmasi dengan data tambahan.
- Dataset adalah data contoh, sehingga temuan ini untuk latihan analisis, bukan kesimpulan tentang bisnis nyata.

## Tools

Microsoft Excel (pivot table, `SUMIFS`, grafik) dan SQL (SQLite lewat DB Browser for SQLite). Rencana lanjutan: membuat dashboard di Power BI.

## Isi repositori

- `Superstore_Analysis.xlsx`: data, pivot, dan ringkasan
- `sql/superstore_queries.sql`: sembilan query SQL beserta hasil yang diharapkan
- `images/`: tangkapan layar grafik dan pivot
- `README.md`: dokumen ini

## Penulis

Mehnaz Ravena, mahasiswa S1 Matematika ITS. LinkedIn: `TODO: tambahkan tautan Anda`
