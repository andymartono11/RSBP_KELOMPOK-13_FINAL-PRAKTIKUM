:- discontiguous instance_of/2.
:- discontiguous atribut/3.

tanggal_acuan('2026-12-15').

subkelas('PelakuUsaha', 'Entitas').
subkelas('ObjekKayu', 'Entitas').
subkelas('Dokumen', 'Entitas').
subkelas('TitikSimpul', 'Entitas').
subkelas('AsalHutan', 'Entitas').
subkelas('Spesies', 'Entitas').

subkelas('PemegangIzinHutan', 'PelakuUsaha').
subkelas('IndustriPengolahan', 'PelakuUsaha').
subkelas('Pedagang', 'PelakuUsaha').

subkelas('KayuBulat', 'ObjekKayu').
subkelas('KayuOlahan', 'ObjekKayu').
subkelas('ProdukJadi', 'ObjekKayu').

subkelas('DokumenAngkutan', 'Dokumen').
subkelas('Sertifikat', 'Dokumen').
subkelas('DokumenEkspor', 'Dokumen').

subkelas('TempatPengumpulan', 'TitikSimpul').
subkelas('TempatPenampungan', 'TitikSimpul').

subkelas('HutanNegara', 'AsalHutan').
subkelas('HutanHak', 'AsalHutan').

subkelas('SpesiesNonCITES', 'Spesies').
subkelas('SpesiesCITES', 'Spesies').

subkelas('PBPHHutanNegara', 'PemegangIzinHutan').
subkelas('PemasokHutanHak', 'PemegangIzinHutan').
subkelas('IndustriPrimer', 'IndustriPengolahan').
subkelas('EksportirProdukKayu', 'IndustriPengolahan').
subkelas('PedagangKayuHak', 'Pedagang').

default_deklarasi_kelas('PelakuUsaha', false).
default_deklarasi_kelas('PemasokHutanHak', true).
default_deklarasi_kelas('PedagangKayuHak', true).

instance_of(hutan_negara_kaltim_01, 'HutanNegara').
atribut(hutan_negara_kaltim_01, jenisHutan, 'Hutan Negara').
atribut(hutan_negara_kaltim_01, lokasi, 'Kalimantan Timur').

instance_of(hutan_negara_riau_01, 'HutanNegara').
atribut(hutan_negara_riau_01, jenisHutan, 'Hutan Negara').
atribut(hutan_negara_riau_01, lokasi, 'Riau').

instance_of(hutan_hak_jateng_01, 'HutanHak').
atribut(hutan_hak_jateng_01, jenisHutan, 'Hutan Hak').
atribut(hutan_hak_jateng_01, lokasi, 'Jawa Tengah').

instance_of(hutan_hak_kalbar_01, 'HutanHak').
atribut(hutan_hak_kalbar_01, jenisHutan, 'Hutan Hak').
atribut(hutan_hak_kalbar_01, lokasi, 'Kalimantan Barat').

instance_of(spesies_meranti, 'SpesiesNonCITES').
atribut(spesies_meranti, namaIlmiah, 'Shorea spp.').
atribut(spesies_meranti, statusCITES, 'Non-CITES').

instance_of(spesies_jati, 'SpesiesNonCITES').
atribut(spesies_jati, namaIlmiah, 'Tectona grandis').
atribut(spesies_jati, statusCITES, 'Non-CITES').

instance_of(spesies_sengon, 'SpesiesNonCITES').
atribut(spesies_sengon, namaIlmiah, 'Falcataria moluccana').
atribut(spesies_sengon, statusCITES, 'Non-CITES').

instance_of(spesies_ramin, 'SpesiesCITES').
atribut(spesies_ramin, namaIlmiah, 'Gonystylus bancanus').
atribut(spesies_ramin, statusCITES, 'Apendiks II').

instance_of(spesies_gaharu, 'SpesiesCITES').
atribut(spesies_gaharu, namaIlmiah, 'Aquilaria malaccensis').
atribut(spesies_gaharu, statusCITES, 'Apendiks II').

