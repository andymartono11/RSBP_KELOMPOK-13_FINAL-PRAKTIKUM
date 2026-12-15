# Final Project RSBP 2026 — Kelompok 13 (Pasangan C)

**Studi Komparatif Model Representasi Pengetahuan: Rule-Based (SWI-Prolog) vs Knowledge Graph (Neo4j + Cypher) pada Domain Legalitas Kayu dan Rantai Kustodi SVLK**

| | |
| :--- | :--- |
| **Mata Kuliah** | Rekayasa Sistem Berbasis Pengetahuan (Kelas E) |
| **Dosen Pengampu** | Nurul Fajrin Ariyani, S.Kom., M.Sc. |
| **Kelompok** | Kelompok 13 |
| **Pasangan Model** | **Pasangan C** — Rule-Based (**SWI-Prolog**) & Knowledge Graph (**Neo4j + Cypher**) |
| **Proposal** | [ProposalFP_Kelompok13.pdf](ProposalFP_Kelompok13.pdf) |

---

## 1. Deskripsi Domain dan Sumber Pengetahuan

Domain yang dimodelkan adalah **legalitas kayu dan rantai kustodi (*Chain of Custody*)** menurut **Sistem Verifikasi Legalitas dan Kelestarian (SVLK)** di Indonesia. Model mencakup asal kayu (*Hutan Negara* dan *Hutan Hak*), titik simpul pengangkutan kayu sejak tempat pengumpulan di hutan hingga pelabuhan ekspor (5–6 simpul), pelaku usaha di setiap simpul, transformasi kayu (*Kayu Bulat* → *Kayu Olahan* → *Produk Jadi*), dokumen angkutan dan sertifikat yang menyertai setiap perpindahan, serta aturan regulasi mengenai kelayakan **Deklarasi Mandiri (DKP)**, **pengecualian spesies CITES**, dan **syarat penerbitan Dokumen Ekspor (V-Legal)**. Aspek keuangan/PNBP, prosedur audit lapangan LPVI, perhitungan neraca volume numerik, serta kelestarian hutan di luar legalitas berada di luar ruang lingkup model.

Pengetahuan diakuisisi dari empat sumber resmi (rincian lengkap dan katalog 59 individu tersedia di [docs/sumber_dan_individu.md](docs/sumber_dan_individu.md)):
1. **Keputusan Menteri LHK No. SK.9895/MenLHK-PHL/BPPHH/HPL.3/12/2022 (Lampiran 6)**: aturan penerbitan dokumen, klausa Deklarasi Mandiri (DKP) bagi kayu hutan hak, pengecualian spesies CITES, dan larangan penerbitan.
2. **Peraturan Menteri Kehutanan No. 24 Tahun 2025**: peristilahan mutakhir (*S-Legalitas*, *LPVI*, *Portal SILK*).
3. **Portal SILK Kementerian Kehutanan**: struktur pelaku usaha dan jenis dokumen angkutan/ekspor (*SKSHHK*, *SKSHHKO*, *SAKR*, *DKP*, *Dokumen V-Legal*).
4. **Pengumuman publik LPVI (MUTU Certification dan TUV Rheinland)**: rujukan format nomor sertifikat S-Legalitas dan masa berlakunya.

Karena tidak tersedia registri rantai pasok publik yang dapat diunduh langsung, individu disusun sebagai **dataset skenario bersama** yang identik pada kedua model, terdiri atas **27 kelas (4 level hierarki)**, **59 individu**, dan **162 relasi** (10 tipe relasi domain + `:IS_A` dan `:INSTANCE_OF`) dengan tanggal acuan evaluasi **`2026-12-15`**.

---

## 2. Rancangan Kedua Model

### 2.1 Skema Bersama (Konsistensi Penamaan)

