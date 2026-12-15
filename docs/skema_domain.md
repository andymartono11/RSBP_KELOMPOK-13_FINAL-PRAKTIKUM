# Skema Konsep dan Relasi Kedua Model

Dokumen ini menetapkan skema bersama yang dipakai oleh Model 1 (SWI-Prolog, `prolog/svlk.pl`) dan Model 2 (Neo4j + Cypher, `neo4j/svlk.cypher`) pada domain Legalitas Kayu dan Rantai Kustodi SVLK. Kedua model wajib memakai nama kelas, relasi, dan individu yang sama agar setiap CQ dapat dibandingkan secara langsung.

## 1. Hierarki Konsep (4 Level, 27 Kelas)

```mermaid
graph TD
    Entitas --> PelakuUsaha
    Entitas --> ObjekKayu
    Entitas --> Dokumen
    Entitas --> TitikSimpul
    Entitas --> AsalHutan
    Entitas --> Spesies

    PelakuUsaha --> PemegangIzinHutan
    PelakuUsaha --> IndustriPengolahan
    PelakuUsaha --> Pedagang

    ObjekKayu --> KayuBulat
    ObjekKayu --> KayuOlahan
    ObjekKayu --> ProdukJadi

    Dokumen --> DokumenAngkutan
    Dokumen --> Sertifikat
    Dokumen --> DokumenEkspor

    TitikSimpul --> TempatPengumpulan
    TitikSimpul --> TempatPenampungan

    AsalHutan --> HutanNegara
    AsalHutan --> HutanHak

    Spesies --> SpesiesNonCITES
    Spesies --> SpesiesCITES

    PemegangIzinHutan --> PBPHHutanNegara
    PemegangIzinHutan --> PemasokHutanHak
    IndustriPengolahan --> IndustriPrimer
    IndustriPengolahan --> EksportirProdukKayu
    Pedagang --> PedagangKayuHak
```

| No | Kelas | Level | Superkelas | Keterangan |
| :---: | :--- | :---: | :--- | :--- |
| 1 | `Entitas` | 1 | | Akar taksonomi |
| 2 | `PelakuUsaha` | 2 | `Entitas` | Pihak yang memegang, mengolah, atau memperdagangkan kayu |
| 3 | `ObjekKayu` | 2 | `Entitas` | Batch kayu di sepanjang rantai kustodi |
| 4 | `Dokumen` | 2 | `Entitas` | Bukti legalitas yang menyertai batch atau pelaku |
| 5 | `TitikSimpul` | 2 | `Entitas` | Lokasi fisik pada jalur pengangkutan |
| 6 | `AsalHutan` | 2 | `Entitas` | Sumber kayu bulat |
| 7 | `Spesies` | 2 | `Entitas` | Jenis kayu |
| 8 | `PemegangIzinHutan` | 3 | `PelakuUsaha` | Pelaku hulu pemanen kayu |
| 9 | `IndustriPengolahan` | 3 | `PelakuUsaha` | Pengolah kayu bulat atau olahan |
| 10 | `Pedagang` | 3 | `PelakuUsaha` | Perantara perdagangan kayu |
| 11 | `KayuBulat` | 3 | `ObjekKayu` | Kayu hasil tebangan |
| 12 | `KayuOlahan` | 3 | `ObjekKayu` | Hasil pengolahan primer |
| 13 | `ProdukJadi` | 3 | `ObjekKayu` | Produk akhir siap ekspor |
| 14 | `DokumenAngkutan` | 3 | `Dokumen` | SKSHHK, SKSHHKO, SAKR, DKP |
| 15 | `Sertifikat` | 3 | `Dokumen` | S-Legalitas dari LPVI |
| 16 | `DokumenEkspor` | 3 | `Dokumen` | Dokumen V-Legal |
| 17 | `TempatPengumpulan` | 3 | `TitikSimpul` | TPn dan TPK hutan |
| 18 | `TempatPenampungan` | 3 | `TitikSimpul` | TPK antara, TPT, gudang, pelabuhan |
| 19 | `HutanNegara` | 3 | `AsalHutan` | Kawasan hutan negara |
| 20 | `HutanHak` | 3 | `AsalHutan` | Hutan di atas tanah hak |
| 21 | `SpesiesNonCITES` | 3 | `Spesies` | Spesies di luar daftar CITES |
| 22 | `SpesiesCITES` | 3 | `Spesies` | Spesies Apendiks CITES |
| 23 | `PBPHHutanNegara` | 4 | `PemegangIzinHutan` | Pemegang PBPH pada hutan negara |
| 24 | `PemasokHutanHak` | 4 | `PemegangIzinHutan` | Kelompok tani hutan hak, default boleh DKP |
| 25 | `IndustriPrimer` | 4 | `IndustriPengolahan` | Sawmill dan industri primer |
| 26 | `EksportirProdukKayu` | 4 | `IndustriPengolahan` | Industri lanjutan yang mengekspor |
| 27 | `PedagangKayuHak` | 4 | `Pedagang` | Pedagang kayu hutan hak, default boleh DKP |