instance_of(pt_rimba_borneo, 'PBPHHutanNegara').
atribut(pt_rimba_borneo, namaLengkap, 'PT Rimba Borneo Lestari').

instance_of(pt_hutan_riau, 'PBPHHutanNegara').
atribut(pt_hutan_riau, namaLengkap, 'PT Hutan Riau Makmur').

instance_of(kth_jati_makmur, 'PemasokHutanHak').
atribut(kth_jati_makmur, namaLengkap, 'KTH Jati Makmur Blora').

instance_of(kth_ramin_barat, 'PemasokHutanHak').
atribut(kth_ramin_barat, namaLengkap, 'KTH Ramin Barat Kapuas').

instance_of(kth_sengketa_jatim, 'PemasokHutanHak').
atribut(kth_sengketa_jatim, namaLengkap, 'KTH Sengketa Lestari Jatim').

pengecualian_individu_dkp(kth_sengketa_jatim, 'Status pembekuan izin / sengketa lahan').

instance_of(ud_kayu_rakyat, 'PedagangKayuHak').
atribut(ud_kayu_rakyat, namaLengkap, 'UD Kayu Rakyat Surakarta').

instance_of(pt_sawmill_samarinda, 'IndustriPrimer').
atribut(pt_sawmill_samarinda, namaLengkap, 'PT Sawmill Samarinda Sejahtera').

instance_of(pt_furniture_jepara, 'EksportirProdukKayu').
atribut(pt_furniture_jepara, namaLengkap, 'PT Furniture Jepara Ekspor').

instance_of(pt_ekspor_nusantara, 'EksportirProdukKayu').
atribut(pt_ekspor_nusantara, namaLengkap, 'PT Ekspor Nusantara Timber').

instance_of(pt_ekspor_baru, 'EksportirProdukKayu').
atribut(pt_ekspor_baru, namaLengkap, 'PT Ekspor Baru Mandiri').

instance_of(pt_ekspor_tunas, 'EksportirProdukKayu').
atribut(pt_ekspor_tunas, namaLengkap, 'PT Ekspor Tunas Karya').

instance_of(tpn_kaltim_01, 'TempatPengumpulan').
instance_of(tpk_hutan_kaltim, 'TempatPengumpulan').
instance_of(tpk_antara_mahakam, 'TempatPenampungan').
instance_of(tpt_samarinda, 'TempatPenampungan').
instance_of(gudang_jepara, 'TempatPenampungan').
instance_of(pelabuhan_tanjung_emas, 'TempatPenampungan').

instance_of(tpn_jateng_01, 'TempatPengumpulan').
instance_of(tpt_pedagang_solo, 'TempatPenampungan').

instance_of(tpn_kalbar_01, 'TempatPengumpulan').
instance_of(tpt_pontianak, 'TempatPenampungan').

instance_of(kb_meranti_01, 'KayuBulat').
atribut(kb_meranti_01, volume, 45.0).
atribut(kb_meranti_01, kodeHS, '4403.49').

instance_of(ko_meranti_01, 'KayuOlahan').
atribut(ko_meranti_01, volume, 28.5).
atribut(ko_meranti_01, kodeHS, '4407.25').

instance_of(produk_panel_meranti_01, 'ProdukJadi').
atribut(produk_panel_meranti_01, volume, 20.0).
atribut(produk_panel_meranti_01, kodeHS, '4412.31').

instance_of(kb_jati_01, 'KayuBulat').
atribut(kb_jati_01, volume, 18.0).
atribut(kb_jati_01, kodeHS, '4403.49').

instance_of(ko_jati_01, 'KayuOlahan').
atribut(ko_jati_01, volume, 12.0).
atribut(ko_jati_01, kodeHS, '4407.29').

instance_of(produk_meja_jati_01, 'ProdukJadi').
atribut(produk_meja_jati_01, volume, 10.5).
atribut(produk_meja_jati_01, kodeHS, '9403.60').

