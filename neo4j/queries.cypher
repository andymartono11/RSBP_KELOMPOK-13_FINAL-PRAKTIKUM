// ==============================================================================
// DAFTAR QUERY COMPETENCY QUESTIONS (CQ1 - CQ8) - NEO4J CYPHER (5.x)
// Final Project RSBP 2026 - Kelompok 13 (Pasangan C)
//
// Mencakup seluruh fitur wajib rubrik Knowledge Graph:
//   1. Inheritance via [:IS_A*0..]              -> CQ1, CQ2, CQ4, CQ5, CQ6, CQ7, CQ8
//   2. Default & Exception (class + individual) -> CQ4, CQ5, CQ6, CQ8
//   3. Transitivity (variable-length path *)    -> CQ3, CQ4, CQ6, CQ7
//   4. Pencarian jalur (path finding)           -> CQ3a, CQ3b (berbasis batch), CQ4
//
// Jalankan tiap blok query satu per satu di Neo4j Browser.
// ==============================================================================

// ------------------------------------------------------------------------------
// VERIFIKASI AWAL: Cek jumlah node (:Class & :Individual) dan idempotency
// (Jalankan sebelum & sesudah menjalankan ulang svlk.cypher -> tetap 27 & 59)
// ------------------------------------------------------------------------------
MATCH (c:Class) WITH count(c) AS jumlahClass
MATCH (i:Individual) WITH jumlahClass, count(i) AS jumlahIndividual
MATCH ()-[r]->()
RETURN jumlahClass, jumlahIndividual, count(r) AS jumlahRelasi;


// ==============================================================================
// CQ1 (Fakta + Inheritance IS_A*0..)
// "Sertifikat apa yang dimiliki pemegang izin tertentu dan sampai kapan masa berlakunya?"
// ==============================================================================
MATCH (p:Individual)-[:INSTANCE_OF]->(:Class)-[:IS_A*0..]->(:Class {nama: 'PemegangIzinHutan'})
MATCH (p)-[:MEMILIKI_SERTIFIKAT]->(s:Individual)
RETURN p.nama AS pemegangIzin,
       p.namaLengkap AS namaPerusahaan,
       s.nama AS idSertifikat,
       s.nomorDokumen AS nomorSertifikat,
       s.penerbitLPVI AS penerbitLPVI,
       s.masaBerlaku AS masaBerlaku,
       CASE WHEN s.masaBerlaku >= '2026-12-15' THEN 'aktif' ELSE 'kedaluwarsa' END AS status
ORDER BY pemegangIzin;

// Variasi CQ1 untuk pemegang izin spesifik (misal pt_rimba_borneo):
MATCH (p:Individual {nama: 'pt_rimba_borneo'})-[:MEMILIKI_SERTIFIKAT]->(s:Individual)
RETURN p.nama AS pemegangIzin, s.nomorDokumen AS nomor, s.masaBerlaku AS masaBerlaku;


// ==============================================================================
// CQ2 (Fakta + Inheritance IS_A*0..)
// "Dokumen angkutan apa yang menyertai suatu batch kayu?"
// ==============================================================================
MATCH (b:Individual)-[:INSTANCE_OF]->(kBatch:Class)-[:IS_A*0..]->(:Class {nama: 'ObjekKayu'})
MATCH (b)-[:DISERTAI_DOKUMEN]->(d:Individual)-[:INSTANCE_OF]->(:Class)-[:IS_A*0..]->(:Class {nama: 'DokumenAngkutan'})
RETURN b.nama AS batchKayu,
       kBatch.nama AS jenisKayu,
       d.nama AS idDokumen,
       d.jenisDokumen AS jenisDokumen,
       d.nomorDokumen AS nomorDokumen,
       d.tanggalTerbit AS tanggalTerbit
ORDER BY batchKayu;


