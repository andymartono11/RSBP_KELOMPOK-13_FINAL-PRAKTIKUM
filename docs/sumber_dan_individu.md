# Sumber Pengetahuan & Daftar Individu Skenario SVLK

Dokumen ini merupakan hasil akuisisi pengetahuan regulasi dan katalog **59 individu skenario** yang menjadi acuan tunggal (*single source of truth*) bagi kedua model representasi pengetahuan (**SWI-Prolog** dan **Neo4j + Cypher**) pada Final Project Kelompok 13.

- **Tanggal Acuan Evaluasi Masa Berlaku**: `2026-12-15` (ISO `YYYY-MM-DD`).
- **Konsistensi Penamaan**: Seluruh ID individu menggunakan format `snake_case` yang identik pada fakta Prolog dan properti `nama` node `:Individual` di Neo4j.

---

## 1. Sumber Pengetahuan Regulasi

Pengetahuan domain diakuisisi dari dokumen regulasi dan publikasi resmi (bukan wawancara pakar):

| No | Sumber Resmi | Digunakan Untuk |
| :---: | :--- | :--- |
| 1 | **Keputusan Menteri LHK No. SK.9895/MenLHK-PHL/BPPHH/HPL.3/12/2022 (Lampiran 6)** | Aturan penerbitan dokumen legalitas kayu, klausa **Deklarasi Mandiri / DKP** (Deklarasi Kesesuaian Pemasok) untuk kayu hutan hak, **pengecualian spesies CITES**, dan larangan penerbitan dokumen. |
| 2 | **Peraturan Menteri Kehutanan No. 24 Tahun 2025** | Peristilahan resmi mutakhir: **S-Legalitas** (Sertifikat Legalitas), **LPVI** (Lembaga Penilai dan Verifikasi Independen), dan **Portal SILK**. |
| 3 | **Portal SILK Kementerian Kehutanan** | Struktur kategori pelaku usaha (PBPH, industri primer, eksportir, pedagang/TPT-KB) dan jenis dokumen angkutan/ekspor (`SKSHHK`, `SKSHHKO`, `SAKR`, `DKP`, `Dokumen V-Legal`). |
| 4 | **Pengumuman Publik Hasil Verifikasi LPVI (MUTU Certification & TUV Rheinland)** | Rujukan pola penomoran sertifikat S-Legalitas, lembaga penerbit, serta pola tanggal terbit dan masa berlaku sertifikat. |

### Ringkasan Aturan Regulasi yang Dimodelkan
1. **Validitas Sertifikat & Dokumen**:
   - `Sertifikat` (S-Legalitas) dan `DokumenEkspor` (V-Legal) wajib masih berlaku pada tanggal acuan ekspor (`masaBerlaku >= '2026-12-15'`).
   - `DokumenAngkutan` (`SKSHHK`, `SKSHHKO`, `SAKR`, `DKP`) berlaku selama jendela transit pengangkutan (Oktober 2026) sehingga diperiksa konsistensi rentangnya (`masaBerlaku >= tanggalTerbit`).
2. **Deklarasi Mandiri (DKP) — Default & Pengecualian**:
   - Secara default, hanya `PemasokHutanHak` dan `PedagangKayuHak` yang boleh memakai DKP; pelaku usaha lain (`PBPHHutanNegara`, `IndustriPrimer`, `EksportirProdukKayu`) secara default **tidak boleh** (`false`).
   - **Pengecualian (override ke `false`)**: (a) terdapat pembekuan/sengketa pada individu pemasok, (b) memasok batch yang memuat **spesies CITES**, atau (c) memasok kayu dari **Hutan Negara**.
3. **Propagasi Spesies CITES**:
   - Fakta spesies dicatat hanya pada `KayuBulat` di hulu; setiap `KayuOlahan` dan `ProdukJadi` yang diolah darinya mewarisi status CITES secara transitif sehingga DKP tidak berlaku pada rantai tersebut.