instance_of(kb_ramin_01, 'KayuBulat').
atribut(kb_ramin_01, volume, 12.0).
atribut(kb_ramin_01, kodeHS, '4403.49').

instance_of(ko_ramin_01, 'KayuOlahan').
atribut(ko_ramin_01, volume, 8.0).
atribut(ko_ramin_01, kodeHS, '4407.29').

instance_of(produk_lantai_ramin_01, 'ProdukJadi').
atribut(produk_lantai_ramin_01, volume, 6.5).
atribut(produk_lantai_ramin_01, kodeHS, '4409.29').

instance_of(kb_gaharu_01, 'KayuBulat').
atribut(kb_gaharu_01, volume, 2.5).
atribut(kb_gaharu_01, kodeHS, '1211.90').

instance_of(kb_misteri_01, 'KayuBulat').
atribut(kb_misteri_01, volume, 15.0).
atribut(kb_misteri_01, kodeHS, '4403.99').

instance_of(ko_campuran_01, 'KayuOlahan').
atribut(ko_campuran_01, volume, 10.0).
atribut(ko_campuran_01, kodeHS, '4407.99').

instance_of(produk_kerajinan_01, 'ProdukJadi').
atribut(produk_kerajinan_01, volume, 5.0).
atribut(produk_kerajinan_01, kodeHS, '4420.10').

instance_of(produk_kursi_campuran_01, 'ProdukJadi').
atribut(produk_kursi_campuran_01, volume, 7.5).
atribut(produk_kursi_campuran_01, kodeHS, '9401.69').

instance_of(sert_slk_001, 'Sertifikat').
atribut(sert_slk_001, nomorDokumen, 'SLK-MUTU-001/2024').
atribut(sert_slk_001, tanggalTerbit, '2024-03-01').
atribut(sert_slk_001, masaBerlaku, '2027-03-01').
atribut(sert_slk_001, penerbitLPVI, 'MUTU Certification').

instance_of(sert_slk_002, 'Sertifikat').
atribut(sert_slk_002, nomorDokumen, 'SLK-TUV-002/2022').
atribut(sert_slk_002, tanggalTerbit, '2022-06-15').
atribut(sert_slk_002, masaBerlaku, '2025-06-15').
atribut(sert_slk_002, penerbitLPVI, 'TUV Rheinland').

instance_of(sert_slk_003, 'Sertifikat').
atribut(sert_slk_003, nomorDokumen, 'SLK-MUTU-003/2024').
atribut(sert_slk_003, tanggalTerbit, '2024-08-10').
atribut(sert_slk_003, masaBerlaku, '2027-08-10').
atribut(sert_slk_003, penerbitLPVI, 'MUTU Certification').

instance_of(sert_slk_004, 'Sertifikat').
atribut(sert_slk_004, nomorDokumen, 'SLK-TUV-004/2025').
atribut(sert_slk_004, tanggalTerbit, '2025-01-20').
atribut(sert_slk_004, masaBerlaku, '2028-01-20').
atribut(sert_slk_004, penerbitLPVI, 'TUV Rheinland').

instance_of(sert_slk_005, 'Sertifikat').
atribut(sert_slk_005, nomorDokumen, 'SLK-MUTU-005/2022').
atribut(sert_slk_005, tanggalTerbit, '2022-11-30').
atribut(sert_slk_005, masaBerlaku, '2025-11-30').
atribut(sert_slk_005, penerbitLPVI, 'MUTU Certification').

instance_of(sert_slk_006, 'Sertifikat').
atribut(sert_slk_006, nomorDokumen, 'SLK-TUV-006/2024').
atribut(sert_slk_006, tanggalTerbit, '2024-09-01').
atribut(sert_slk_006, masaBerlaku, '2027-09-01').
atribut(sert_slk_006, penerbitLPVI, 'TUV Rheinland').

