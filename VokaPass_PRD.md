# VokaPass — Product Requirements & Backend Specification

> **Jembatan Micro-Tasking Industri dan Sertifikasi Profesional untuk Talenta SMK Siap Kerja**
> Sumber acuan: Esai SCORATES 2026 — Tim VokaPass, SMK Raden Umar Said Kudus

| Atribut | Keterangan |
|---|---|
| Versi dokumen | 1.0 (Draft untuk review) |
| Platform | Mobile App (Android & iOS) + Web Admin/Industri + REST API Backend |
| Status | Perencanaan — fase pilot |
| Tanggal | November 2026 |

---

## Daftar Isi

1. [Ringkasan Produk](#1-ringkasan-produk)
2. [Problem Statement](#2-problem-statement)
3. [Goals](#3-goals)
4. [Target User](#4-target-user)
5. [User Stories](#5-user-stories)
6. [Functional Requirements](#6-functional-requirements)
7. [Non-Functional Requirements](#7-non-functional-requirements)
8. [Scope](#8-scope)
9. [Arsitektur & Desain Backend](#9-arsitektur--desain-backend)
10. [Risiko & Mitigasi](#10-risiko--mitigasi)
11. [Asumsi & Pertanyaan Terbuka](#11-asumsi--pertanyaan-terbuka)

---

## 1. Ringkasan Produk

VokaPass adalah aplikasi mobile yang menghubungkan **industri** dan **sekolah vokasi (SMK)** melalui pekerjaan sederhana (*simple job / micro-task*) yang sesuai jurusan siswa. Siswa yang berhasil menyelesaikan job dengan hasil memuaskan memperoleh:

1. **Poin nilai akademik** yang diteruskan ke guru untuk dimasukkan ke rapor / nilai PKL.
2. **Bayaran / uang saku** (opsional, sesuai kebijakan industri).
3. **Track record otomatis** yang dapat dicetak menjadi **sertifikat bukti pengalaman berkode QR** untuk dilampirkan ke CV.

**Peran utama sistem:** Industri (pemberi job) · Guru/Mentor (verifikator & pembimbing) · Siswa (pelaksana) · Admin (pengelola platform).

---

## 2. Problem Statement

### 2.1 Latar belakang masalah

| # | Masalah | Bukti dari esai |
|---|---|---|
| P1 | Lulusan SMK memiliki TPT tertinggi dibanding jenjang lain | TPT lulusan SMK **9,01%** (BPS, Agustus 2024) |
| P2 | **Krisis kepercayaan industri**: perusahaan ragu memberikan proyek nyata karena takut hasil kurang memuaskan, terlambat, atau menghambat operasional | Prakoso & Djatmiko (2023): kemitraan sekolah–industri sering sebatas formalitas |
| P3 | Siswa PKL sering hanya diberi tugas ringan di luar jurusan; di sekolah hanya berlatih dengan proyek simulasi/dummy | Amri dkk. (2020): proyek dummy gagal menggambarkan tekanan waktu dan standar mutu nyata |
| P4 | Lulusan tidak memiliki **bukti keahlian terverifikasi** di CV (hanya ijazah, rapor, dan surat keterangan magang biasa) | Wiyanti & Indriyani (2024): kesiapan kerja bergantung pada pengalaman praktik nyata |
| P5 | Tidak ada wadah yang memecah proyek industri menjadi tugas kecil, terukur, dan aman | Kittur dkk. (2013): *task decomposition* menjaga kualitas dan menekan risiko kegagalan |

### 2.2 Pernyataan masalah

> Siswa SMK yang sebenarnya kompeten **tidak memiliki jalur aman dan terukur** untuk mengerjakan tugas industri nyata, sementara perusahaan **tidak memiliki mekanisme berisiko rendah** untuk menguji dan mempercayai kemampuan siswa. Akibatnya, lulusan vokasi lulus tanpa rekam jejak yang diakui industri dan terhambat masuk dunia kerja, sehingga bonus demografi menuju Indonesia Emas 2045 tidak termanfaatkan optimal.

### 2.3 Dampak jika tidak diselesaikan

- Pengangguran lulusan SMK tetap tinggi.
- Pembelajaran produktif tetap berbasis simulasi, tidak sesuai standar industri.
- Industri kesulitan menemukan talenta SMK terbaik secara efisien.

---

## 3. Goals

### 3.1 Tujuan produk (Product Goals)

| ID | Goal | Indikator keberhasilan (KPI) | Target pilot* |
|---|---|---|---|
| G1 | Membangun kembali kepercayaan industri terhadap siswa SMK | Persentase job yang di-*approve* industri; jumlah industri aktif berulang (*repeat posting*) | ≥ 70% job approved; ≥ 50% industri posting ulang |
| G2 | Memberi siswa pengalaman kerja nyata sesuai jurusan | Jumlah job selesai per siswa aktif | ≥ 2 job/siswa/semester |
| G3 | Menyediakan nilai akademik yang adil dan terukur dari hasil kerja nyata | Persentase nilai job yang berhasil dikonversi ke rapor | ≥ 90% job approved terkonversi |
| G4 | Memberi bukti pengalaman yang dapat diverifikasi pihak ketiga | Jumlah sertifikat terbit & jumlah verifikasi QR oleh perekrut | Sertifikat terbit untuk 100% job approved |
| G5 | Menjaga mutu pekerjaan dan keamanan transaksi | Rata-rata skor evaluasi; sengketa pembayaran | Skor rata-rata ≥ 75/100; sengketa < 5% |
| G6 | Membuka jalur rekrutmen lulusan SMK | Jumlah kontak/minat rekrut dari industri | Dihitung per semester |

\*Target bersifat usulan awal dan perlu divalidasi bersama sekolah & mitra industri.

### 3.2 Non-goals (di luar tujuan fase ini)

- Menggantikan program PKL formal sekolah.
- Menjadi platform *freelance* terbuka untuk umum.
- Menerbitkan sertifikat kompetensi **terakreditasi resmi** (BNSP/LSP). Sertifikat VokaPass adalah *bukti pengalaman terverifikasi*, bukan sertifikasi akreditasi (selaras dengan keterangan pada layar Bukti Keahlian di prototipe).

---

## 4. Target User

### 4.1 Persona utama

#### 👩‍🎓 Siswa SMK (Primary User)
- **Profil:** Siswa kelas XI–XII (atau lulusan baru) dari berbagai jurusan (contoh dalam esai: PPLG, DKV, Akuntansi, Perkantoran).
- **Kebutuhan:** Pengalaman proyek nyata, nilai rapor, uang saku, portofolio dan sertifikat untuk CV.
- **Pain point:** Hanya mengerjakan proyek simulasi, sulit membuktikan keahlian, keterbatasan gawai/internet.
- **Konteks pakai:** Smartphone Android (dominan), kadang lab komputer sekolah setelah jam pelajaran.

#### 🏢 Industri / Mitra (Primary User)
- **Profil:** Perusahaan, studio kreatif, UMKM, atau mitra industri sekitar sekolah (pilot di wilayah Kudus).
- **Kebutuhan:** Tugas kecil terukur terselesaikan dengan mutu baik, risiko rendah, kandidat talenta potensial.
- **Pain point:** Takut hasil tidak memuaskan/telat, tidak punya waktu membimbing, khawatir kebocoran data.

#### 👨‍🏫 Guru Pembimbing / Mentor (Primary User)
- **Profil:** Guru produktif, pembimbing PKL, atau mentor industri.
- **Kebutuhan:** Memverifikasi kesesuaian job dengan jurusan, memantau progres siswa, mengecek hasil awal, memasukkan nilai ke rapor.
- **Pain point:** Beban administrasi nilai, sulit memantau banyak siswa.

### 4.2 Persona pendukung

| Persona | Peran |
|---|---|
| **Admin Platform VokaPass** | Mengelola akun, kemitraan, moderasi, sengketa, pelaporan |
| **Kepala Sekolah / Waka Kurikulum / Humas** | Melihat laporan agregat, menetapkan aturan konversi nilai, mengelola kemitraan |
| **Perekrut / HR (pihak ketiga)** | Memverifikasi sertifikat via QR/kode referensi (tanpa perlu akun) |

---

## 5. User Stories

> Format: *Sebagai [peran], saya ingin [kebutuhan], agar [manfaat].*
> Prioritas: **P0** = wajib MVP · **P1** = penting, rilis awal setelah MVP · **P2** = pengembangan lanjutan.

### 5.1 Autentikasi & Akun

| ID | User Story | Prioritas |
|---|---|---|
| US-01 | Sebagai pengguna, saya ingin mendaftar dan login dengan email/nama pengguna dan kata sandi, agar dapat mengakses fitur sesuai peran saya. | P0 |
| US-02 | Sebagai pengguna, saya ingin fitur "Ingat saya" dan "Lupa kata sandi", agar akses akun mudah dan aman. | P0 |
| US-03 | Sebagai siswa, saya ingin akun saya dikaitkan dengan sekolah, jurusan, dan kelas, agar hanya job yang relevan muncul di beranda saya. | P0 |
| US-04 | Sebagai industri, saya ingin akun saya diverifikasi admin, agar siswa percaya pada keaslian pemberi job. | P0 |

### 5.2 Siswa

| ID | User Story | Prioritas |
|---|---|---|
| US-10 | Sebagai siswa, saya ingin melihat beranda berisi ringkasan (tugas aktif, menunggu review, proyek selesai, lencana keahlian) dan rekomendasi job, agar langsung tahu posisi progres saya. | P0 |
| US-11 | Sebagai siswa, saya ingin menjelajahi dan memfilter job (kategori, level, tenggat, bayaran), serta mencari dengan kata kunci, agar cepat menemukan job yang cocok. | P0 |
| US-12 | Sebagai siswa, saya ingin melihat detail job (deskripsi, tujuan, keterampilan, *deliverables*, kriteria evaluasi, durasi, info bayaran), agar yakin mampu mengerjakannya. | P0 |
| US-13 | Sebagai siswa, saya ingin mengajukan diri pada job dengan alasan ketertarikan, keterampilan relevan, dan tautan portofolio, agar peluang diterima lebih besar. | P0 |
| US-14 | Sebagai siswa, saya ingin melacak status pengajuan (menunggu, diterima, ditolak beserta alasan), agar tahu langkah berikutnya. | P0 |
| US-15 | Sebagai siswa, saya ingin ruang pengerjaan berisi instruksi, *checklist deliverables*, dan progres tugas, agar pekerjaan saya terarah. | P0 |
| US-16 | Sebagai siswa, saya ingin mengunggah hasil (file PDF/PNG/ZIP hingga 25 MB, tautan repo/demo, deskripsi) dan menyimpan sebagai draf, agar dapat mengirim hasil dengan matang. | P0 |
| US-17 | Sebagai siswa, saya ingin menerima umpan balik revisi dan mengirim ulang, agar kualitas hasil meningkat. | P0 |
| US-18 | Sebagai siswa, saya ingin melihat evaluasi (skor akhir, rubrik per kriteria, feedback mentor), agar tahu kekuatan dan area perbaikan. | P0 |
| US-19 | Sebagai siswa, saya ingin menerima poin nilai dan bayaran (jika ada) setelah job disetujui, agar mendapat manfaat nyata. | P0 |
| US-20 | Sebagai siswa, saya ingin portofolio otomatis berisi proyek terverifikasi, agar profil saya meyakinkan. | P0 |
| US-21 | Sebagai siswa, saya ingin membuka halaman Bukti Keahlian dan mengunduh/mencetak sertifikat berkode QR, agar dapat melampirkannya ke CV. | P0 |
| US-22 | Sebagai siswa, saya ingin notifikasi untuk perubahan status, tenggat, dan feedback, agar tidak terlewat. | P1 |
| US-23 | Sebagai siswa, saya ingin mengerjakan job secara bertahap sesuai level (mudah → menengah), agar kemampuan saya naik bertahap. | P1 |
| US-24 | Sebagai siswa, saya ingin menyimpan job (*bookmark*), agar bisa saya ajukan nanti. | P1 |
| US-25 | Sebagai siswa, saya ingin mengatur data rekening/e-wallet untuk pencairan, agar bayaran bisa diterima. | P0 |

### 5.3 Industri

| ID | User Story | Prioritas |
|---|---|---|
| US-30 | Sebagai industri, saya ingin mengunggah job sederhana lengkap dengan panduan, tenggat, kategori jurusan, level, *deliverables*, kriteria evaluasi, dan info reward, agar tugas jelas dan terukur. | P0 |
| US-31 | Sebagai industri, saya ingin melihat daftar pelamar beserta portofolio dan memilih siswa, agar tugas dikerjakan orang yang tepat. | P0 |
| US-32 | Sebagai industri, saya ingin menerima hasil, memberi skor berdasar rubrik, meminta revisi, atau menyetujui, agar mutu terkontrol. | P0 |
| US-33 | Sebagai industri, saya ingin mendanai bayaran di awal (ditahan sistem) dan dilepas otomatis saat job disetujui, agar transaksi transparan dan aman. | P0 |
| US-34 | Sebagai industri, saya ingin template job dan peringatan "jangan unggah data rahasia", agar data perusahaan aman. | P1 |
| US-35 | Sebagai industri, saya ingin melihat dan menandai talenta terbaik, agar mudah merekrut setelah lulus. | P1 |

### 5.4 Guru / Mentor

| ID | User Story | Prioritas |
|---|---|---|
| US-40 | Sebagai guru, saya ingin memverifikasi job agar sesuai jurusan, level, dan layak untuk siswa, sebelum tampil di beranda. | P0 |
| US-41 | Sebagai guru, saya ingin memantau progres siswa bimbingan saya, agar dapat membimbing tepat waktu. | P0 |
| US-42 | Sebagai guru, saya ingin melakukan **cek awal** hasil siswa sebelum dikirim ke industri, agar kualitas terjaga. | P0 |
| US-43 | Sebagai guru, saya ingin nilai dari industri dikonversi otomatis berdasarkan aturan sekolah dan dapat saya ekspor ke rapor/nilai PKL, agar administrasi ringan. | P0 |
| US-44 | Sebagai guru, saya ingin menandatangani/menyetujui sertifikat siswa sebagai pembimbing, agar sertifikat sah secara institusi. | P1 |

### 5.5 Admin & Sekolah

| ID | User Story | Prioritas |
|---|---|---|
| US-50 | Sebagai admin, saya ingin mengelola akun, sekolah, jurusan, dan kemitraan industri, agar ekosistem terkendali. | P0 |
| US-51 | Sebagai admin, saya ingin moderasi job/hasil dan menangani sengketa, agar platform tetap aman. | P0 |
| US-52 | Sebagai sekolah, saya ingin mengatur aturan konversi skor → nilai rapor, agar penilaian adil dan seragam. | P0 |
| US-53 | Sebagai sekolah, saya ingin dasbor laporan (jumlah job, serapan, nilai rata-rata, mitra aktif), agar program dapat dievaluasi. | P1 |

### 5.6 Pihak Ketiga

| ID | User Story | Prioritas |
|---|---|---|
| US-60 | Sebagai perekrut, saya ingin memindai QR / memasukkan kode referensi (mis. `VP-UIUX-2025-0412`) untuk memverifikasi keaslian sertifikat tanpa harus punya akun. | P0 |

---

## 6. Functional Requirements

> Konvensi: **FR-[modul]-[no]**. Kata "harus" = wajib. Prioritas mengikuti user story (P0/P1/P2).

### 6.1 FR-AUTH — Autentikasi & Manajemen Akun

| ID | Requirement | Prio |
|---|---|---|
| FR-AUTH-01 | Sistem harus menyediakan registrasi dan login dengan email/nama pengguna + kata sandi (sesuai layar Login prototipe). | P0 |
| FR-AUTH-02 | Sistem harus mendukung **RBAC** dengan 5 peran: `siswa`, `guru`, `industri`, `admin`, `admin_sekolah`. | P0 |
| FR-AUTH-03 | Sistem harus menyediakan *Lupa Kata Sandi* via tautan/OTP email dan fitur *Ingat Saya* berbasis refresh token. | P0 |
| FR-AUTH-04 | Registrasi industri harus melalui verifikasi admin (dokumen/identitas usaha) sebelum dapat memposting job. | P0 |
| FR-AUTH-05 | Registrasi siswa/guru harus tervalidasi terhadap sekolah (kode undangan sekolah atau impor data siswa oleh admin sekolah). | P0 |
| FR-AUTH-06 | Sistem harus mengelola profil: foto, bio, sekolah, jurusan, kelas, keahlian, tautan portofolio. | P0 |
| FR-AUTH-07 | Sistem harus mendukung login perangkat ganda dan *logout* dari semua perangkat. | P1 |

### 6.2 FR-JOB — Publikasi & Verifikasi Job (Industri → Sistem/Guru)

| ID | Requirement | Prio |
|---|---|---|
| FR-JOB-01 | Industri harus dapat membuat job dengan field: judul, deskripsi, tujuan, keterampilan, *deliverables*, kriteria/rubrik evaluasi, panduan pengerjaan (teks/lampiran), tenggat, durasi, kategori jurusan, level (Pemula/Menengah), jumlah slot siswa, dan keterangan reward. | P0 |
| FR-JOB-02 | Industri harus dapat menentukan reward: poin nilai (selalu) + bayaran opsional (nominal, mata uang IDR). | P0 |
| FR-JOB-03 | Job baru berstatus `draft` → `menunggu_verifikasi` saat disubmit. | P0 |
| FR-JOB-04 | Sistem harus melakukan **pra-verifikasi otomatis**: kelengkapan field, deteksi kata kunci data rahasia/sensitif, validasi kategori jurusan. | P0 |
| FR-JOB-05 | Guru/admin harus dapat **menyetujui, menolak (dengan alasan), atau meminta perbaikan** job; hanya job `terverifikasi` yang tampil ke siswa. | P0 |
| FR-JOB-06 | Sistem harus menampilkan job hanya kepada siswa dengan jurusan yang sesuai (filter berbasis kategori jurusan) dan level yang diizinkan. | P0 |
| FR-JOB-07 | Industri harus dapat mengedit/menutup/membatalkan job (dengan aturan jika sudah ada siswa diterima). | P0 |
| FR-JOB-08 | Sistem harus menyediakan **template job** per jurusan (mis. PPLG: satu halaman UI, perbaikan bug ringan, uji fitur; DKV: poster media sosial, ilustrasi aset digital; Akuntansi/Perkantoran: entri & perapian data laporan). | P1 |
| FR-JOB-09 | Job otomatis `kedaluwarsa` jika melewati batas pendaftaran tanpa pelamar diterima. | P1 |

### 6.3 FR-DISC — Eksplorasi Job & Beranda (Siswa)

| ID | Requirement | Prio |
|---|---|---|
| FR-DISC-01 | Beranda harus menampilkan sapaan, kolom pencarian, banner informasi/kegiatan, ringkasan (tugas aktif, menunggu review, proyek selesai, lencana keahlian), dan daftar rekomendasi. | P0 |
| FR-DISC-02 | Halaman **Jelajahi Proyek** harus menampilkan jumlah job tersedia, kartu job (judul, industri, deskripsi singkat, tag keterampilan, level, tenggat, durasi), pencarian, dan filter kategori (Semua, Teknologi, Desain, Pemasaran, dst.). | P0 |
| FR-DISC-03 | Sistem harus menyediakan rekomendasi job berdasarkan jurusan, keterampilan profil, dan riwayat (awal: rule-based; lanjutan: skor kecocokan). | P1 |
| FR-DISC-04 | Halaman **Detail Proyek** harus menampilkan: tentang proyek, tujuan, keterampilan, *deliverables*, kriteria evaluasi, info reward, serta tombol "Ajukan Job". | P0 |
| FR-DISC-05 | Siswa dapat menyimpan (*bookmark*) job. | P1 |

### 6.4 FR-APPLY — Pengajuan & Seleksi

| ID | Requirement | Prio |
|---|---|---|
| FR-APPLY-01 | Siswa dapat mengajukan job dengan form: alasan ketertarikan, keterampilan relevan (pilihan dari daftar job), tautan portofolio, dan pernyataan persetujuan memenuhi syarat & tenggat (sesuai layar Pengajuan Proyek). | P0 |
| FR-APPLY-02 | Sistem harus menampilkan ringkasan pengajuan (durasi dll.) sebelum konfirmasi. | P0 |
| FR-APPLY-03 | Satu siswa tidak boleh mengajukan job yang sama dua kali; sistem membatasi **maksimum job aktif bersamaan** per siswa (konfigurable, default 2–3). | P0 |
| FR-APPLY-04 | **Status Pengajuan** harus memiliki tab: Semua · Menunggu · Diterima · Ditolak, dengan alasan penolakan (mis. "portofolio perlu dilengkapi") dan tombol "Buka proyek" untuk yang diterima. | P0 |
| FR-APPLY-05 | Industri (dan/atau guru) dapat menerima/menolak pelamar; pelamar diterima hingga kuota slot terpenuhi. | P0 |
| FR-APPLY-06 | Siswa dapat membatalkan pengajuan selama status `menunggu`. | P1 |
| FR-APPLY-07 | Guru pembimbing ditetapkan/ditugaskan pada setiap pengerjaan (otomatis berdasar sekolah/jurusan siswa, atau dipilih). | P0 |

### 6.5 FR-WORK — Pengerjaan & Pengumpulan

| ID | Requirement | Prio |
|---|---|---|
| FR-WORK-01 | **Tugas Saya** harus menampilkan daftar tugas dengan tab status (Semua · Aktif · Menunggu Review · Revisi · Selesai), pencarian, tenggat, dan bar progres. | P0 |
| FR-WORK-02 | **Ruang Pengerjaan** harus menampilkan status, tenggat, progres tugas (%), instruksi, dan *checklist deliverables* yang dapat dicentang. | P0 |
| FR-WORK-03 | Progres (%) dihitung otomatis dari rasio *deliverables* yang selesai. | P0 |
| FR-WORK-04 | Siswa dapat mengunggah berkas hasil (PDF, PNG, ZIP; **maks. 25 MB**), memasukkan tautan repositori/demo, dan deskripsi pekerjaan. | P0 |
| FR-WORK-05 | Sistem harus mendukung **Simpan sebagai Draf** dan **Kirim untuk Review**. | P0 |
| FR-WORK-06 | Berkas harus dipindai (validasi tipe MIME, ukuran, antivirus) sebelum diterima. | P0 |
| FR-WORK-07 | Tersedia kanal komunikasi per-job (komentar/chat terbatas) antara siswa, guru, dan industri. | P1 |
| FR-WORK-08 | Pengingat otomatis H-3 dan H-1 sebelum tenggat. | P1 |
| FR-WORK-09 | Pengerjaan yang melewati tenggat berstatus `terlambat`; kebijakan (perpanjangan/pembatalan) diatur industri dan dicatat. | P0 |

### 6.6 FR-REVIEW — Cek Awal Guru & Penilaian Industri

| ID | Requirement | Prio |
|---|---|---|
| FR-REVIEW-01 | Setelah siswa mengirim, hasil harus melalui **Cek Awal Guru/Mentor** (setujui diteruskan / kembalikan untuk revisi dengan catatan). | P0 |
| FR-REVIEW-02 | Hasil yang lolos cek awal diteruskan ke industri; industri dapat **meminta revisi** atau **menyetujui**. | P0 |
| FR-REVIEW-03 | Industri menilai berdasar rubrik. **Rubrik default** (sesuai prototipe, total 100): Kualitas hasil (30), Pemecahan masalah (25), Ketepatan waktu (20), Dokumentasi (25). Rubrik dapat disesuaikan per job. | P0 |
| FR-REVIEW-04 | Industri wajib mengisi *feedback* teks; guru dapat menambah *feedback mentor*. | P0 |
| FR-REVIEW-05 | Batas jumlah revisi per job (default 2) dan SLA review industri (default 7 hari) harus dapat dikonfigurasi; bila SLA terlewati, sistem mengirim eskalasi ke admin/guru. | P0 |
| FR-REVIEW-06 | Ambang kelulusan (*passing score*) dikonfigurasi per sekolah/job; job di bawah ambang berstatus `tidak_lulus`. | P1 |
| FR-REVIEW-07 | **Halaman Evaluasi Proyek** menampilkan skor akhir, status "Disetujui", rubrik per kriteria, feedback mentor, dan tombol "Lihat Bukti Pengalaman". | P0 |
| FR-REVIEW-08 | Semua keputusan review dicatat dalam *audit trail* yang tidak dapat diubah. | P0 |

### 6.7 FR-REWARD — Reward Ganda (Nilai & Bayaran)

| ID | Requirement | Prio |
|---|---|---|
| FR-REWARD-01 | Saat job `approved`, sistem harus otomatis menghitung **poin nilai akademik** menggunakan aturan konversi sekolah (mis. skor 0–100 → nilai rapor/ bobot PKL). | P0 |
| FR-REWARD-02 | Poin nilai harus masuk ke antrean guru untuk **dikonfirmasi** dan dapat **diekspor** (CSV/Excel/PDF) ke sistem rapor sekolah. | P0 |
| FR-REWARD-03 | Bila job berbayar, industri harus **mendanai di muka (escrow)** sebelum siswa mulai bekerja; dana ditahan sistem. | P0 |
| FR-REWARD-04 | Dana dilepas ke saldo siswa **hanya** ketika job dinyatakan selesai/memuaskan; bila dibatalkan sebelum pengerjaan dana dikembalikan ke industri. | P0 |
| FR-REWARD-05 | Siswa dapat menarik saldo ke rekening bank/e-wallet; sistem menyimpan riwayat transaksi. | P0 |
| FR-REWARD-06 | Siswa di bawah umur 17 tahun/ tanpa rekening dapat mendaftarkan rekening **wali** (sesuai kebijakan sekolah). | P1 |
| FR-REWARD-07 | Sengketa pembayaran dapat diajukan; dana ditahan selama mediasi admin. | P0 |
| FR-REWARD-08 | Sistem menyediakan bukti transaksi dan rekap pendapatan untuk siswa dan industri. | P1 |

### 6.8 FR-TRACK — Track Record, Portofolio & Sertifikat

| ID | Requirement | Prio |
|---|---|---|
| FR-TRACK-01 | Setiap job `approved` harus otomatis tercatat sebagai **track record**: industri pemberi tugas, jenis pekerjaan, keterampilan, skor, tanggal validasi. | P0 |
| FR-TRACK-02 | **Portofolio Saya**: profil siswa (nama, sekolah/jurusan, bio, keahlian) dan "Proyek Pilihan" (judul, deskripsi, kontribusi siswa, label *Bukti disetujui*, tautan demo). Siswa dapat memilih proyek yang ditampilkan. | P0 |
| FR-TRACK-03 | **Bukti Keahlian**: halaman detail (jenis bukti, proyek terkait, penerbit/verifikator, keterampilan, tanggal terbit, status *Terverifikasi*, ringkasan evaluasi, kode referensi) dengan aksi **Unduh bukti** dan **Cetak**. | P0 |
| FR-TRACK-04 | Sistem harus menerbitkan **sertifikat digital (PDF)** dengan: nama lengkap siswa, nama program/proyek, nomor sertifikat unik (mis. `VP-2026-0001`), tanggal terbit, nama pembimbing & penyelenggara, **QR code**, dan **kode referensi verifikasi** (mis. `VP-UIUX-2025-0412`). | P0 |
| FR-TRACK-05 | Sertifikat harus mencantumkan disclaimer: *bukti pengalaman melalui proyek VokaPass, bukan sertifikat akreditasi resmi*. | P0 |
| FR-TRACK-06 | **Halaman verifikasi publik** (tanpa login) memvalidasi QR/kode: menampilkan nama, proyek, penerbit, tanggal, skor ringkas, dan status (valid / dicabut / tidak ditemukan). | P0 |
| FR-TRACK-07 | Sertifikat harus dapat **dicabut** (revoke) oleh admin bila terbukti kecurangan; status tercermin pada verifikasi publik. | P0 |
| FR-TRACK-08 | Siswa dapat membuat **rekap track record gabungan** (beberapa proyek dalam satu dokumen) dan membagikan tautan portofolio publik (opsional, dengan kontrol privasi). | P1 |
| FR-TRACK-09 | Lencana keahlian (*skill badge*) diberikan berdasar akumulasi job per keterampilan/level. | P2 |

### 6.9 FR-NOTIF — Notifikasi

| ID | Requirement | Prio |
|---|---|---|
| FR-NOTIF-01 | Notifikasi *in-app* dan *push* untuk: job baru sesuai jurusan, status pengajuan, permintaan revisi, hasil evaluasi, reward cair, sertifikat terbit, pengingat tenggat. | P0 |
| FR-NOTIF-02 | Notifikasi email untuk peristiwa penting (verifikasi akun, pembayaran, sertifikat). | P1 |
| FR-NOTIF-03 | Pengguna dapat mengatur preferensi notifikasi. | P1 |

### 6.10 FR-ADMIN — Dasbor Admin, Sekolah & Industri (Web)

| ID | Requirement | Prio |
|---|---|---|
| FR-ADMIN-01 | CRUD sekolah, jurusan, kelas, dan pengguna; impor massal siswa/guru via CSV. | P0 |
| FR-ADMIN-02 | Verifikasi/penangguhan akun industri dan moderasi job & hasil. | P0 |
| FR-ADMIN-03 | Konfigurasi aturan konversi nilai per sekolah, ambang kelulusan, batas job aktif, batas revisi, SLA. | P0 |
| FR-ADMIN-04 | Manajemen sengketa pembayaran, pencabutan sertifikat, dan laporan pelanggaran. | P0 |
| FR-ADMIN-05 | Dasbor analitik: jumlah job, tingkat approval, rata-rata skor, waktu pengerjaan, serapan siswa, mitra aktif, nilai transaksi. | P1 |
| FR-ADMIN-06 | Ekspor laporan (CSV/PDF) untuk sekolah dan Dinas/mitra. | P1 |
| FR-ADMIN-07 | Dasbor industri: kelola job, pelamar, review, pendanaan, riwayat transaksi, dan daftar talenta. | P0 |

---

## 7. Non-Functional Requirements

| ID | Kategori | Requirement |
|---|---|---|
| **NFR-01** | **Performa** | Respons API p95 ≤ 500 ms untuk endpoint baca; ≤ 1.500 ms untuk endpoint tulis (kecuali unggah berkas). Waktu muat layar utama ≤ 2,5 detik pada jaringan 4G. |
| **NFR-02** | **Skalabilitas** | Arsitektur *stateless* yang dapat diskalakan horizontal; mendukung minimal **5.000 pengguna aktif** dan **500 pengguna bersamaan** pada fase pilot, dengan jalur peningkatan ke skala regional. |
| **NFR-03** | **Ketersediaan** | Uptime ≥ 99,5% (di luar jadwal pemeliharaan). RPO ≤ 24 jam, RTO ≤ 4 jam. Backup basis data harian + *point-in-time recovery*. |
| **NFR-04** | **Keamanan — Autentikasi** | JWT akses berumur pendek (≤ 15 menit) + refresh token terotasi; hash kata sandi **Argon2id/bcrypt**; *rate limiting* dan penguncian akun terhadap *brute force*; opsi 2FA untuk admin & industri. |
| **NFR-05** | **Keamanan — Data** | TLS 1.2+ untuk semua lalu lintas; enkripsi *at-rest* (DB & object storage); data sensitif (rekening) dienkripsi tingkat kolom; mengikuti OWASP ASVS/Top 10 (validasi input, proteksi CSRF/XSS/SQLi/IDOR). |
| **NFR-06** | **Keamanan — Otorisasi** | RBAC dan *row-level* otorisasi: siswa hanya mengakses datanya; guru hanya siswa bimbingannya; industri hanya job miliknya. |
| **NFR-07** | **Keamanan — Berkas** | Pemindaian antivirus, validasi MIME, ukuran maks. 25 MB, nama berkas disanitasi, URL unduhan bertanda tangan (*pre-signed*, kedaluwarsa singkat). |
| **NFR-08** | **Privasi & Kepatuhan** | Mematuhi **UU Pelindungan Data Pribadi (UU No. 27/2022)**: persetujuan eksplisit, minimisasi data, hak akses/penghapusan data, kebijakan retensi. Persetujuan orang tua/wali untuk siswa di bawah 18 tahun sesuai kebijakan sekolah. Data siswa tidak dibagikan ke industri di luar yang relevan dengan job/portofolio. |
| **NFR-09** | **Integritas Sertifikat** | Nomor sertifikat unik dan tidak dapat ditebak (kode referensi berisi komponen acak/HMAC); QR mengarah ke URL verifikasi publik; riwayat penerbitan dan pencabutan tidak dapat diubah (*append-only audit log*). |
| **NFR-10** | **Integritas Keuangan** | Pencatatan transaksi berbasis *double-entry ledger*, idempotensi pada pembayaran/pencairan, rekonsiliasi harian dengan penyedia pembayaran. Penyedia pembayaran berlisensi (*payment gateway* / *disbursement*) yang digunakan—tanpa menyimpan data kartu. |
| **NFR-11** | **Usability & Aksesibilitas** | UI Bahasa Indonesia (opsi Inggris pada P2); mengikuti WCAG 2.1 AA untuk kontras dan ukuran sentuh (≥ 44 px); alur utama dapat diselesaikan ≤ 3 ketukan dari beranda. Konsisten dengan desain prototipe (navigasi bawah 5 tab: Beranda, Jelajahi, Tugas, Status, Profil). |
| **NFR-12** | **Kompatibilitas** | Android 8.0+ (API 26) dan iOS 14+; layar 360–430 dp; web admin pada browser modern (Chrome, Edge, Firefox, Safari — 2 versi terakhir). |
| **NFR-13** | **Ketahanan Jaringan (Low-bandwidth)** | Mengantisipasi keterbatasan internet siswa: pemuatan daftar dengan *pagination* & *caching*, kompresi gambar, unggah berkas **dapat dilanjutkan (*resumable upload*)**, mode baca *offline* untuk job yang telah dibuka dan draf lokal. Ukuran unduhan aplikasi ≤ 40 MB. |
| **NFR-14** | **Observabilitas** | Logging terstruktur, *tracing*, metrik, dan *alerting* (error rate, latensi, antrean job). Crash reporting pada aplikasi. |
| **NFR-15** | **Maintainability** | Kode modular, cakupan uji unit ≥ 70% pada layanan inti (reward, review, sertifikat), CI/CD otomatis, dokumentasi API (OpenAPI 3), migrasi basis data terversi. |
| **NFR-16** | **Auditabilitas** | Seluruh aksi kritis (persetujuan job, penilaian, pelepasan dana, penerbitan/pencabutan sertifikat) dicatat dengan *actor*, waktu, dan nilai sebelum/sesudah. |
| **NFR-17** | **Moderasi Konten** | Deteksi awal data rahasia/konten tidak pantas pada job dan hasil; mekanisme pelaporan (*report*) oleh pengguna. |
| **NFR-18** | **Lokalisasi** | Zona waktu WIB/WITA/WIT, format tanggal Indonesia, mata uang IDR. |

---

## 8. Scope

### 8.1 In-Scope — MVP (Fase Pilot)

**Pengguna & Peran:** Siswa, Guru/Mentor, Industri, Admin (4 peran + admin sekolah).

**Fitur inti (P0):**
- Autentikasi, RBAC, profil, verifikasi industri.
- Publikasi job oleh industri → verifikasi sistem & guru → tampil sesuai jurusan.
- Beranda, Jelajahi Proyek (pencarian + filter), Detail Proyek.
- Pengajuan job, status pengajuan, seleksi.
- Ruang pengerjaan (instruksi, *deliverables*, progres), unggah hasil, draf, kirim review.
- Cek awal guru → penilaian industri (rubrik) → revisi/approval.
- Reward ganda: konversi poin nilai (ekspor ke guru) + bayaran berbasis escrow.
- Track record otomatis, Portofolio, Bukti Keahlian, sertifikat PDF berkode QR, **verifikasi publik**.
- Notifikasi push/in-app.
- Web admin & dasbor industri dasar.

**Wilayah & cakupan pilot:** 1 sekolah (SMK Raden Umar Said, Kudus) + beberapa mitra industri sekitar; jurusan awal **PPLG, DKV, Akuntansi/Perkantoran** (sesuai contoh esai).

**Jenis tugas:** Job sederhana, tidak rahasia, level Pemula–Menengah, durasi singkat (hari–beberapa minggu).

### 8.2 Out-of-Scope (fase ini)

| Item | Alasan / Rencana |
|---|---|
| Sertifikasi kompetensi terakreditasi (BNSP/LSP) | Di luar kewenangan; VokaPass menerbitkan *bukti pengalaman* |
| Integrasi langsung ke sistem rapor/Dapodik/e-Rapor | Fase awal memakai ekspor; integrasi API dipertimbangkan setelah pilot |
| Proyek besar/rahasia/berisiko tinggi | Bertentangan dengan prinsip *micro-tasking* |
| Marketplace freelance publik / non-siswa | Bukan tujuan produk |
| Lowongan kerja & proses rekrutmen penuh (ATS) | Hanya menandai talenta; rekrutmen dilakukan di luar platform |
| Video call/mentoring langsung terintegrasi | Cukup komentar/chat terbatas; opsi P2 |
| AI penilai otomatis hasil kerja | Penilaian tetap oleh industri & guru; eksplorasi P2 |
| Multi-bahasa penuh & monetisasi komersial (langganan) | Pasca-pilot |
| Pemanfaatan lab sekolah sebagai fitur sistem | Solusi operasional (non-teknis) untuk keterbatasan gawai |

### 8.3 Roadmap Fase

| Fase | Fokus | Isi utama |
|---|---|---|
| **Fase 0 — Discovery** | Validasi | Wawancara sekolah & industri, penetapan aturan konversi nilai, kebijakan pembayaran |
| **Fase 1 — MVP (Pilot)** | Alur inti end-to-end | Semua fitur P0 pada 1 sekolah & 3 jurusan |
| **Fase 2 — Perluasan** | Skala & kenyamanan | Fitur P1: template job, chat, rekomendasi, analitik sekolah, notifikasi lanjutan, portofolio publik |
| **Fase 3 — Ekosistem** | Integrasi | Integrasi rapor/e-Rapor, banyak sekolah/wilayah, lencana, rekrutmen talenta, P2 |

---

## 9. Arsitektur & Desain Backend

### 9.1 Rekomendasi Tech Stack

| Lapisan | Rekomendasi | Alternatif |
|---|---|---|
| Mobile | **Flutter** (Android & iOS satu basis kode) | React Native |
| Web Admin/Industri | React + Vite / Next.js | Vue |
| Backend API | **Node.js (NestJS)** atau Laravel — *modular monolith* | Go, Django |
| Basis data | **PostgreSQL** | MySQL |
| Cache & antrean | **Redis** + BullMQ | RabbitMQ |
| Object storage | S3-compatible (AWS S3 / Cloudflare R2 / MinIO) | GCS |
| Pembayaran | Midtrans / Xendit (escrow-like + disbursement) | DOKU, Faspay |
| Push | Firebase Cloud Messaging | OneSignal |
| Email | SES / Mailgun / SMTP | — |
| PDF sertifikat | Puppeteer / headless render dari template HTML | PDFKit |
| Pencarian | PostgreSQL FTS (MVP) → Meilisearch/Elasticsearch | — |
| Infrastruktur | Docker + CI/CD (GitHub Actions), cloud lokal/region Asia Tenggara | — |

### 9.2 Arsitektur Tingkat Tinggi

```
┌────────────────┐   ┌────────────────┐   ┌───────────────────┐
│ Mobile App     │   │ Web Admin /    │   │ Halaman Verifikasi │
│ (Siswa, Guru)  │   │ Industri       │   │ Publik (QR)        │
└───────┬────────┘   └───────┬────────┘   └─────────┬─────────┘
        └───────────┬────────┴──────────────────────┘
                    ▼
          ┌───────────────────┐
          │ API Gateway / WAF │  (rate limit, TLS)
          └─────────┬─────────┘
                    ▼
 ┌──────────────────────────────────────────────────┐
 │        Backend (Modular Monolith, REST/JSON)       │
 │ Auth │ Users │ Jobs │ Applications │ Submissions   │
 │ Reviews │ Rewards/Ledger │ Certificates │ Notif    │
 │ Admin │ Reports │ Audit                            │
 └───┬────────────┬─────────────┬──────────────┬─────┘
     ▼            ▼             ▼              ▼
 PostgreSQL     Redis        Object Storage   Worker/Queue
 (data utama)  (cache,       (berkas hasil,   (notif, PDF,
               session)      sertifikat)       antivirus, payout)
                                     │
                    Payment Gateway ─┘   FCM / Email
```

### 9.3 Modul Backend & Tanggung Jawab

| Modul | Tanggung jawab |
|---|---|
| `auth` | Registrasi, login, token, reset sandi, RBAC |
| `users` | Profil siswa, guru, industri; relasi sekolah & jurusan |
| `schools` | Sekolah, jurusan, kelas, aturan konversi nilai |
| `jobs` | CRUD job, verifikasi, template, kategori, level |
| `applications` | Pengajuan, seleksi, kuota slot |
| `assignments` | Pengerjaan, *deliverables*, progres, penugasan guru |
| `submissions` | Unggah berkas, draf, versi pengiriman |
| `reviews` | Cek awal guru, penilaian industri, rubrik, revisi |
| `rewards` | Konversi poin nilai, ekspor nilai |
| `payments` | Escrow, ledger, payout, sengketa |
| `certificates` | Track record, penerbitan sertifikat, QR, verifikasi, revoke |
| `notifications` | Push, in-app, email, preferensi |
| `admin` | Moderasi, konfigurasi, laporan |
| `audit` | Log *append-only* |

### 9.4 State Machine Utama

**Job**
```
draft → menunggu_verifikasi → [ditolak | perlu_perbaikan | terverifikasi]
terverifikasi → dibuka → penuh/ditutup → selesai | dibatalkan | kedaluwarsa
```

**Application (Pengajuan)**
```
menunggu → diterima | ditolak | dibatalkan
```

**Assignment / Submission (Pengerjaan)**
```
aktif → draf → menunggu_cek_guru → [revisi ⇄ aktif]
menunggu_cek_guru → menunggu_review_industri → [revisi | disetujui | tidak_lulus]
disetujui → reward_diproses → selesai
(aktif → terlambat → dibatalkan/diperpanjang)
```

**Payment (Escrow)**
```
belum_didanai → didanai(ditahan) → dilepas → ditarik
                    └→ dikembalikan | disengketakan
```

**Certificate**
```
diterbitkan → [dicabut]
```

### 9.5 Skema Basis Data (Entitas Inti)

| Tabel | Kolom Utama |
|---|---|
| `users` | id, email, username, password_hash, role, status, created_at |
| `schools` | id, nama, npsn, alamat, kota, status |
| `majors` | id, school_id, kode, nama (PPLG, DKV, AKL, dst.) |
| `student_profiles` | user_id, school_id, major_id, kelas, nis, bio, avatar, portfolio_url, wali_kontak |
| `teacher_profiles` | user_id, school_id, major_id, nip, mapel |
| `company_profiles` | user_id, nama_usaha, bidang, deskripsi, alamat, verifikasi_status, dokumen_url |
| `skills` | id, nama, kategori |
| `student_skills` | student_id, skill_id |
| `jobs` | id, company_id, judul, deskripsi, tujuan, panduan_url, level, kategori, tenggat, durasi_hari, slot, reward_poin_max, reward_bayaran, status, verified_by, verified_at |
| `job_majors` | job_id, major_id |
| `job_skills` | job_id, skill_id |
| `job_deliverables` | id, job_id, judul, urutan |
| `job_rubrics` | id, job_id, kriteria, bobot_max |
| `applications` | id, job_id, student_id, alasan, portfolio_url, status, alasan_penolakan, decided_by, created_at |
| `assignments` | id, application_id, job_id, student_id, mentor_id, status, progres, deadline, started_at, completed_at |
| `assignment_deliverables` | assignment_id, deliverable_id, selesai (bool) |
| `submissions` | id, assignment_id, versi, deskripsi, repo_url, status, submitted_at |
| `submission_files` | id, submission_id, storage_key, nama, mime, ukuran, scan_status |
| `reviews` | id, submission_id, reviewer_id, tipe (`guru`/`industri`), keputusan, catatan, created_at |
| `review_scores` | review_id, rubric_id, skor |
| `grade_rules` | id, school_id, major_id, rentang_skor, nilai_rapor, bobot |
| `grade_records` | id, assignment_id, student_id, skor_akhir, nilai_konversi, status_konfirmasi, confirmed_by |
| `wallets` | id, user_id, saldo, mata_uang |
| `ledger_entries` | id, wallet_id, tipe, jumlah, ref_type, ref_id, created_at (append-only) |
| `escrows` | id, job_id/assignment_id, jumlah, status, funded_at, released_at |
| `payout_accounts` | id, user_id, tipe, nomor_terenkripsi, nama_pemilik, verified |
| `payouts` | id, user_id, jumlah, status, provider_ref |
| `disputes` | id, assignment_id, pelapor_id, alasan, status, resolusi |
| `track_records` | id, student_id, assignment_id, company_id, judul, skor, tanggal_validasi |
| `certificates` | id, track_record_id, nomor, kode_referensi, qr_payload, pdf_key, status, issued_at, revoked_at, revoke_reason |
| `notifications` | id, user_id, tipe, judul, isi, data_json, dibaca, created_at |
| `device_tokens` | id, user_id, token, platform |
| `audit_logs` | id, actor_id, aksi, entitas, entitas_id, before, after, ip, created_at |

### 9.6 Rancangan REST API (Ringkas)

Base URL: `/api/v1` · Format: JSON · Autentikasi: `Authorization: Bearer <JWT>` · Paginasi: `?page=&limit=` · Error standar: `{ "error": { "code", "message", "details" } }`

**Autentikasi**
| Method | Endpoint | Deskripsi | Peran |
|---|---|---|---|
| POST | `/auth/register` | Registrasi | publik |
| POST | `/auth/login` | Login | publik |
| POST | `/auth/refresh` | Perbarui token | publik |
| POST | `/auth/logout` | Logout | semua |
| POST | `/auth/forgot-password` | Kirim tautan/OTP | publik |
| POST | `/auth/reset-password` | Atur ulang sandi | publik |
| GET/PATCH | `/me` | Lihat/ubah profil | semua |

**Job & Eksplorasi**
| Method | Endpoint | Deskripsi | Peran |
|---|---|---|---|
| GET | `/jobs` | Daftar job (filter: `q`, `kategori`, `level`, `status`, `sort`) | siswa |
| GET | `/jobs/recommended` | Rekomendasi | siswa |
| GET | `/jobs/:id` | Detail proyek | siswa/guru/industri |
| POST | `/jobs` | Buat job | industri |
| PATCH | `/jobs/:id` | Ubah job | industri |
| POST | `/jobs/:id/submit` | Ajukan verifikasi | industri |
| POST | `/jobs/:id/verify` | Setujui/tolak/perbaiki | guru/admin |
| POST | `/jobs/:id/close` | Tutup/batal | industri |
| POST/DELETE | `/jobs/:id/bookmark` | Simpan job | siswa |
| GET | `/job-templates` | Template per jurusan | industri |

**Pengajuan**
| Method | Endpoint | Deskripsi | Peran |
|---|---|---|---|
| POST | `/jobs/:id/applications` | Ajukan job | siswa |
| GET | `/me/applications?status=` | Status pengajuan | siswa |
| DELETE | `/applications/:id` | Batalkan | siswa |
| GET | `/jobs/:id/applications` | Daftar pelamar | industri/guru |
| PATCH | `/applications/:id/decision` | Terima/tolak | industri/guru |

**Pengerjaan & Pengumpulan**
| Method | Endpoint | Deskripsi | Peran |
|---|---|---|---|
| GET | `/me/assignments?status=` | Tugas Saya | siswa |
| GET | `/assignments/:id` | Ruang pengerjaan | siswa/guru/industri |
| PATCH | `/assignments/:id/deliverables/:did` | Centang deliverable | siswa |
| POST | `/assignments/:id/uploads/presign` | Dapatkan URL unggah | siswa |
| POST | `/assignments/:id/submissions` | Simpan draf/kirim | siswa |
| PATCH | `/submissions/:id` | Edit draf | siswa |
| POST | `/submissions/:id/send` | Kirim untuk review | siswa |
| GET/POST | `/assignments/:id/comments` | Komentar | siswa/guru/industri |

**Review**
| Method | Endpoint | Deskripsi | Peran |
|---|---|---|---|
| GET | `/me/review-queue` | Antrean cek awal / review | guru/industri |
| POST | `/submissions/:id/mentor-check` | Cek awal (lanjut/revisi) | guru |
| POST | `/submissions/:id/industry-review` | Skor rubrik + keputusan | industri |
| GET | `/assignments/:id/evaluation` | Hasil evaluasi | siswa/guru/industri |

**Reward & Pembayaran**
| Method | Endpoint | Deskripsi | Peran |
|---|---|---|---|
| POST | `/jobs/:id/escrow` | Danai bayaran (buat invoice) | industri |
| POST | `/payments/webhook` | Webhook penyedia pembayaran | sistem |
| GET | `/me/wallet` | Saldo & riwayat | siswa |
| POST | `/me/payout-accounts` | Tambah rekening | siswa |
| POST | `/me/payouts` | Tarik saldo | siswa |
| POST | `/assignments/:id/disputes` | Ajukan sengketa | siswa/industri |
| GET | `/grade-records` | Poin nilai siswa bimbingan | guru |
| POST | `/grade-records/:id/confirm` | Konfirmasi nilai | guru |
| GET | `/grade-records/export?format=csv` | Ekspor nilai | guru/admin_sekolah |

**Track Record, Portofolio & Sertifikat**
| Method | Endpoint | Deskripsi | Peran |
|---|---|---|---|
| GET | `/me/portfolio` | Portofolio saya | siswa |
| PATCH | `/me/portfolio/projects/:id` | Pilih proyek tampil | siswa |
| GET | `/me/proofs` | Daftar Bukti Keahlian | siswa |
| GET | `/proofs/:id` | Detail bukti | siswa |
| GET | `/certificates/:id/pdf` | Unduh/Cetak PDF | siswa |
| GET | `/verify/:kodeReferensi` | **Verifikasi publik** (QR) | publik |
| POST | `/certificates/:id/revoke` | Cabut sertifikat | admin |

**Notifikasi**
| Method | Endpoint | Deskripsi |
|---|---|---|
| GET | `/notifications` | Daftar notifikasi |
| PATCH | `/notifications/:id/read` | Tandai dibaca |
| POST | `/devices` | Daftarkan token push |
| PATCH | `/me/notification-settings` | Preferensi |

**Admin & Sekolah**
| Method | Endpoint | Deskripsi |
|---|---|---|
| GET/POST/PATCH | `/admin/schools`, `/admin/majors`, `/admin/users` | Manajemen entitas |
| POST | `/admin/users/import` | Impor CSV siswa/guru |
| PATCH | `/admin/companies/:id/verify` | Verifikasi industri |
| PUT | `/admin/schools/:id/grade-rules` | Aturan konversi nilai |
| GET | `/admin/reports/summary` | Analitik ringkas |
| GET | `/admin/disputes` · PATCH `/admin/disputes/:id` | Sengketa |
| GET | `/admin/audit-logs` | Audit log |

### 9.7 Logika Bisnis Kunci

**a. Konversi Skor → Poin Nilai Rapor**
- Aturan disimpan per sekolah/jurusan di `grade_rules` (mis. rentang skor → nilai, bobot terhadap nilai produktif/PKL).
- Dihitung otomatis saat `disetujui`, status `menunggu_konfirmasi_guru`; guru mengonfirmasi lalu data siap diekspor. *Aturan konversi ditetapkan sekolah (selaras saran esai).*

**b. Escrow & Pelepasan Bayaran**
1. Industri membuat job berbayar → membayar via gateway → dana berstatus `ditahan`.
2. Siswa baru dapat mulai bila dana `didanai`.
3. Saat `disetujui` → ledger mencatat debit escrow, kredit wallet siswa (transaksi atomik & idempoten).
4. Siswa menarik saldo (*disbursement*). Pembatalan/sengketa → dana ditahan hingga keputusan admin.
5. Biaya layanan (jika ada) dicatat sebagai entri ledger terpisah (keputusan bisnis terbuka).

**c. Penerbitan Sertifikat & Verifikasi**
1. Trigger: assignment `disetujui` dan lulus ambang → buat `track_record`.
2. Generate `nomor` (`VP-{tahun}-{urut}`) dan `kode_referensi` (`VP-{KODE-SKILL}-{tahun}-{acak}`) + tanda tangan HMAC.
3. Worker membuat PDF dari template (nama siswa, program/proyek, nomor, tanggal, pembimbing, penyelenggara, QR).
4. QR berisi URL `https://<domain>/verify/{kodeReferensi}`; endpoint publik mengembalikan data minimal (nama, proyek, penerbit, tanggal, status) tanpa data sensitif.
5. Pencabutan mengubah status menjadi `dicabut` dan tampil pada verifikasi.

**d. Pencocokan Job–Jurusan**
- `job_majors` menentukan jurusan yang boleh melihat/mengajukan; pengecekan dilakukan di tingkat query *dan* saat pengajuan.

**e. Pengendalian Mutu**
- Sistem level tugas (Pemula → Menengah): job level Menengah terbuka bila siswa sudah menyelesaikan ≥ N job Pemula (default 2) dengan skor ≥ ambang.
- Cek awal guru wajib sebelum review industri.

**f. Eskalasi & SLA**
- Penjadwal (*cron/queue*) mengirim pengingat tenggat, mengeskalasi review industri yang melewati SLA, menandai pengerjaan terlambat, dan menutup job kedaluwarsa.

### 9.8 Keamanan Implementasi (Checklist)

- [ ] RBAC + pemeriksaan kepemilikan sumber daya pada setiap endpoint (cegah IDOR)
- [ ] Validasi skema input (DTO/schema) & *output encoding*
- [ ] *Rate limiting* per IP/akun, terutama `/auth/*` dan `/verify/*`
- [ ] Pre-signed URL untuk unggah/unduh; antivirus pada worker
- [ ] Webhook pembayaran terverifikasi tanda tangan + idempotency key
- [ ] Rahasia di *secret manager*; rotasi kunci
- [ ] Audit log *append-only*; backup terenkripsi
- [ ] Kebijakan privasi, persetujuan pengguna, dan prosedur hapus data (UU PDP)

---

## 10. Risiko & Mitigasi

| # | Risiko (dari esai & analisis) | Dampak | Mitigasi |
|---|---|---|---|
| R1 | Mutu pekerjaan siswa tidak memuaskan industri | Industri berhenti memposting | Cek awal guru/mentor wajib; sistem level tugas; rubrik jelas; job kecil & terukur |
| R2 | Kebocoran data rahasia perusahaan | Kepercayaan hancur | Panduan "hanya tugas non-rahasia"; pra-verifikasi kata kunci; moderasi; opsi NDA ringan (P2) |
| R3 | Ketidakjelasan sistem bayaran | Sengketa, ketidakpercayaan | Escrow, pelepasan hanya saat disetujui, ledger transparan, mekanisme sengketa |
| R4 | Keterbatasan gawai/internet siswa | Partisipasi rendah | Mode low-bandwidth, resumable upload, draf lokal; pemanfaatan lab komputer sekolah setelah jam pelajaran (operasional) |
| R5 | Aturan konversi nilai tidak seragam | Ketidakadilan nilai | Aturan dikonfigurasi & ditetapkan sekolah; konfirmasi guru; audit |
| R6 | Siswa curang/plagiat atau menggunakan karya orang lain | Sertifikat tidak kredibel | Review guru & industri, pernyataan orisinalitas, mekanisme pencabutan sertifikat |
| R7 | Industri lambat mereview | Siswa menunggu lama | SLA, pengingat, eskalasi, dan auto-follow up |
| R8 | Isu hukum: pekerja di bawah umur, pembayaran, perlindungan data | Risiko kepatuhan | Konsultasi hukum; persetujuan wali; syarat & ketentuan; pembayaran via penyedia berlisensi; kepatuhan UU PDP |
| R9 | Supply job tidak cukup (*cold start*) | Siswa tidak punya pilihan | Pilot dengan mitra industri lokal, template job, onboarding industri oleh sekolah |
| R10 | Sertifikat dianggap setara sertifikasi resmi | Salah persepsi | Disclaimer tegas pada sertifikat & halaman verifikasi |

---

## 11. Asumsi & Pertanyaan Terbuka

### Asumsi
1. Pilot dimulai di SMK Raden Umar Said, Kudus, dengan mitra industri lokal.
2. Poin nilai diteruskan ke guru untuk dimasukkan manual/ekspor ke rapor (bukan integrasi langsung).
3. Job bersifat tidak rahasia dan berskala kecil.
4. Reward bayaran bersifat opsional, ditentukan industri.
5. Penerbit sertifikat adalah VokaPass bersama industri pemberi tugas & guru pembimbing.

### Pertanyaan yang perlu diputuskan tim
| # | Pertanyaan | Dampak pada spesifikasi |
|---|---|---|
| Q1 | Siapa yang memutuskan penerimaan pelamar: industri, guru, atau keduanya? | Alur `applications` & izin |
| Q2 | Bagaimana model bisnis (biaya layanan per transaksi, langganan industri, hibah/CSR)? | Ledger, biaya layanan |
| Q3 | Apakah semua job berbayar wajib escrow, atau ada pembayaran langsung di luar platform? | Modul `payments` |
| Q4 | Bagaimana aturan konversi skor → nilai rapor yang dipilih sekolah? | `grade_rules` |
| Q5 | Apakah siswa di bawah 17 tahun boleh menerima bayaran langsung (perlu rekening wali)? | Kebijakan reward & hukum |
| Q6 | Apakah sertifikat perlu tanda tangan/stempel resmi sekolah? | Template & alur persetujuan |
| Q7 | Apakah diperlukan integrasi dengan e-Rapor/Dapodik di tahap berikutnya? | Roadmap Fase 3 |
| Q8 | Batas maksimum job aktif per siswa dan jumlah revisi? | Konfigurasi default |
| Q9 | Domain verifikasi publik & kebijakan retensi data sertifikat? | Infrastruktur & kepatuhan |

---

*Dokumen ini disusun berdasarkan esai "VokaPass: Inovasi Berbasis Mobile App sebagai Jembatan Micro-Tasking Industri dan Sertifikasi Profesional" dan UI/UX prototipe (Splash, Login, Beranda, Jelajahi Proyek, Detail & Pengajuan Proyek, Status Pengajuan, Tugas Saya, Ruang Pengerjaan, Kumpulkan Hasil, Portofolio, Evaluasi Proyek, Bukti Keahlian & Sertifikat). Bagian yang bersifat rekomendasi teknis (stack, skema DB, API, angka target NFR) adalah usulan awal yang perlu divalidasi tim.*
