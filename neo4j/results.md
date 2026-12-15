# Hasil Pengujian Query Cypher (CQ1–CQ8) — Neo4j 2026.11.0 (Cypher 25)

Instance: `SVLK Kelompok 13` (`Neo4j Desktop 2`)  
Database: `neo4j` (Cypher 25)  
Skrip graf: [svlk.cypher](svlk.cypher) | Daftar query: [queries.cypher](queries.cypher)

---

## Verifikasi Idempotency (`MERGE` + `CONSTRAINT`, Dijalankan 2×)

Setelah menjalankan `neo4j/svlk.cypher` secara berulang, jumlah node dan relasi tetap konsisten tanpa duplikasi:

| `jumlahClass` | `jumlahIndividual` | `jumlahRelasi` |
| :---: | :---: | :---: |
| `27` | `59` | `162` |

![Verifikasi Idempotency Neo4j](screenshots/idempotency.png)

---

## CQ1 — Sertifikat Pemegang Izin Hutan & Masa Berlakunya

| `pemegangIzin` | `namaPerusahaan` | `idSertifikat` | `nomorSertifikat` | `penerbitLPVI` | `masaBerlaku` | `status` |
| :--- | :--- | :--- | :--- | :--- | :---: | :---: |
| `pt_hutan_riau` | PT Hutan Riau Makmur | `sert_slk_002` | `SLK-TUV-002/2022` | TUV Rheinland | `2025-06-15` | `kedaluwarsa` |
| `pt_rimba_borneo` | PT Rimba Borneo Lestari | `sert_slk_001` | `SLK-MUTU-001/2024` | MUTU Certification | `2027-03-01` | `aktif` |

![Hasil CQ1](screenshots/q1.png)

---

## CQ2 — Dokumen Angkutan Penyerta Batch Kayu

| `batchKayu` | `jenisKayu` | `idDokumen` | `jenisDokumen` | `nomorDokumen` | `tanggalTerbit` |
| :--- | :--- | :--- | :--- | :--- | :---: |
| `kb_jati_01` | `KayuBulat` | `dkp_001` | `DKP` | `DKP-JTG-2026-009` | `2026-10-05` |
| `kb_meranti_01` | `KayuBulat` | `skshhk_001` | `SKSHHK` | `SKSHHK-KT-2026-001` | `2026-10-01` |
| `kb_ramin_01` | `KayuBulat` | `dkp_002` | `DKP` | `DKP-KLB-2026-004` | `2026-09-10` |
| `ko_campuran_01` | `KayuOlahan` | `skshhko_003` | `SKSHHKO` | `SKSHHKO-RIU-2026-011` | `2026-10-12` |
| `ko_jati_01` | `KayuOlahan` | `sakr_001` | `SAKR` | `SAKR-SLO-2026-021` | `2026-10-18` |
| `ko_meranti_01` | `KayuOlahan` | `skshhko_001` | `SKSHHKO` | `SKSHHKO-SMD-2026-014` | `2026-10-20` |
| `ko_ramin_01` | `KayuOlahan` | `skshhko_002` | `SKSHHKO` | `SKSHHKO-PTK-2026-007` | `2026-09-25` |

![Hasil CQ2](screenshots/q2.png)

---

## CQ3 — Asal Hutan Produk Ekspor & Jalur Pengangkutan (Transitivity & Path Finding)

### CQ3a — Asal Hutan & Jejak Pengolahan

| `produkEkspor` | `daftarAsalHutan` | `jejakPengolahan` |
| :--- | :--- | :--- |
| `produk_kerajinan_01` | `[]` | `[]` |
| `produk_kursi_campuran_01` | `["hutan_hak_jateng_01"]` | `[["hutan_hak_jateng_01", "kb_jati_01", "ko_jati_01", "produk_kursi_campuran_01"]]` |
| `produk_lantai_ramin_01` | `["hutan_hak_kalbar_01"]` | `[["hutan_hak_kalbar_01", "kb_ramin_01", "ko_ramin_01", "produk_lantai_ramin_01"]]` |
| `produk_meja_jati_01` | `["hutan_negara_kaltim_01", "hutan_hak_jateng_01"]` | 2 jalur cabang (`kb_meranti_01` & `kb_jati_01`) |
| `produk_panel_meranti_01` | `["hutan_negara_kaltim_01"]` | `[["hutan_negara_kaltim_01", "kb_meranti_01", "ko_meranti_01", "produk_panel_meranti_01"]]` |

![Hasil CQ3a](screenshots/q3a.png)

### CQ3b — Jalur Pengangkutan Berbasis Produk & Pengelola Tiap Simpul
Ditemukan 4 jalur kustodi (`produk_lantai_ramin_01` 2 simpul, `produk_meja_jati_01` dari `kb_jati_01` 4 simpul, `produk_meja_jati_01` dari `kb_meranti_01` 6 simpul, dan `produk_panel_meranti_01` dari `kb_meranti_01` 6 simpul).

![Hasil CQ3b](screenshots/q3b.png)
![Visualisasi Graph CQ3b (6 Simpul)](screenshots/q3b-visual.png)

---

## CQ4 — Produk Ekspor dengan Seluruh Rantai Pasok Legal