instance_of(skshhk_001, 'DokumenAngkutan').
atribut(skshhk_001, jenisDokumen, 'SKSHHK').
atribut(skshhk_001, nomorDokumen, 'SKSHHK-KT-2026-001').
atribut(skshhk_001, tanggalTerbit, '2026-10-01').
atribut(skshhk_001, masaBerlaku, '2026-10-15').

instance_of(skshhko_001, 'DokumenAngkutan').
atribut(skshhko_001, jenisDokumen, 'SKSHHKO').
atribut(skshhko_001, nomorDokumen, 'SKSHHKO-SMD-2026-014').
atribut(skshhko_001, tanggalTerbit, '2026-10-20').
atribut(skshhko_001, masaBerlaku, '2026-11-05').

instance_of(dkp_001, 'DokumenAngkutan').
atribut(dkp_001, jenisDokumen, 'DKP').
atribut(dkp_001, nomorDokumen, 'DKP-JTG-2026-009').
atribut(dkp_001, tanggalTerbit, '2026-10-05').
atribut(dkp_001, masaBerlaku, '2026-11-05').

instance_of(sakr_001, 'DokumenAngkutan').
atribut(sakr_001, jenisDokumen, 'SAKR').
atribut(sakr_001, nomorDokumen, 'SAKR-SLO-2026-021').
atribut(sakr_001, tanggalTerbit, '2026-10-18').
atribut(sakr_001, masaBerlaku, '2026-11-01').

instance_of(dkp_002, 'DokumenAngkutan').
atribut(dkp_002, jenisDokumen, 'DKP').
atribut(dkp_002, nomorDokumen, 'DKP-KLB-2026-004').
atribut(dkp_002, tanggalTerbit, '2026-09-10').
atribut(dkp_002, masaBerlaku, '2026-10-10').

instance_of(skshhko_002, 'DokumenAngkutan').
atribut(skshhko_002, jenisDokumen, 'SKSHHKO').
atribut(skshhko_002, nomorDokumen, 'SKSHHKO-PTK-2026-007').
atribut(skshhko_002, tanggalTerbit, '2026-09-25').
atribut(skshhko_002, masaBerlaku, '2026-10-10').

instance_of(skshhko_003, 'DokumenAngkutan').
atribut(skshhko_003, jenisDokumen, 'SKSHHKO').
atribut(skshhko_003, nomorDokumen, 'SKSHHKO-RIU-2026-011').
atribut(skshhko_003, tanggalTerbit, '2026-10-12').
atribut(skshhko_003, masaBerlaku, '2026-10-27').

instance_of(vlegal_001, 'DokumenEkspor').
atribut(vlegal_001, jenisDokumen, 'Dokumen V-Legal').
atribut(vlegal_001, nomorDokumen, 'VLG-ID-2026-00881').
atribut(vlegal_001, tanggalTerbit, '2026-11-10').
atribut(vlegal_001, masaBerlaku, '2027-03-10').

instance_of(vlegal_002, 'DokumenEkspor').
atribut(vlegal_002, jenisDokumen, 'Dokumen V-Legal').
atribut(vlegal_002, nomorDokumen, 'VLG-ID-2026-00882').
atribut(vlegal_002, tanggalTerbit, '2026-11-15').
atribut(vlegal_002, masaBerlaku, '2027-03-15').

diangkut_ke(tpn_kaltim_01, tpk_hutan_kaltim).
diangkut_ke(tpk_hutan_kaltim, tpk_antara_mahakam).
diangkut_ke(tpk_antara_mahakam, tpt_samarinda).
diangkut_ke(tpt_samarinda, gudang_jepara).
diangkut_ke(gudang_jepara, pelabuhan_tanjung_emas).

diangkut_ke(tpn_jateng_01, tpt_pedagang_solo).
diangkut_ke(tpt_pedagang_solo, gudang_jepara).

diangkut_ke(tpn_kalbar_01, tpt_pontianak).
diangkut_ke(tpt_pontianak, pelabuhan_tanjung_emas).

diolah_menjadi(kb_meranti_01, ko_meranti_01).
diolah_menjadi(ko_meranti_01, produk_panel_meranti_01).