Skema implementasi (rincian pemetaan antar-model tersedia di [docs/skema_domain.md](docs/skema_domain.md)) dikembangkan secara konsisten dari rancangan awal pada proposal: hierarki kelas diperdalam menjadi **4 tingkat** dengan penambahan dua cabang kelas (`AsalHutan` dan `Spesies`) agar target relasi `dipanenDari` dan `berjenisSpesies` terwakili eksplisit sebagai entitas, serta tiga relasi operasional (`dipasokOleh`, `diproduksiOleh`, `beradaDi`). Kelas `PemegangIzinHutan` dari proposal dipertahankan sebagai pengelompokan pelaku hulu pemanen kayu yang mencakup pemegang izin konsesi negara (`PBPHHutanNegara`) maupun kelompok tani pemilik hutan hak (`PemasokHutanHak`).

* **Hierarki Kelas (27 Kelas, 4 Level, akar `Entitas`)**:
  * `PelakuUsaha`: `PemegangIzinHutan` (`PBPHHutanNegara`, `PemasokHutanHak`), `IndustriPengolahan` (`IndustriPrimer`, `EksportirProdukKayu`), `Pedagang` (`PedagangKayuHak`).
  * `ObjekKayu`: `KayuBulat`, `KayuOlahan`, `ProdukJadi`.
  * `Dokumen`: `DokumenAngkutan`, `Sertifikat`, `DokumenEkspor`.
  * `TitikSimpul`: `TempatPengumpulan`, `TempatPenampungan`.
  * `AsalHutan`: `HutanNegara`, `HutanHak`.
  * `Spesies`: `SpesiesNonCITES`, `SpesiesCITES`.
* **Relasi Utama**: `diangkutKe`/`:DIANGKUT_KE` (transitif, 6 simpul), `diolahMenjadi`/`:DIOLAH_MENJADI` (transitif, termasuk produk komposit), `dipanenDari`/`:DIPANEN_DARI`, `disertaiDokumen`/`:DISERTAI_DOKUMEN`, `dikelolaOleh`/`:DIKELOLA_OLEH`, `memilikiSertifikat`/`:MEMILIKI_SERTIFIKAT`, `berjenisSpesies`/`:BERJENIS_SPESIES` (**disimpan hanya pada `KayuBulat`** agar propagasi spesies ke `KayuOlahan` dan `ProdukJadi` murni hasil inferensi), ditambah `dipasokOleh`, `diproduksiOleh`, dan `beradaDi`.
* **Validitas Tanggal**: `Sertifikat` (S-Legalitas) dan `DokumenEkspor` (V-Legal) dievaluasi aktif pada tanggal acuan ekspor (`2026-12-15`); `DokumenAngkutan` berlaku pada jendela transit pengangkutan (Oktober 2026) sehingga divalidasi konsistensi rentangnya (`masaBerlaku >= tanggalTerbit`).

### 2.2 Model 1 — Rule-Based (SWI-Prolog)
* Berkas: [prolog/svlk.pl](prolog/svlk.pl) | Uji otomatis: [prolog/queries.pl](prolog/queries.pl) | Hasil: [prolog/results.txt](prolog/results.txt)
* Memuat fakta taksonomi (`subkelas/2`), **59 individu**, dan **14 rules inferensi**: rule rekursif (`subkelas_transitif/2`, `asal_hutan_kayu/2`, `jalur_angkut/3` anti-siklus dengan `Visited`, `spesies_batch/2`, `memuat_spesies_cites/2`, `rantai_legal/1` dengan `forall/2`), mekanisme *default & exception* (`cari_default_kelas/2` + *cut* `!` dan `pengecualian_deklarasi_mandiri/2`), serta *negation-as-failure* (`\+`) untuk CQ7–CQ8.