| `produkEkspor` | `seluruhRantaiLegal` | `simpulBermasalah` |
| :--- | :---: | :--- |
| `produk_meja_jati_01` | `TRUE` | `[]` |
| `produk_panel_meranti_01` | `TRUE` | `[]` |
| `produk_kerajinan_01` | `FALSE` | `["produk_kerajinan_01", "ko_campuran_01", "kb_misteri_01"]` |
| `produk_kursi_campuran_01` | `FALSE` | `["produk_kursi_campuran_01", "ko_campuran_01", "kb_misteri_01"]` |
| `produk_lantai_ramin_01` | `FALSE` | `["produk_lantai_ramin_01", "ko_ramin_01", "kb_ramin_01"]` |

![Hasil CQ4](screenshots/q4.png)

---

## CQ5 — Kelayakan Deklarasi Mandiri / DKP (Default & Exception via `IS_A*0..`)

| `pelakuUsaha` | `defaultKelas` | `bolehDeklarasiMandiri` | `keterangan` |
| :--- | :---: | :---: | :--- |
| `kth_jati_makmur` | `TRUE` | `TRUE` | Memenuhi syarat default tanpa pengecualian |
| `ud_kayu_rakyat` | `TRUE` | `TRUE` | Memenuhi syarat default tanpa pengecualian |
| `kth_ramin_barat` | `TRUE` | `FALSE` | Memasok batch yang memuat spesies CITES |
| `kth_sengketa_jatim` | `TRUE` | `FALSE` | Status pembekuan izin / sengketa lahan |
| 7 pelaku non-hutan-hak (`pt_ekspor_baru`, `pt_ekspor_nusantara`, `pt_ekspor_tunas`, `pt_furniture_jepara`, `pt_hutan_riau`, `pt_rimba_borneo`, `pt_sawmill_samarinda`) | `FALSE` | `FALSE` | Bukan kategori pemasok/pedagang hutan hak (default kelas = false) |

![Hasil CQ5](screenshots/q5.png)

---

## CQ6 — Batch Memuat Spesies CITES (Propagasi Transitif)

| `batchKayu` | `kodeHS` | `spesiesCITES` | `namaIlmiah` | `statusDeklarasi` |
| :--- | :---: | :--- | :--- | :--- |
| `kb_gaharu_01` | `1211.90` | `["spesies_gaharu"]` | `["Aquilaria malaccensis"]` | Deklarasi mandiri TIDAK BERLAKU (pengecualian CITES) |
| `kb_ramin_01` | `4403.49` | `["spesies_ramin"]` | `["Gonystylus bancanus"]` | Deklarasi mandiri TIDAK BERLAKU (pengecualian CITES) |
| `ko_ramin_01` | `4407.29` | `["spesies_ramin"]` | `["Gonystylus bancanus"]` | Deklarasi mandiri TIDAK BERLAKU (pengecualian CITES) |
| `produk_lantai_ramin_01` | `4409.29` | `["spesies_ramin"]` | `["Gonystylus bancanus"]` | Deklarasi mandiri TIDAK BERLAKU (pengecualian CITES) |

![Hasil CQ6](screenshots/q6.png)

---

## CQ7 — Batch dengan Asal-Usul Tidak Dapat Dipastikan (`NOT EXISTS`)

| `batchKayu` | `daftarAlasan` |
| :--- | :--- |
| `kb_gaharu_01` | `["Tidak disertai dokumen angkutan/ekspor"]` |
| `kb_misteri_01` | `["Asal hutan tidak tercatat atau tidak dapat dilacak dari hulu", "Tidak disertai dokumen angkutan/ekspor"]` |
| `ko_campuran_01` | `["Asal hutan tidak tercatat atau tidak dapat dilacak dari hulu"]` |
| `produk_kerajinan_01` | `["Asal hutan tidak tercatat atau tidak dapat dilacak dari hulu", "Tidak disertai dokumen angkutan/ekspor"]` |
| `produk_kursi_campuran_01` | `["Salah satu cabang bahan hulu tidak memiliki asal hutan tercatat", "Tidak disertai dokumen angkutan/ekspor"]` |
| `produk_lantai_ramin_01` | `["Tidak disertai dokumen angkutan/ekspor"]` |

![Hasil CQ7](screenshots/q7.png)

---

## CQ8 — Status Syarat Penerbitan Dokumen Ekspor (`OPTIONAL MATCH` + `CALL` + `ALL/ANY`)

| `eksportir` | `namaPerusahaan` | `memenuhiSyaratEkspor` | `daftarKekurangan` |
| :--- | :--- | :---: | :--- |
| `pt_ekspor_baru` | PT Ekspor Baru Mandiri | `FALSE` | `["Tidak memiliki sertifikat S-Legalitas (informasi tidak tercatat)", "Belum memiliki produk ekspor dengan seluruh rantai pasok legal"]` |
| `pt_ekspor_nusantara` | PT Ekspor Nusantara Timber | `FALSE` | `["Sertifikat S-Legalitas sudah kedaluwarsa", "Belum memiliki produk ekspor dengan seluruh rantai pasok legal"]` |
| `pt_ekspor_tunas` | PT Ekspor Tunas Karya | `FALSE` | `["Belum memiliki produk ekspor dengan seluruh rantai pasok legal"]` |
| `pt_furniture_jepara` | PT Furniture Jepara Ekspor | `TRUE` | `[]` |

![Hasil CQ8](screenshots/q8.png)
