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

pengecualian_individu_dkp(kth_sengketa_jatim, 'Status pembekuan izin / sengketa lahan').

subkelas_transitif(Kelas, Kelas).
subkelas_transitif(Sub, Super) :-
    subkelas(Sub, Induk),
    subkelas_transitif(Induk, Super).

adalah_kelas(Individu, Kelas) :-
    instance_of(Individu, KelasLangsung),
    subkelas_transitif(KelasLangsung, Kelas).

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