diolah_menjadi(kb_jati_01, ko_jati_01).
diolah_menjadi(ko_jati_01, produk_meja_jati_01).
diolah_menjadi(ko_meranti_01, produk_meja_jati_01).

diolah_menjadi(kb_ramin_01, ko_ramin_01).
diolah_menjadi(ko_ramin_01, produk_lantai_ramin_01).

diolah_menjadi(kb_misteri_01, ko_campuran_01).
diolah_menjadi(ko_campuran_01, produk_kerajinan_01).

diolah_menjadi(ko_jati_01, produk_kursi_campuran_01).
diolah_menjadi(ko_campuran_01, produk_kursi_campuran_01).

dipanen_dari(kb_meranti_01, hutan_negara_kaltim_01).
dipanen_dari(kb_jati_01, hutan_hak_jateng_01).
dipanen_dari(kb_ramin_01, hutan_hak_kalbar_01).
dipanen_dari(kb_gaharu_01, hutan_hak_kalbar_01).

disertai_dokumen(kb_meranti_01, skshhk_001).
disertai_dokumen(ko_meranti_01, skshhko_001).
disertai_dokumen(produk_panel_meranti_01, vlegal_001).

disertai_dokumen(kb_jati_01, dkp_001).
disertai_dokumen(ko_jati_01, sakr_001).
disertai_dokumen(produk_meja_jati_01, vlegal_002).

disertai_dokumen(kb_ramin_01, dkp_002).
disertai_dokumen(ko_ramin_01, skshhko_002).

disertai_dokumen(ko_campuran_01, skshhko_003).

dikelola_oleh(tpn_kaltim_01, pt_rimba_borneo).
dikelola_oleh(tpk_hutan_kaltim, pt_rimba_borneo).
dikelola_oleh(tpk_antara_mahakam, pt_rimba_borneo).
dikelola_oleh(tpt_samarinda, pt_sawmill_samarinda).
dikelola_oleh(gudang_jepara, pt_furniture_jepara).
dikelola_oleh(pelabuhan_tanjung_emas, pt_furniture_jepara).
dikelola_oleh(tpn_jateng_01, kth_jati_makmur).
dikelola_oleh(tpt_pedagang_solo, ud_kayu_rakyat).
dikelola_oleh(tpn_kalbar_01, kth_ramin_barat).
dikelola_oleh(tpt_pontianak, pt_ekspor_nusantara).

memiliki_sertifikat(pt_rimba_borneo, sert_slk_001).
memiliki_sertifikat(pt_hutan_riau, sert_slk_002).
memiliki_sertifikat(pt_sawmill_samarinda, sert_slk_003).
memiliki_sertifikat(pt_furniture_jepara, sert_slk_004).
memiliki_sertifikat(pt_ekspor_nusantara, sert_slk_005).
memiliki_sertifikat(pt_ekspor_tunas, sert_slk_006).

berjenis_spesies(kb_meranti_01, spesies_meranti).
berjenis_spesies(kb_jati_01, spesies_jati).
berjenis_spesies(kb_ramin_01, spesies_ramin).
berjenis_spesies(kb_gaharu_01, spesies_gaharu).
berjenis_spesies(kb_misteri_01, spesies_sengon).

dipasok_oleh(kb_meranti_01, pt_rimba_borneo).
dipasok_oleh(ko_meranti_01, pt_sawmill_samarinda).
dipasok_oleh(kb_jati_01, kth_jati_makmur).
dipasok_oleh(ko_jati_01, ud_kayu_rakyat).
dipasok_oleh(kb_ramin_01, kth_ramin_barat).
dipasok_oleh(kb_gaharu_01, kth_ramin_barat).
dipasok_oleh(ko_ramin_01, pt_ekspor_nusantara).
dipasok_oleh(kb_misteri_01, pt_hutan_riau).
dipasok_oleh(ko_campuran_01, pt_hutan_riau).