4. **Syarat Penerbitan Dokumen Ekspor (V-Legal)**:
   - Eksportir (`EksportirProdukKayu`) wajib (a) memiliki S-Legalitas yang aktif pada tanggal acuan, dan (b) memiliki produk ekspor yang **seluruh cabang rantai pasoknya** legal hingga asal hutan.

---

## 2. Skenario Rantai Pasok yang Disusun

Karena tidak tersedia registri rantai pasok publik yang dapat diunduh langsung, disusun **4 skenario rantai pasok terpadu** agar seluruh CQ (CQ1–CQ8) dapat diuji secara komprehensif:

1. **Rantai 1 — Legal Penuh (Hutan Negara Kaltim → Sawmill → Furniture Jepara)**: `kb_meranti_01` → `ko_meranti_01` → `produk_panel_meranti_01`, melalui **6 titik simpul pengangkutan** (`tpn_kaltim_01` s.d. `pelabuhan_tanjung_emas`), seluruh sertifikat aktif dan dokumen sah.
2. **Rantai 2 — Legal Penuh Komposit dengan DKP Valid (Hutan Hak Jateng + Hutan Negara Kaltim)**: `kb_jati_01` (DKP valid dari `kth_jati_makmur`) → `ko_jati_01` (`ud_kayu_rakyat`) digabung dengan `ko_meranti_01` menjadi `produk_meja_jati_01` (menguji multi-asal hutan di CQ3 dan validasi 2 cabang legal di CQ4).
3. **Rantai 3 — Pengecualian CITES & DKP Tidak Sah (Hutan Hak Kalbar)**: `kb_ramin_01` (*Gonystylus bancanus*, Apendiks II CITES) mencoba memakai `dkp_002` lalu diolah menjadi `ko_ramin_01` → `produk_lantai_ramin_01`; ditambah `kb_gaharu_01` (*Aquilaria malaccensis*, CITES, tanpa dokumen angkutan) dan `kth_sengketa_jatim` (pengecualian sanksi individu).
4. **Rantai 4 — Informasi Tidak Lengkap (Asal Hutan / Sertifikat Tidak Tercatat)**: `kb_misteri_01` (tanpa fakta `dipanenDari` dan tanpa dokumen) → `ko_campuran_01` → `produk_kerajinan_01` (eksportir `pt_ekspor_baru` tanpa fakta S-Legalitas) serta produk komposit `produk_kursi_campuran_01` (`ko_jati_01` legal + `ko_campuran_01` misteri, eksportir `pt_ekspor_tunas` bersertifikat aktif).

---

## 3. Katalog Lengkap 59 Individu

### 3.1 Asal Hutan (4 Individu)

| ID Individu | Kelas | `jenisHutan` | `lokasi` |
| :--- | :--- | :--- | :--- |
| `hutan_negara_kaltim_01` | `HutanNegara` | Hutan Negara | Kalimantan Timur |
| `hutan_negara_riau_01` | `HutanNegara` | Hutan Negara | Riau |
| `hutan_hak_jateng_01` | `HutanHak` | Hutan Hak | Jawa Tengah |
| `hutan_hak_kalbar_01` | `HutanHak` | Hutan Hak | Kalimantan Barat |

### 3.2 Spesies Kayu (5 Individu)

| ID Individu | Kelas | `namaIlmiah` | `statusCITES` |
| :--- | :--- | :--- | :--- |
| `spesies_meranti` | `SpesiesNonCITES` | *Shorea spp.* | Non-CITES |
| `spesies_jati` | `SpesiesNonCITES` | *Tectona grandis* | Non-CITES |
| `spesies_sengon` | `SpesiesNonCITES` | *Falcataria moluccana* | Non-CITES |
| `spesies_ramin` | `SpesiesCITES` | *Gonystylus bancanus* | Apendiks II |
| `spesies_gaharu` | `SpesiesCITES` | *Aquilaria malaccensis* | Apendiks II |