### 2.3 Model 2 — Knowledge Graph (Neo4j + Cypher)
* Berkas: [neo4j/svlk.cypher](neo4j/svlk.cypher) | Query: [neo4j/queries.cypher](neo4j/queries.cypher) | Ringkasan hasil: [neo4j/results.md](neo4j/results.md)
* Menerapkan pola **`:Class` / `:Individual`** sesuai materi TM-09, `CREATE CONSTRAINT ... IF NOT EXISTS` pada `(:Class).nama` dan `(:Individual).nama`, serta seluruh pembangunan graf memakai **`MERGE`** agar 100% *idempotent*.
* Query Cypher mencakup seluruh fitur rubrik: *inheritance* (`[:IS_A*0..]`), *default & exception* (`ORDER BY jarakKelas ASC` + properti pengecualian & `EXISTS`), *transitivity* (`*`), pencarian jalur (`shortestPath`), dan pengecekan ketiadaan pola (`NOT EXISTS`).

---

## 3. Hasil Pengujian & Dokumentasi Tangkapan Layar (Neo4j & SWI-Prolog)

Seluruh **CQ1–CQ8** telah dijalankan dan diverifikasi menghasilkan keluaran yang 100% konsisten pada **SWI-Prolog 11.0.3** ([prolog/results.txt](prolog/results.txt)) dan **Neo4j Desktop 2 / Cypher 25** ([neo4j/results.md](neo4j/results.md)).

### 3.1 Bukti Uji Idempotency Neo4j (`svlk.cypher` Dijalankan 2×)
Setelah `neo4j/svlk.cypher` dijalankan berulang, jumlah tetap **`jumlahClass = 27`**, **`jumlahIndividual = 59`**, dan **`jumlahRelasi = 162`** tanpa duplikasi.

![Verifikasi Idempotency Neo4j](neo4j/screenshots/idempotency.png)

### 3.2 Dokumentasi Hasil Query Cypher CQ1–CQ4

#### CQ1 — Sertifikat Pemegang Izin Hutan & Masa Berlakunya
![Hasil CQ1](neo4j/screenshots/q1.png)

#### CQ2 — Dokumen Angkutan Penyerta Batch Kayu
![Hasil CQ2](neo4j/screenshots/q2.png)

#### CQ3a — Asal Hutan Produk Ekspor & Jejak Pengolahan (`[:DIOLAH_MENJADI*0..]`)
![Hasil CQ3a](neo4j/screenshots/q3a.png)

#### CQ3b — Jalur Pengangkutan Berbasis Produk & Pengelola Simpul (`shortestPath`)
![Hasil CQ3b Tabel](neo4j/screenshots/q3b.png)
![Visualisasi Graph 6 Simpul CQ3b](neo4j/screenshots/q3b-visual.png)

#### CQ4 — Validasi Legalitas Seluruh Rantai Pasok Produk Ekspor
![Hasil CQ4](neo4j/screenshots/q4.png)

### 3.3 Dokumentasi Hasil Query Cypher CQ5–CQ8

#### CQ5 — Kelayakan Deklarasi Mandiri / DKP (*Default & Exception* via `IS_A*0..`)
![Hasil CQ5](neo4j/screenshots/q5.png)

#### CQ6 — Batch Memuat Spesies CITES (*Propagasi Transitif dari `KayuBulat`*)
![Hasil CQ6](neo4j/screenshots/q6.png)

#### CQ7 — Batch dengan Asal-Usul Tidak Dapat Dipastikan (`NOT EXISTS`)
![Hasil CQ7](neo4j/screenshots/q7.png)

#### CQ8 — Status Syarat Penerbitan Dokumen Ekspor (`OPTIONAL MATCH` + `CALL` + `ALL/ANY`)
![Hasil CQ8](neo4j/screenshots/q8.png)

---

## 4. Analisis Perbandingan (Pasangan C)

### 4.1 Matriks Competency Questions (CQ1–CQ8) × Model