diproduksi_oleh(produk_panel_meranti_01, pt_furniture_jepara).
diproduksi_oleh(produk_meja_jati_01, pt_furniture_jepara).
diproduksi_oleh(produk_lantai_ramin_01, pt_ekspor_nusantara).
diproduksi_oleh(produk_kerajinan_01, pt_ekspor_baru).
diproduksi_oleh(produk_kursi_campuran_01, pt_ekspor_tunas).

berada_di(kb_meranti_01, tpn_kaltim_01).
berada_di(ko_meranti_01, tpt_samarinda).
berada_di(produk_panel_meranti_01, pelabuhan_tanjung_emas).
berada_di(kb_jati_01, tpn_jateng_01).
berada_di(ko_jati_01, tpt_pedagang_solo).
berada_di(produk_meja_jati_01, pelabuhan_tanjung_emas).
berada_di(kb_ramin_01, tpn_kalbar_01).
berada_di(ko_ramin_01, tpt_pontianak).
berada_di(produk_lantai_ramin_01, tpt_pontianak).

subkelas_transitif(Kelas, Kelas).
subkelas_transitif(Sub, Super) :-
    subkelas(Sub, Induk),
    subkelas_transitif(Induk, Super).

adalah_kelas(Individu, Kelas) :-
    instance_of(Individu, KelasLangsung),
    subkelas_transitif(KelasLangsung, Kelas).

sertifikat_aktif(Sertifikat) :-
    adalah_kelas(Sertifikat, 'Sertifikat'),
    atribut(Sertifikat, masaBerlaku, Batas),
    tanggal_acuan(HariIni),
    Batas @>= HariIni.

status_sertifikat(Sertifikat, Status) :-
    adalah_kelas(Sertifikat, 'Sertifikat'),
    ( sertifikat_aktif(Sertifikat) -> Status = aktif ; Status = kedaluwarsa ).

memiliki_sertifikat_aktif(Pelaku, Sertifikat) :-
    memiliki_sertifikat(Pelaku, Sertifikat),
    sertifikat_aktif(Sertifikat).

sertifikat_pemegang_izin(Pelaku, Sertifikat, Nomor, MasaBerlaku, Status) :-
    adalah_kelas(Pelaku, 'PemegangIzinHutan'),
    memiliki_sertifikat(Pelaku, Sertifikat),
    atribut(Sertifikat, nomorDokumen, Nomor),
    atribut(Sertifikat, masaBerlaku, MasaBerlaku),
    status_sertifikat(Sertifikat, Status).

sertifikat_pelaku(Pelaku, Sertifikat, Nomor, MasaBerlaku, Status) :-
    memiliki_sertifikat(Pelaku, Sertifikat),
    atribut(Sertifikat, nomorDokumen, Nomor),
    atribut(Sertifikat, masaBerlaku, MasaBerlaku),
    status_sertifikat(Sertifikat, Status).

dokumen_angkutan_batch(Batch, Dokumen, Jenis, Nomor) :-
    adalah_kelas(Batch, 'ObjekKayu'),
    disertai_dokumen(Batch, Dokumen),
    adalah_kelas(Dokumen, 'DokumenAngkutan'),
    atribut(Dokumen, jenisDokumen, Jenis),
    atribut(Dokumen, nomorDokumen, Nomor).

asal_hutan_kayu(Kayu, Hutan) :-
    dipanen_dari(Kayu, Hutan).
asal_hutan_kayu(Kayu, Hutan) :-
    diolah_menjadi(Sumber, Kayu),
    asal_hutan_kayu(Sumber, Hutan).

berasal_dari_kayu(Kayu, Sumber) :-
    diolah_menjadi(Sumber, Kayu).
berasal_dari_kayu(Kayu, Sumber) :-
    diolah_menjadi(Tengah, Kayu),
    berasal_dari_kayu(Tengah, Sumber).

jalur_angkut(Asal, Tujuan, Jalur) :-
    jalur_angkut_dfs(Asal, Tujuan, [Asal], JalurTerbalik),
    reverse(JalurTerbalik, Jalur).

