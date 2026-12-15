# Final Project RSBP 2026 — Kelompok 13 (Pasangan C)

**Studi Komparatif Model Representasi Pengetahuan pada Domain Legalitas Kayu dan Rantai Kustodi SVLK**

- **Mata Kuliah**: Rekayasa Sistem Berbasis Pengetahuan (Kelas E)
- **Dosen Pengampu**: Nurul Fajrin Ariyani, S.Kom., M.Sc.
- **Pasangan Model**: **Pasangan C** — Rule-Based (**SWI-Prolog**) vs Knowledge Graph (**Neo4j + Cypher**)

---

## Anggota Kelompok 13 & Pembagian Peran

| NRP | Nama | Fokus Kontribusi (Sesuai Proposal) |
| :--- | :--- | :--- |
| 5025241238 | Malvin Jonathan | Skema konsep & relasi kedua model; rule rekursif & negation-as-failure di Prolog; matriks CQ & analisis perbandingan |
| 5025241191 | Antonius Andy Martono | Fakta & rule dasar Prolog untuk CQ1–CQ4; menguji seluruh query Prolog dan mencatat hasilnya |
| 5025241244 | Sinurat, Federico | Skrip Cypher dengan constraint keunikan & `MERGE` idempotent; query Cypher untuk CQ1–CQ4 |
| 5025241230 | Mohammad Najib Bahrudin | Akuisisi pengetahuan dari regulasi & penyusunan daftar individu; query Cypher untuk CQ5–CQ8; laporan & dokumentasi repositori |

---

## Deskripsi Singkat Domain

Model merepresentasikan legalitas kayu dan rantai kustodi (*Chain of Custody*) menurut **Sistem Verifikasi Legalitas dan Kelestarian (SVLK)** di Indonesia, mencakup asal kayu (*Hutan Negara* dan *Hutan Hak*), titik simpul pengangkutan sejak tebangan hingga pelabuhan ekspor (5–6 simpul), pelaku usaha di tiap simpul, transformasi produk kayu, dokumen angkutan dan sertifikat S-Legalitas, aturan Deklarasi Mandiri (DKP), pengecualian spesies CITES, serta syarat penerbitan Dokumen Ekspor (V-Legal).

---

## Competency Questions (CQ1–CQ8)

| Kode | Pertanyaan | Jenis |
| :---: | :--- | :--- |
| **CQ1** | Sertifikat apa yang dimiliki pemegang izin tertentu dan sampai kapan masa berlakunya? | Fakta |
| **CQ2** | Dokumen angkutan apa yang menyertai suatu batch kayu? | Fakta |
| **CQ3** | Dari asal hutan mana saja kayu pada suatu produk ekspor berasal, baik langsung maupun melalui rantai pengolahan? | Inferensi |
| **CQ4** | Produk ekspor mana yang seluruh rantai pasoknya legal? | Inferensi |
| **CQ5** | Pemasok mana yang boleh memakai deklarasi mandiri dan mana yang tidak? | Inferensi, pengecualian |
| **CQ6** | Batch mana yang memuat spesies CITES sehingga deklarasi mandiri tidak berlaku? | Inferensi, pengecualian |
| **CQ7** | Batch mana yang asal-usulnya tidak dapat dipastikan dari dokumen yang tersedia? | Informasi tidak lengkap |
| **CQ8** | Eksportir mana yang belum memenuhi syarat penerbitan dokumen ekspor? | Informasi tidak lengkap |

---

## Dokumen Tahap Awal (Urutan 1)

- [ProposalFP_Kelompok13.pdf](ProposalFP_Kelompok13.pdf) — Proposal domain, konsep awal, 8 CQ, dan rencana kontribusi Kelompok 13.
- [docs/sumber_dan_individu.md](docs/sumber_dan_individu.md) — Dokumentasi sumber pengetahuan regulasi SVLK dan katalog lengkap 59 individu skenario yang dipakai bersama di model SWI-Prolog dan Neo4j.

---

## Rencana Struktur Repositori

```text
RSBP_KELOMPO-13_FINAL-PRAKTIKUM/
├── ProposalFP_Kelompok13.pdf
├── README.md
├── docs/
│   ├── sumber_dan_individu.md      # Sumber regulasi SVLK & daftar 59 individu (Najib)
│   ├── skema_domain.md             # Hierarki konsep, relasi & pemetaan nama (Malvin)
│   ├── laporan_kelompok13.md       # Sumber laporan & analisis perbandingan (Malvin & Najib)
│   ├── Laporan_FP_RSBP_Kelompok13.pdf  # Laporan final PDF ≤10 halaman (Najib)
│   └── panduan_demo.md             # Panduan demo & materi presentasi (Tim)
├── prolog/
│   ├── svlk.pl                     # Fakta & rule dasar (Andy) + rule rekursif & NAF (Malvin)
│   ├── queries.pl                  # Pengujian CQ1–CQ8 (Andy)
│   └── results.txt                 # Hasil pengujian Prolog (Andy)
└── neo4j/
    ├── svlk.cypher                 # Struktur graph, constraint & MERGE (Rico)
    ├── queries.cypher              # Query CQ1–CQ4 (Rico) & CQ5–CQ8 (Najib)
    ├── results.md                  # Catatan hasil pengujian Neo4j (Rico & Najib)
    └── screenshots/                # Bukti tangkapan layar Neo4j Browser (Rico & Najib)
```