// ==============================================================================
// CQ3a (Inferensi - Transitivity & Path Finding: Pengolahan Kayu -> Asal Hutan)
// "Dari asal hutan mana saja kayu pada suatu produk ekspor berasal,
//  baik langsung maupun melalui rantai pengolahan?"
// ==============================================================================
MATCH (p:Individual)-[:INSTANCE_OF]->(:Class)-[:IS_A*0..]->(:Class {nama: 'ProdukJadi'})
OPTIONAL MATCH jalur = (h:Individual)<-[:DIPANEN_DARI]-(kb:Individual)-[:DIOLAH_MENJADI*0..]->(p)
RETURN p.nama AS produkEkspor,
       collect(DISTINCT h.nama) AS daftarAsalHutan,
       collect(DISTINCT CASE WHEN jalur IS NOT NULL THEN [n IN nodes(jalur) | n.nama] END) AS jejakPengolahan
ORDER BY produkEkspor;


// ==============================================================================
// CQ3b (Inferensi - Path Finding Berbasis Batch + Pengelola Tiap Simpul)
// Menghubungkan ProdukJadi -> KayuBulat (:DIOLAH_MENJADI*) -> TitikSimpul (:BERADA_DI)
// lalu mencari rute (:DIANGKUT_KE*) beserta pelaku pengelolanya (:DIKELOLA_OLEH).
// ==============================================================================
MATCH (p:Individual)-[:INSTANCE_OF]->(:Class)-[:IS_A*0..]->(:Class {nama: 'ProdukJadi'})
MATCH (kb:Individual)-[:DIOLAH_MENJADI*1..]->(p)
WHERE EXISTS { MATCH (kb)-[:INSTANCE_OF]->(:Class)-[:IS_A*0..]->(:Class {nama: 'KayuBulat'}) }
MATCH (kb)-[:BERADA_DI]->(asal:Individual),
      (p)-[:BERADA_DI]->(tujuan:Individual)
MATCH jalur = shortestPath((asal)-[:DIANGKUT_KE*1..]->(tujuan))
UNWIND range(0, size(nodes(jalur)) - 1) AS idx
WITH p, kb, jalur, idx, nodes(jalur)[idx] AS simpul
OPTIONAL MATCH (simpul)-[:DIKELOLA_OLEH]->(pengelola:Individual)
WITH p, kb, jalur, idx, simpul.nama + ' (' + coalesce(pengelola.nama, '-') + ')' AS simpulInfo
ORDER BY p.nama, kb.nama, idx ASC
RETURN p.nama AS produkEkspor,
       kb.nama AS kayuBulatHulu,
       size(nodes(jalur)) AS jumlahSimpul,
       length(jalur) AS jumlahPerpindahan,
       collect(simpulInfo) AS ruteDanPengelola
ORDER BY produkEkspor, kayuBulatHulu;

// CQ3b-Visual (untuk tampilan visualisasi Graph 6 simpul di Neo4j Browser):
MATCH (p:Individual {nama: 'produk_panel_meranti_01'})<-[:DIOLAH_MENJADI*1..]-(kb:Individual)
WHERE EXISTS { MATCH (kb)-[:INSTANCE_OF]->(:Class)-[:IS_A*0..]->(:Class {nama: 'KayuBulat'}) }
MATCH (kb)-[:BERADA_DI]->(asal:Individual), (p)-[:BERADA_DI]->(tujuan:Individual)
MATCH jalur = shortestPath((asal)-[:DIANGKUT_KE*1..]->(tujuan))
RETURN p, kb, jalur;