jalur_angkut_dfs(Tujuan, Tujuan, Visited, Visited).
jalur_angkut_dfs(Sekarang, Tujuan, Visited, Hasil) :-
    diangkut_ke(Sekarang, Berikutnya),
    \+ member(Berikutnya, Visited),
    jalur_angkut_dfs(Berikutnya, Tujuan, [Berikutnya | Visited], Hasil).

pasang_pengelola(Simpul, Simpul-Pengelola) :-
    dikelola_oleh(Simpul, Pengelola).

jalur_kustodi_produk(Produk, KayuBulat, JalurSimpul, JalurPengelola) :-
    adalah_kelas(Produk, 'ProdukJadi'),
    berasal_dari_kayu(Produk, KayuBulat),
    adalah_kelas(KayuBulat, 'KayuBulat'),
    berada_di(KayuBulat, SimpulAsal),
    berada_di(Produk, SimpulTujuan),
    jalur_angkut(SimpulAsal, SimpulTujuan, JalurSimpul),
    maplist(pasang_pengelola, JalurSimpul, JalurPengelola).

spesies_batch(Batch, Spesies) :-
    berjenis_spesies(Batch, Spesies).
spesies_batch(Batch, Spesies) :-
    diolah_menjadi(Sumber, Batch),
    spesies_batch(Sumber, Spesies).

memuat_spesies_cites(Batch, Spesies) :-
    spesies_batch(Batch, Spesies),
    adalah_kelas(Spesies, 'SpesiesCITES').

default_deklarasi_pelaku(Pelaku, Nilai) :-
    instance_of(Pelaku, Kelas),
    cari_default_kelas(Kelas, Nilai).

cari_default_kelas(Kelas, Nilai) :-
    default_deklarasi_kelas(Kelas, NilaiAktual), !,
    Nilai = NilaiAktual.
cari_default_kelas(Kelas, Nilai) :-
    subkelas(Kelas, Induk),
    cari_default_kelas(Induk, Nilai).

pengecualian_deklarasi_mandiri(Pelaku, Alasan) :-
    pengecualian_individu_dkp(Pelaku, Alasan).
pengecualian_deklarasi_mandiri(Pelaku, 'Memasok batch yang memuat spesies CITES') :-
    dipasok_oleh(Batch, Pelaku),
    memuat_spesies_cites(Batch, _).
pengecualian_deklarasi_mandiri(Pelaku, 'Memasok kayu dari Hutan Negara') :-
    dipasok_oleh(Batch, Pelaku),
    asal_hutan_kayu(Batch, Hutan),
    adalah_kelas(Hutan, 'HutanNegara').

boleh_deklarasi_mandiri(Pelaku) :-
    adalah_kelas(Pelaku, 'PelakuUsaha'),
    default_deklarasi_pelaku(Pelaku, true),
    \+ pengecualian_deklarasi_mandiri(Pelaku, _).

tidak_boleh_deklarasi_mandiri(Pelaku, Alasan) :-
    adalah_kelas(Pelaku, 'PelakuUsaha'),
    (   default_deklarasi_pelaku(Pelaku, false)
    ->  Alasan = 'Bukan kategori pemasok/pedagang hutan hak (default kelas = false)'
    ;   pengecualian_deklarasi_mandiri(Pelaku, Alasan)
    ).

pelaku_batch(Batch, Pelaku) :- dipasok_oleh(Batch, Pelaku).
pelaku_batch(Batch, Pelaku) :- diproduksi_oleh(Batch, Pelaku).

dokumen_masa_berlaku_valid(Dokumen) :-
    atribut(Dokumen, tanggalTerbit, TglTerbit),
    atribut(Dokumen, masaBerlaku, Batas),
    Batas @>= TglTerbit,
    (   adalah_kelas(Dokumen, 'DokumenEkspor')
    ->  tanggal_acuan(HariIni),
        Batas @>= HariIni
    ;   true
    ).