### 3.3 Pelaku Usaha (11 Individu)

| ID Individu | Kelas | `namaLengkap` | Catatan Skenario |
| :--- | :--- | :--- | :--- |
| `pt_rimba_borneo` | `PBPHHutanNegara` | PT Rimba Borneo Lestari | S-Legalitas aktif (`sert_slk_001`) |
| `pt_hutan_riau` | `PBPHHutanNegara` | PT Hutan Riau Makmur | S-Legalitas kedaluwarsa (`sert_slk_002`) |
| `kth_jati_makmur` | `PemasokHutanHak` | KTH Jati Makmur Blora | Boleh DKP (default `true`, tanpa pengecualian) |
| `kth_ramin_barat` | `PemasokHutanHak` | KTH Ramin Barat Kapuas | Tidak boleh DKP (pengecualian CITES) |
| `kth_sengketa_jatim` | `PemasokHutanHak` | KTH Sengketa Lestari Jatim | Tidak boleh DKP (`pengecualianDeklarasi: true`, sengketa lahan) |
| `ud_kayu_rakyat` | `PedagangKayuHak` | UD Kayu Rakyat Surakarta | Boleh DKP (default `true`, tanpa pengecualian) |
| `pt_sawmill_samarinda` | `IndustriPrimer` | PT Sawmill Samarinda Sejahtera | S-Legalitas aktif (`sert_slk_003`) |
| `pt_furniture_jepara` | `EksportirProdukKayu` | PT Furniture Jepara Ekspor | **Memenuhi syarat ekspor** (`sert_slk_004` aktif + produk legal) |
| `pt_ekspor_nusantara` | `EksportirProdukKayu` | PT Ekspor Nusantara Timber | Belum memenuhi syarat (`sert_slk_005` kedaluwarsa + produk CITES) |
| `pt_ekspor_baru` | `EksportirProdukKayu` | PT Ekspor Baru Mandiri | Belum memenuhi syarat (tidak memiliki fakta S-Legalitas) |
| `pt_ekspor_tunas` | `EksportirProdukKayu` | PT Ekspor Tunas Karya | Belum memenuhi syarat (`sert_slk_006` aktif, tapi produk campuran ilegal) |

### 3.4 Titik Simpul Pengangkutan (10 Individu)

| ID Individu | Kelas | Pengelola (`dikelolaOleh`) | Jalur Pengangkutan (`diangkutKe`) |
| :--- | :--- | :--- | :--- |
| `tpn_kaltim_01` | `TempatPengumpulan` | `pt_rimba_borneo` | → `tpk_hutan_kaltim` (Jalur 1, simpul 1/6) |
| `tpk_hutan_kaltim` | `TempatPengumpulan` | `pt_rimba_borneo` | → `tpk_antara_mahakam` (Jalur 1, simpul 2/6) |
| `tpk_antara_mahakam` | `TempatPenampungan` | `pt_rimba_borneo` | → `tpt_samarinda` (Jalur 1, simpul 3/6) |
| `tpt_samarinda` | `TempatPenampungan` | `pt_sawmill_samarinda` | → `gudang_jepara` (Jalur 1, simpul 4/6) |
| `gudang_jepara` | `TempatPenampungan` | `pt_furniture_jepara` | → `pelabuhan_tanjung_emas` (Jalur 1 & 2, simpul 5/6) |
| `pelabuhan_tanjung_emas` | `TempatPenampungan` | `pt_furniture_jepara` | Titik akhir ekspor (simpul 6/6) |
| `tpn_jateng_01` | `TempatPengumpulan` | `kth_jati_makmur` | → `tpt_pedagang_solo` (Jalur 2, simpul 1/4) |
| `tpt_pedagang_solo` | `TempatPenampungan` | `ud_kayu_rakyat` | → `gudang_jepara` (Jalur 2, simpul 2/4) |
| `tpn_kalbar_01` | `TempatPengumpulan` | `kth_ramin_barat` | → `tpt_pontianak` (Jalur 3, simpul 1/3) |
| `tpt_pontianak` | `TempatPenampungan` | `pt_ekspor_nusantara` | → `pelabuhan_tanjung_emas` (Jalur 3, simpul 2/3) |