// ==============================================================================
// CQ4 (Inferensi - Validasi Universal Seluruh Rantai Pasok via Variable-Length Path)
// "Produk ekspor mana yang seluruh rantai pasoknya legal?"
// Konsisten penuh dengan CQ5 & Prolog: lookup default kelas terdekat (jarakKelas ASC)
// + pengecualian individu, CITES, dan Hutan Negara + validitas tanggal dokumen.
// ==============================================================================
MATCH (p:Individual)-[:INSTANCE_OF]->(:Class)-[:IS_A*0..]->(:Class {nama: 'ProdukJadi'})
MATCH (b:Individual)-[:DIOLAH_MENJADI*0..]->(p)
WITH DISTINCT p, b
CALL (b) {
  OPTIONAL MATCH (b)-[:DIPASOK_OLEH|DIPRODUKSI_OLEH]->(pel:Individual)
  OPTIONAL MATCH pathDef = (pel)-[:INSTANCE_OF]->(:Class)-[:IS_A*0..]->(cDef:Class)
  WHERE cDef.defaultDeklarasiMandiri IS NOT NULL
  WITH pel, cDef, length(pathDef) AS jarakKelas
  ORDER BY pel.nama, jarakKelas ASC
  WITH pel, coalesce(collect(cDef.defaultDeklarasiMandiri)[0], false) AS defaultKelas
  WITH pel,
       (
         pel IS NOT NULL
         AND defaultKelas = true
         AND coalesce(pel.pengecualianDeklarasi, false) = false
         AND NOT EXISTS {
           MATCH (pel)<-[:DIPASOK_OLEH]-(:Individual)<-[:DIOLAH_MENJADI*0..]-(:Individual)-[:BERJENIS_SPESIES]->(:Individual)-[:INSTANCE_OF]->(:Class)-[:IS_A*0..]->(:Class {nama: 'SpesiesCITES'})
         }
         AND NOT EXISTS {
           MATCH (pel)<-[:DIPASOK_OLEH]-(:Individual)<-[:DIOLAH_MENJADI*0..]-(:Individual)-[:DIPANEN_DARI]->(:Individual)-[:INSTANCE_OF]->(:Class)-[:IS_A*0..]->(:Class {nama: 'HutanNegara'})
         }
       ) AS bolehDKP
  RETURN ANY(x IN collect(bolehDKP) WHERE x = true) AS pelakuBolehDKP
}
WITH p, b, pelakuBolehDKP,
     EXISTS {
       MATCH (b)-[:INSTANCE_OF]->(:Class)-[:IS_A*0..]->(:Class {nama: 'KayuBulat'})
     } AS isKayuBulat,
     EXISTS {
       MATCH (b)-[:DIPANEN_DARI]->(:Individual)
     } AS punyaAsalHutan,
     EXISTS {
       MATCH (b)<-[:DIOLAH_MENJADI]-(:Individual)
     } AS punyaBahanHulu,
     EXISTS {
       MATCH (b)<-[:DIOLAH_MENJADI*0..]-(:Individual)-[:BERJENIS_SPESIES]->(:Individual)-[:INSTANCE_OF]->(:Class)-[:IS_A*0..]->(:Class {nama: 'SpesiesCITES'})
     } AS memuatCITES,
     EXISTS {
       MATCH (b)-[:DISERTAI_DOKUMEN]->(d:Individual)
       WHERE d.masaBerlaku >= d.tanggalTerbit
         AND (
           NOT EXISTS { MATCH (d)-[:INSTANCE_OF]->(:Class)-[:IS_A*0..]->(:Class {nama: 'DokumenEkspor'}) }
           OR d.masaBerlaku >= '2026-12-15'
         )
     } AS punyaDokumenValid,
     EXISTS {
       MATCH (b)-[:DISERTAI_DOKUMEN]->(d:Individual)
       WHERE d.jenisDokumen = 'DKP'
     } AS pakaiDKP,
     EXISTS {
       MATCH (b)-[:DIPASOK_OLEH|DIPRODUKSI_OLEH]->(pel:Individual)-[:MEMILIKI_SERTIFIKAT]->(s:Individual)
       WHERE s.masaBerlaku >= '2026-12-15'
     } AS pelakuBersertifikatAktif
WITH p, b,
     (
       punyaDokumenValid
       AND (NOT pakaiDKP OR (NOT memuatCITES AND pelakuBolehDKP))
       AND (pelakuBersertifikatAktif OR pelakuBolehDKP)
       AND ((isKayuBulat AND punyaAsalHutan) OR (NOT isKayuBulat AND punyaBahanHulu))
     ) AS simpulLegal
WITH p, collect({batch: b.nama, legal: simpulLegal}) AS detailRantai
RETURN p.nama AS produkEkspor,
       ALL(x IN detailRantai WHERE x.legal = true) AS seluruhRantaiLegal,
       [x IN detailRantai WHERE x.legal = false | x.batch] AS simpulBermasalah
ORDER BY seluruhRantaiLegal DESC, produkEkspor;