dokumen_batch_sah(Batch, Dokumen) :-
    disertai_dokumen(Batch, Dokumen),
    dokumen_masa_berlaku_valid(Dokumen),
    (   atribut(Dokumen, jenisDokumen, 'DKP')
    ->
        \+ memuat_spesies_cites(Batch, _),
        pelaku_batch(Batch, Pelaku),
        boleh_deklarasi_mandiri(Pelaku)
    ;   true
    ).

pelaku_batch_berwenang(Batch) :-
    pelaku_batch(Batch, Pelaku),
    (   memiliki_sertifikat_aktif(Pelaku, _)
    ;   boleh_deklarasi_mandiri(Pelaku)
    ), !.

node_batch_legal(Batch) :-
    dokumen_batch_sah(Batch, _),
    pelaku_batch_berwenang(Batch),
    \+ (atribut(Dok, jenisDokumen, 'DKP'), disertai_dokumen(Batch, Dok), memuat_spesies_cites(Batch, _)).

rantai_legal(Batch) :-
    adalah_kelas(Batch, 'KayuBulat'),
    node_batch_legal(Batch),
    dipanen_dari(Batch, _), !.

rantai_legal(Batch) :-
    adalah_kelas(Batch, 'ObjekKayu'),
    \+ adalah_kelas(Batch, 'KayuBulat'),
    node_batch_legal(Batch),
    once(diolah_menjadi(_, Batch)),
    forall(diolah_menjadi(Sumber, Batch), rantai_legal(Sumber)).

produk_ekspor_legal(Produk) :-
    adalah_kelas(Produk, 'ProdukJadi'),
    rantai_legal(Produk).

memiliki_hulu_tanpa_asal(Batch) :-
    adalah_kelas(Batch, 'KayuBulat'),
    \+ dipanen_dari(Batch, _).
memiliki_hulu_tanpa_asal(Batch) :-
    diolah_menjadi(Sumber, Batch),
    memiliki_hulu_tanpa_asal(Sumber).

asal_usul_tidak_pasti(Batch, 'Asal hutan tidak tercatat atau tidak dapat dilacak dari hulu') :-
    adalah_kelas(Batch, 'ObjekKayu'),
    \+ asal_hutan_kayu(Batch, _).
asal_usul_tidak_pasti(Batch, 'Salah satu cabang bahan hulu tidak memiliki asal hutan tercatat') :-
    adalah_kelas(Batch, 'ObjekKayu'),
    asal_hutan_kayu(Batch, _),
    memiliki_hulu_tanpa_asal(Batch).
asal_usul_tidak_pasti(Batch, 'Tidak disertai dokumen angkutan/ekspor') :-
    adalah_kelas(Batch, 'ObjekKayu'),
    \+ disertai_dokumen(Batch, _).

memenuhi_syarat_ekspor(Eksportir) :-
    adalah_kelas(Eksportir, 'EksportirProdukKayu'),
    memiliki_sertifikat_aktif(Eksportir, _),
    diproduksi_oleh(Produk, Eksportir),
    produk_ekspor_legal(Produk), !.

belum_memenuhi_syarat_ekspor(Eksportir, 'Tidak memiliki sertifikat S-Legalitas (informasi tidak tercatat)') :-
    adalah_kelas(Eksportir, 'EksportirProdukKayu'),
    \+ memiliki_sertifikat(Eksportir, _).

belum_memenuhi_syarat_ekspor(Eksportir, 'Sertifikat S-Legalitas sudah kedaluwarsa') :-
    adalah_kelas(Eksportir, 'EksportirProdukKayu'),
    memiliki_sertifikat(Eksportir, _),
    \+ memiliki_sertifikat_aktif(Eksportir, _).

belum_memenuhi_syarat_ekspor(Eksportir, 'Belum memiliki produk ekspor dengan seluruh rantai pasok legal') :-
    adalah_kelas(Eksportir, 'EksportirProdukKayu'),
    \+ (diproduksi_oleh(Produk, Eksportir), produk_ekspor_legal(Produk)).