### 3.5 Objek Kayu / Batch (14 Individu)

| ID Individu | Kelas | `volume` (m³) | `kodeHS` | Asal / Bahan Hulu | Spesies (dicatat hanya di `KayuBulat`) | Dokumen Penyerta | Pemasok / Produsen | Lokasi (`beradaDi`) |
| :--- | :--- | :---: | :---: | :--- | :--- | :--- | :--- | :--- |
| `kb_meranti_01` | `KayuBulat` | 45.0 | `4403.49` | `hutan_negara_kaltim_01` | `spesies_meranti` | `skshhk_001` | `pt_rimba_borneo` | `tpn_kaltim_01` |
| `ko_meranti_01` | `KayuOlahan` | 28.5 | `4407.25` | `kb_meranti_01` | *(inferensi)* | `skshhko_001` | `pt_sawmill_samarinda` | `tpt_samarinda` |
| `produk_panel_meranti_01` | `ProdukJadi` | 20.0 | `4412.31` | `ko_meranti_01` | *(inferensi)* | `vlegal_001` | `pt_furniture_jepara` | `pelabuhan_tanjung_emas` |
| `kb_jati_01` | `KayuBulat` | 18.0 | `4403.49` | `hutan_hak_jateng_01` | `spesies_jati` | `dkp_001` | `kth_jati_makmur` | `tpn_jateng_01` |
| `ko_jati_01` | `KayuOlahan` | 12.0 | `4407.29` | `kb_jati_01` | *(inferensi)* | `sakr_001` | `ud_kayu_rakyat` | `tpt_pedagang_solo` |
| `produk_meja_jati_01` | `ProdukJadi` | 10.5 | `9403.60` | `ko_jati_01`, `ko_meranti_01` | *(inferensi)* | `vlegal_002` | `pt_furniture_jepara` | `pelabuhan_tanjung_emas` |
| `kb_ramin_01` | `KayuBulat` | 12.0 | `4403.49` | `hutan_hak_kalbar_01` | `spesies_ramin` *(CITES)* | `dkp_002` *(tidak sah)* | `kth_ramin_barat` | `tpn_kalbar_01` |
| `ko_ramin_01` | `KayuOlahan` | 8.0 | `4407.29` | `kb_ramin_01` | *(inferensi CITES)* | `skshhko_002` | `pt_ekspor_nusantara` | `tpt_pontianak` |
| `produk_lantai_ramin_01` | `ProdukJadi` | 6.5 | `4409.29` | `ko_ramin_01` | *(inferensi CITES)* | *(tidak ada)* | `pt_ekspor_nusantara` | `tpt_pontianak` |
| `kb_gaharu_01` | `KayuBulat` | 2.5 | `1211.90` | `hutan_hak_kalbar_01` | `spesies_gaharu` *(CITES)* | *(tidak ada)* | `kth_ramin_barat` | *(tidak tercatat)* |
| `kb_misteri_01` | `KayuBulat` | 15.0 | `4403.99` | *(tidak tercatat)* | `spesies_sengon` | *(tidak ada)* | `pt_hutan_riau` | *(tidak tercatat)* |
| `ko_campuran_01` | `KayuOlahan` | 10.0 | `4407.99` | `kb_misteri_01` | *(inferensi)* | `skshhko_003` | `pt_hutan_riau` | *(tidak tercatat)* |
| `produk_kerajinan_01` | `ProdukJadi` | 5.0 | `4420.10` | `ko_campuran_01` | *(inferensi)* | *(tidak ada)* | `pt_ekspor_baru` | *(tidak tercatat)* |
| `produk_kursi_campuran_01` | `ProdukJadi` | 7.5 | `9401.69` | `ko_jati_01`, `ko_campuran_01` | *(inferensi)* | *(tidak ada)* | `pt_ekspor_tunas` | *(tidak tercatat)* |