| CQ | Pertanyaan | Model 1 (SWI-Prolog) | Model 2 (Neo4j + Cypher) | Catatan |
| :---: | :--- | :--- | :--- | :--- |
| **CQ1** | Sertifikat apa yang dimiliki pemegang izin tertentu dan sampai kapan masa berlakunya? | **Penuh** (`sertifikat_pemegang_izin/5` + `adalah_kelas/2`). Hasil: `pt_rimba_borneo` (`sert_slk_001`, `2027-03-01`, aktif); `pt_hutan_riau` (`sert_slk_002`, `2025-06-15`, kedaluwarsa). | **Penuh** (`[:INSTANCE_OF]->(:Class)-[:IS_A*0..]->(:Class {nama:'PemegangIzinHutan'})` + `[:MEMILIKI_SERTIFIKAT]`). Hasil identik. | Hasil sama; keduanya memakai pewarisan kelas (`subkelas_transitif` vs `IS_A*0..`). |
| **CQ2** | Dokumen angkutan apa yang menyertai suatu batch kayu? | **Penuh** (`dokumen_angkutan_batch/4`). Hasil: 7 pasangan batch–dokumen (`kb_meranti_01`→`skshhk_001`, dst.). | **Penuh** (`MATCH (b)-[:DISERTAI_DOKUMEN]->(d)` dengan filter `:IS_A*0..` ke `DokumenAngkutan`). Hasil identik. | Hasil sama; pencarian fakta langsung dengan filter kelas induk. |
| **CQ3** | Dari asal hutan mana saja kayu pada suatu produk ekspor berasal, baik langsung maupun melalui rantai pengolahan? | **Penuh** (rule rekursif `asal_hutan_kayu/2` & `jalur_kustodi_produk/4`). `produk_panel_meranti_01`→`[hutan_negara_kaltim_01]`; `produk_meja_jati_01`→`[hutan_hak_jateng_01, hutan_negara_kaltim_01]`; `produk_lantai_ramin_01`→`[hutan_hak_kalbar_01]`; `produk_kursi_campuran_01`→`[hutan_hak_jateng_01]`; `produk_kerajinan_01`→tidak ditemukan. Jalur 6, 4, dan 2 simpul beserta pengelola terlacak. | **Penuh** (`[:DIOLAH_MENJADI*0..]` & `shortestPath((asal)-[:DIANGKUT_KE*1..]->(tujuan))` terhubung lewat `:BERADA_DI` dan `:DIKELOLA_OLEH`). Hasil identik + visualisasi graf. | Semantik hasil & mekanisme berbeda: `jalur_angkut/3` Prolog menemukan **seluruh jalur sederhana** via *backtracking* (butuh `Visited` manual), sedangkan `shortestPath` Cypher mengembalikan **1 jalur terpendek** beserta objek graf visual. |
| **CQ4** | Produk ekspor mana yang seluruh rantai pasoknya legal? | **Penuh** (rule rekursif `rantai_legal/1` + `forall/2`). Legal: `produk_panel_meranti_01`, `produk_meja_jati_01`. Gagal: `produk_lantai_ramin_01`, `produk_kerajinan_01`, `produk_kursi_campuran_01`. | **Penuh** (`[:DIOLAH_MENJADI*0..]` + subquery `CALL (b) { ... }` + `EXISTS` + `ALL(...)`). Hasil identik + daftar `simpulBermasalah`. | **Perbedaan arsitektural signifikan**: Prolog modular via komposisi rule; Cypher harus menyalin ulang logika default/exception DKP & legalitas ke dalam query (berisiko *rule drift*). |
| **CQ5** | Pemasok mana yang boleh memakai deklarasi mandiri dan mana yang tidak? | **Penuh** (`boleh_deklarasi_mandiri/1` & `tidak_boleh_deklarasi_mandiri/2`). Boleh: `kth_jati_makmur`, `ud_kayu_rakyat`. Tidak boleh: `kth_ramin_barat` (CITES), `kth_sengketa_jatim` (sanksi individu), dan 7 pelaku non-hutan-hak. | **Penuh** (`IS_A*0..` diurutkan `length(path) ASC` untuk default kelas terdekat + `pengecualianDeklarasi` + `EXISTS` CITES/HutanNegara). Hasil identik. | Penanganan *default & exception* di Prolog deklaratif dan dapat dipanggil ulang rule lain; di Cypher harus dihitung ulang per query. |
| **CQ6** | Batch mana yang memuat spesies CITES sehingga deklarasi mandiri tidak berlaku? | **Penuh** (rule rekursif `spesies_batch/2` & `memuat_spesies_cites/2`). Hasil: `kb_gaharu_01`, `kb_ramin_01`, `ko_ramin_01`, `produk_lantai_ramin_01`. | **Penuh** (`MATCH (b)<-[:DIOLAH_MENJADI*0..]-(sumber)-[:BERJENIS_SPESIES]->(sp)` ke `SpesiesCITES`). Hasil identik. | Karena `:BERJENIS_SPESIES` hanya disimpan di `KayuBulat`, deteksi `ko_ramin_01` dan `produk_lantai_ramin_01` adalah **murni inferensi transitif/rekursif**. |
| **CQ7** | Batch mana yang asal-usulnya tidak dapat dipastikan dari dokumen yang tersedia? | **Penuh** (*negation-as-failure* `\+ asal_hutan_kayu`, `\+ disertai_dokumen`, `memiliki_hulu_tanpa_asal`). Hasil: `kb_gaharu_01`, `kb_misteri_01`, `ko_campuran_01`, `produk_kerajinan_01`, `produk_kursi_campuran_01`, `produk_lantai_ramin_01`. | **Penuh** (`NOT EXISTS { ... }` dan pengecekan cabang `KayuBulat` tanpa `:DIPANEN_DARI`). Hasil identik. | Berbeda dari ekspektasi awal proposal, `NOT EXISTS` di Cypher juga beroperasi secara *closed world* atas graf tersimpan sehingga hasil identik, namun berbeda pada komposabilitas negasi. |
| **CQ8** | Eksportir mana yang belum memenuhi syarat penerbitan dokumen ekspor? | **Penuh** (`belum_memenuhi_syarat_ekspor/2` dengan `\+`). Memenuhi: `pt_furniture_jepara`. Belum memenuhi: `pt_ekspor_baru`, `pt_ekspor_nusantara`, `pt_ekspor_tunas`. | **Penuh** (`OPTIONAL MATCH` + subquery `CALL (b) { ... }` + `EXISTS` + `ALL`/`ANY` dengan duplikasi logika legalitas rantai). Hasil identik. | **Kontras maintainability terbesar**: Prolog hanya ~12 baris karena memanggil ulang `produk_ekspor_legal/1`; Cypher >60 baris karena tidak memiliki mekanisme *rule reuse*. |