Nilai default Deklarasi Mandiri (DKP) ditetapkan pada tingkat kelas dan diwariskan ke subkelas. Kelas paling spesifik menimpa kelas induknya:

| Kelas | `defaultDeklarasiMandiri` |
| :--- | :---: |
| `PelakuUsaha` | `false` |
| `PemasokHutanHak` | `true` |
| `PedagangKayuHak` | `true` |

## 2. Relasi Domain (10 Relasi)

| No | Relasi | Domain | Range | Sifat | Dipakai pada CQ |
| :---: | :--- | :--- | :--- | :--- | :--- |
| 1 | `diangkut_ke` | `TitikSimpul` | `TitikSimpul` | Transitif, 5 sampai 6 simpul | CQ3 |
| 2 | `diolah_menjadi` | `ObjekKayu` | `ObjekKayu` | Transitif, mendukung produk komposit | CQ3, CQ4, CQ6, CQ7 |
| 3 | `dipanen_dari` | `KayuBulat` | `AsalHutan` | Fungsional | CQ3, CQ4, CQ7 |
| 4 | `disertai_dokumen` | `ObjekKayu` | `Dokumen` | | CQ2, CQ4, CQ7 |
| 5 | `dikelola_oleh` | `TitikSimpul` | `PelakuUsaha` | | CQ3 |
| 6 | `memiliki_sertifikat` | `PelakuUsaha` | `Sertifikat` | | CQ1, CQ4, CQ8 |
| 7 | `berjenis_spesies` | `KayuBulat` | `Spesies` | Hanya di hulu, diwariskan lewat pengolahan | CQ6 |
| 8 | `dipasok_oleh` | `ObjekKayu` | `PelakuUsaha` | | CQ4, CQ5 |
| 9 | `diproduksi_oleh` | `ProdukJadi` | `EksportirProdukKayu` | | CQ4, CQ8 |
| 10 | `berada_di` | `ObjekKayu` | `TitikSimpul` | | CQ3 |

Relasi struktural di luar sepuluh relasi domain: `subkelas` (hierarki kelas), `instance_of` (keanggotaan individu), dan `atribut` (properti individu).

## 3. Konsistensi Penamaan Prolog dan Neo4j

| Konsep | Prolog (`prolog/svlk.pl`) | Neo4j (`neo4j/svlk.cypher`) |
| :--- | :--- | :--- |
| Kelas | atom PascalCase, contoh `'KayuBulat'` | node `:Class {nama: 'KayuBulat'}` |
| Individu | atom snake_case, contoh `kb_meranti_01` | node `:Individual {nama: 'kb_meranti_01'}` |
| Hierarki kelas | `subkelas(Sub, Super)` | `(:Class)-[:IS_A]->(:Class)` |
| Keanggotaan | `instance_of(Individu, Kelas)` | `(:Individual)-[:INSTANCE_OF]->(:Class)` |
| Atribut | `atribut(Individu, nama, Nilai)` | properti node, contoh `i.masaBerlaku` |
| Default DKP | `default_deklarasi_kelas(Kelas, Nilai)` | properti `c.defaultDeklarasiMandiri` |
| Pengangkutan | `diangkut_ke/2` | `:DIANGKUT_KE` |
| Pengolahan | `diolah_menjadi/2` | `:DIOLAH_MENJADI` |
| Asal panen | `dipanen_dari/2` | `:DIPANEN_DARI` |
| Dokumen penyerta | `disertai_dokumen/2` | `:DISERTAI_DOKUMEN` |
| Pengelola simpul | `dikelola_oleh/2` | `:DIKELOLA_OLEH` |
| Kepemilikan sertifikat | `memiliki_sertifikat/2` | `:MEMILIKI_SERTIFIKAT` |
| Spesies | `berjenis_spesies/2` | `:BERJENIS_SPESIES` |
| Pemasok batch | `dipasok_oleh/2` | `:DIPASOK_OLEH` |
| Produsen produk | `diproduksi_oleh/2` | `:DIPRODUKSI_OLEH` |
| Lokasi batch | `berada_di/2` | `:BERADA_DI` |

Aturan penamaan: nama relasi Prolog memakai snake_case huruf kecil, dan tipe relasi Neo4j memakai nama yang sama dalam UPPER_SNAKE_CASE. Nama kelas dan individu identik di kedua model, sehingga satu individu dapat ditelusuri dengan nama yang sama saat demo.