### 3.6 Dokumen: Sertifikat, Dokumen Angkutan, dan Dokumen Ekspor (15 Individu)

#### A. Sertifikat S-Legalitas (`Sertifikat` — 6 Individu)

| ID Individu | `nomorDokumen` | `penerbitLPVI` | `tanggalTerbit` | `masaBerlaku` | Pemilik (`memilikiSertifikat`) | Status per `2026-12-15` |
| :--- | :--- | :--- | :---: | :---: | :--- | :---: |
| `sert_slk_001` | `SLK-MUTU-001/2024` | MUTU Certification | `2024-03-01` | `2027-03-01` | `pt_rimba_borneo` | Aktif |
| `sert_slk_002` | `SLK-TUV-002/2022` | TUV Rheinland | `2022-06-15` | `2025-06-15` | `pt_hutan_riau` | Kedaluwarsa |
| `sert_slk_003` | `SLK-MUTU-003/2024` | MUTU Certification | `2024-08-10` | `2027-08-10` | `pt_sawmill_samarinda` | Aktif |
| `sert_slk_004` | `SLK-TUV-004/2025` | TUV Rheinland | `2025-01-20` | `2028-01-20` | `pt_furniture_jepara` | Aktif |
| `sert_slk_005` | `SLK-MUTU-005/2022` | MUTU Certification | `2022-11-30` | `2025-11-30` | `pt_ekspor_nusantara` | Kedaluwarsa |
| `sert_slk_006` | `SLK-TUV-006/2024` | TUV Rheinland | `2024-09-01` | `2027-09-01` | `pt_ekspor_tunas` | Aktif |

#### B. Dokumen Angkutan (`DokumenAngkutan` — 7 Individu) & Dokumen Ekspor (`DokumenEkspor` — 2 Individu)

| ID Individu | Kelas | `jenisDokumen` | `nomorDokumen` | `tanggalTerbit` | `masaBerlaku` |
| :--- | :--- | :--- | :--- | :---: | :---: |
| `skshhk_001` | `DokumenAngkutan` | `SKSHHK` | `SKSHHK-KT-2026-001` | `2026-10-01` | `2026-10-15` |
| `skshhko_001` | `DokumenAngkutan` | `SKSHHKO` | `SKSHHKO-SMD-2026-014` | `2026-10-20` | `2026-11-05` |
| `dkp_001` | `DokumenAngkutan` | `DKP` | `DKP-JTG-2026-009` | `2026-10-05` | `2026-11-05` |
| `sakr_001` | `DokumenAngkutan` | `SAKR` | `SAKR-SLO-2026-021` | `2026-10-18` | `2026-11-01` |
| `dkp_002` | `DokumenAngkutan` | `DKP` | `DKP-KLB-2026-004` | `2026-09-10` | `2026-10-10` |
| `skshhko_002` | `DokumenAngkutan` | `SKSHHKO` | `SKSHHKO-PTK-2026-007` | `2026-09-25` | `2026-10-10` |
| `skshhko_003` | `DokumenAngkutan` | `SKSHHKO` | `SKSHHKO-RIU-2026-011` | `2026-10-12` | `2026-10-27` |
| `vlegal_001` | `DokumenEkspor` | `Dokumen V-Legal` | `VLG-ID-2026-00881` | `2026-11-10` | `2027-03-10` |
| `vlegal_002` | `DokumenEkspor` | `Dokumen V-Legal` | `VLG-ID-2026-00882` | `2026-11-15` | `2027-03-15` |