### 4.2 Pembahasan Perbedaan Mendalam

1. **Rule Rekursif vs *Variable-Length Path* & Pencarian Jalur (CQ3)**:
   * **SWI-Prolog** menggunakan resolusi SLD (*depth-first search* dengan *backtracking*). Pengembang wajib menjaga siklus secara manual melalui daftar `Visited` (`\+ member(Berikutnya, Visited)`). Hasil `jalur_angkut/3` mengembalikan seluruh jalur sederhana sebagai *list* teks.
   * **Neo4j + Cypher** mengekspresikan transitivitas secara deklaratif lewat `[:DIOLAH_MENJADI*0..]` dan `shortestPath((asal)-[:DIANGKUT_KE*1..]->(tujuan))` (mengembalikan 1 jalur terpendek beserta visualisasi graf 6 simpul). Secara arsitektural, *relationship isomorphism* bawaan dan *index-free adjacency* dirancang agar efisien pada graf berskala besar *(meski pada dataset 59 node perbedaan latensi belum signifikan)*.

2. **Komposisi Aturan, *Maintainability*, dan Risiko *Rule Drift* (CQ4, CQ5, CQ8)**:
   * Di **SWI-Prolog**, aturan regulasi membentuk *composable rules*: `belum_memenuhi_syarat_ekspor/2` (CQ8) memanggil `produk_ekspor_legal/1` (CQ4) → `rantai_legal/1` (`forall/2`) → `boleh_deklarasi_mandiri/1` (CQ5) & `memuat_spesies_cites/2` (CQ6). Jika regulasi berubah, cukup mengubah **satu klausa di satu tempat**.
   * Di **Neo4j + Cypher**, *property graph* tidak menyimpan lapisan rule inferensi sehingga logika default kelas terdekat (`ORDER BY jarakKelas ASC`) dan pengecualian harus disalin ulang ke CQ4, CQ5, dan CQ8. Selama pengembangan, kami langsung menemui fenomena ***rule drift*** ketika CQ4 dan CQ8 sempat tidak sinkron dengan CQ5 sebelum akhirnya diseragamkan via subquery `CALL (b) { ... }`.

3. **Penanganan Informasi Tidak Lengkap & Klarifikasi Ekspektasi Proposal (CQ7 & CQ8)**:
   * Proposal awal sempat memperkirakan perbedaan CWA pada CQ7–CQ8 (sisa rancangan cadangan Pasangan A/OWL). Pada **Pasangan C**, baik `\+` di Prolog maupun `NOT EXISTS` di Neo4j sama-sama beroperasi secara *closed world* atas data tersimpan sehingga jawaban akhirnya identik. Perbedaannya terletak pada daya ekspresi: Prolog dapat menegasi langsung predikat hasil inferensi rekursif (`\+ produk_ekspor_legal(Produk)`), sedangkan Cypher merakitnya melalui pipeline `OPTIONAL MATCH → CALL → WITH → ALL/ANY`.

### 4.3 Rekomendasi untuk Domain SVLK

* **Model lebih tepat untuk mesin kepatuhan regulasi SVLK**: **Rule-Based (SWI-Prolog)** ketika prioritas utama adalah evaluasi aturan legalitas berlapis yang penuh pengecualian (DKP, CITES, larangan penerbitan) dan rentan berubah mengikuti revisi Peraturan Menteri Kehutanan, karena *rule maintainability* jauh lebih bersih dan bebas duplikasi.
* **Kondisi ketika Knowledge Graph (Neo4j + Cypher) justru lebih unggul**:
  1. **Skala jaringan rantai pasok nasional (Portal SILK)** dengan jutaan batch dan banyak titik simpul pengangkutan (*multi-hop path finding*, `shortestPath`, deteksi anomali topologi, dan audit visual rantai kustodi lintas pulau).
  2. **Kebutuhan basis data produksi & eksplorasi auditor**: persistensi ACID, constraint integritas skema, *idempotent upsert* (`MERGE`), dan visualisasi graf langsung di Neo4j Browser.
* Pada implementasi dunia nyata berskala besar, **arsitektur hibrida** (Neo4j sebagai repositori graf rantai pasok + mesin rule untuk validasi kepatuhan regulasi) merupakan solusi paling optimal.

---

## 5. Tabel Kontribusi Aktual

| NRP | Nama | Kontribusi Aktual |
| :--- | :--- | :--- |
| 5025241238 | **Malvin Jonathan** | Menyusun skema taksonomi 4 level dan konsistensi penamaan kedua model (`docs/skema_domain.md`); merancang rule rekursif (`rantai_legal/1`, `jalur_angkut/3`), default/exception, dan NAF (`\+`) di `prolog/svlk.pl`; menyusun matriks CQ dan analisis perbandingan. |
| 5025241191 | **Antonius Andy Martono** | Mengimplementasikan fakta individu dan rule dasar Prolog (CQ1–CQ4); menyusun skrip pengujian `prolog/queries.pl`; menguji seluruh CQ1–CQ8 di SWI-Prolog dan mendokumentasikan `prolog/results.txt`. |
| 5025241244 | **Sinurat, Federico** | Membangun skrip Knowledge Graph `neo4j/svlk.cypher` dengan pola `:Class`/`:Individual`, constraint keunikan, dan `MERGE` idempotent; menyusun query Cypher CQ1–CQ4 (inheritance, transitivity, path finding). |
| 5025241230 | **Mohammad Najib Bahrudin** | Melakukan akuisisi regulasi (SK.9895/2022 Lampiran 6, Permenhut No. 24/2025, SILK, LPVI) dan penyusunan 59 individu skenario (`docs/sumber_dan_individu.md`); menyusun query Cypher CQ5–CQ8; menjalankan pengujian menyeluruh Neo4j (CQ1–CQ8 + idempotency) beserta tangkapan layarnya (`neo4j/screenshots/`, `neo4j/results.md`); menyusun laporan dan dokumentasi repositori. |

---

## 6. Catatan Integritas Akademik (Penggunaan Alat Bantu AI)

Sesuai ketentuan integritas akademik Final Project RSBP 2026, kelompok mencatat bahwa alat bantu AI digunakan secara terbatas untuk:
1. Memverifikasi sintaks SWI-Prolog (penanganan *cut* pada pewarisan default dan pencegahan duplikasi solusi *backtracking*) serta sintaks Cypher Neo4j 5.x / Cypher 25 (`CALL (b) { ... }`, `EXISTS { MATCH ... }`, `MERGE`, dan `CREATE CONSTRAINT`).
2. Membantu review konsistensi antar-model (audit propagasi `berjenis_spesies` dan penyeragaman logika CQ4/CQ5/CQ8), menyusun kerangka skrip pengujian otomatis (`prolog/queries.pl`), penataan dokumentasi repositori, serta penyuntingan redaksi laporan.

Seluruh pemilihan domain SVLK, akuisisi regulasi, perancangan 8 Competency Questions, pemodelan konsep/relasi, pengujian langsung di SWI-Prolog & Neo4j Desktop 2, serta analisis perbandingan telah ditelaah dan sepenuhnya dipahami serta dipertanggungjawabkan oleh seluruh anggota Kelompok 13.

---

## 7. Struktur Repositori & Cara Menjalankan

```text
RSBP_KELOMPOK-13_FINAL-PRAKTIKUM/
├── ProposalFP_Kelompok13.pdf        # Proposal Domain & CQ Kelompok 13 (Final)
├── README.md                        # Laporan lengkap, screenshot hasil, analisis, & kontribusi
├── docs/
│   ├── sumber_dan_individu.md       # Dokumentasi sumber regulasi SVLK & katalog 59 individu
│   └── skema_domain.md              # Hierarki konsep, relasi & pemetaan nama kedua model
├── prolog/
│   ├── svlk.pl                      # Basis pengetahuan SWI-Prolog (59 individu + 14 rules)
│   ├── queries.pl                   # Skrip pengujian otomatis CQ1–CQ8
│   └── results.txt                  # Output aktual SWI-Prolog CQ1–CQ8
└── neo4j/
    ├── svlk.cypher                  # Skrip build Knowledge Graph (CONSTRAINT + MERGE idempotent)
    ├── queries.cypher               # Query Cypher CQ1–CQ8 + verifikasi idempotency
    ├── results.md                   # Ringkasan tabel & tangkapan layar hasil Neo4j
    └── screenshots/                 # Bukti tangkapan layar idempotency & CQ1–CQ8
```

### Menjalankan Model SWI-Prolog
```bash
# Jalankan seluruh CQ1–CQ8 otomatis:
swipl -q -s prolog/queries.pl -g run_all_cqs -t halt

# Mode interaktif (untuk demo & live modification; ketik `make.` untuk reload):
swipl prolog/svlk.pl
```
*(Alternatif web tanpa instalasi: tempel isi `prolog/svlk.pl` ke https://swish.swi-prolog.org/.)*

### Menjalankan Model Neo4j + Cypher
1. Buka **Neo4j Desktop 2** → jalankan instance lokal (`SVLK Kelompok 13`) → buka menu **Query**.
2. Jalankan [neo4j/svlk.cypher](neo4j/svlk.cypher) (jalankan 2× untuk verifikasi idempotency → tetap **27 `:Class`**, **59 `:Individual`**, **162 relasi**).
3. Jalankan query **CQ1–CQ8** satu per satu dari [neo4j/queries.cypher](neo4j/queries.cypher).
