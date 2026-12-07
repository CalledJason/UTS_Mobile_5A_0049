# 🎓 Seminar Kampus — Flutter UI Prototype

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-Pure_Procedural_UI-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Material 3](https://img.shields.io/badge/Material_Design-3-6750A4?style=for-the-badge&logo=materialdesign&logoColor=white)
![Exam](https://img.shields.io/badge/UTS_Pemrograman_Mobile-Soal_3-16A34A?style=for-the-badge)

Implementasi antarmuka (*UI Slicing*) dan alur navigasi multi-layar untuk aplikasi pendaftaran acara **Seminar Kampus** menggunakan Flutter. Proyek ini disusun untuk memenuhi **Ujian Tengah Semester (Soal 3)** Departemen Informatika, Universitas Internasional Semen Indonesia (UISI), dengan pendekatan **100% Pure Dart** tanpa aset gambar eksternal maupun *dependency* pihak ketiga.

---

## 🗺️ Arsitektur Alur Layar (*User Flow*)

Navigasi antarlayar dibangun menggunakan *stack-based routing* bawaan Flutter (`Navigator.push`, `Navigator.pop`, dan `Navigator.popUntil`):

```text
┌─────────────────────────┐
│     1. BerandaPage      │  ──► Hero header, floating tab switcher, & katalog acara
└────────────┬────────────┘
             │ Tap Kartu Acara ("Pilih acara >")
             ▼
┌─────────────────────────┐
│    2. PilihTiketPage    │  ──► Langkah 1/2 (Progres 50%): Validasi acara & tiket gratis
└────────────┬────────────┘
             │ Tap Tombol "Lanjut →"
             ▼
┌─────────────────────────┐
│   3. PeriksaDataPage    │  ──► Langkah 2/2 (Progres 100%): Ringkasan & verifikasi akhir
└────────────┬────────────┘
             │ Tap Tombol "Daftar →"
             ▼
┌─────────────────────────┐
│ 4. PendaftaranBerhasil  │  ──► Status konfirmasi sukses & reset stack ke Beranda
└─────────────────────────┘
```

---

## 🧩 Komponen Aset Visual Prosedural (*Pure Dart*)

Untuk menjaga agar proyek tetap ringkas dalam **satu berkas (`lib/main.dart`)** namun tetap mendekati referensi desain visual, seluruh ilustrasi dibangun secara prosedural menggunakan komposisi widget dasar:

| Komponen Widget | Mekanisme Konstruksi | Fungsi Visual |
| :--- | :--- | :--- |
| **`SiluetGedungKampus`** | `Stack` + `Radius.elliptical` + `Row` + `Wrap` | Membentuk latar belakang siluet gedung kampus bertingkat lengkap dengan kisi-kisi jendela pada bagian bawah layar *Pilih Tiket* dan *Pendaftaran Berhasil*. |
| **`ThumbnailAcara`** | `LinearGradient` + `Stack` + `Positioned` | Menyusun *thumbnail* kartu acara berlapis dengan efek cahaya latar (*glow circle*), ikon utama, dan *floating badge* di sudut kanan bawah. |
| **Floating Tab Switcher** | `Stack(clipBehavior: Clip.none)` + `Positioned` | Menempatkan bilah pilihan kategori (`Seminar` & `Workshop`) tepat menumpuk di garis perbatasan bawah *header* gradien. |

---

## 🎨 Sistem Desain (*Design Tokens*)

| Token Warna | Kode Hex | Peran dalam Antarmuka |
| :--- | :--- | :--- |
| **Primary Indigo** | `#5B4BDB` | *AppBar*, tombol aksi utama (`ElevatedButton`), indikator progres, dan garis aksen aktif |
| **Hero Gradient** | `#4F46E5` → `#6D5DF6` | Latar belakang *banner* utama pada `BerandaPage` |
| **Canvas Surface** | `#F6F7FB` | Latar dasar `Scaffold` untuk memberikan kontras elevasi terhadap kartu putih (`#FFFFFF`) |
| **Soft Violet** | `#EDE9FE` | Latar belakang wadah ikon (*icon badge*) dan siluet latar |
| **Success Mint** | `#DCFCE7` / `#10B981` | Indikator status *"Pendaftaran Dibuka"*, label harga *"Gratis"*, dan ikon konfirmasi sukses |
| **Warning Amber** | `#FFFBEB` / `#F59E0B` | Kartu informasi biaya pendaftaran (`Rp0`) dan catatan pengiriman tiket |
| **Slate Dark** | `#1E293B` | Tipografi judul utama dan subjudul |

---

## 📂 Struktur Kode (`lib/main.dart`)

Seluruh kode diorganisasikan secara modular dalam satu file untuk mempermudah proses kompilasi dan pengumpulan:

1. **`SeminarKampusApp`** — Konfigurasi `MaterialApp`, *Material 3* `ColorScheme`, dan *entry point* aplikasi.
2. **`BerandaPage`** — Halaman utama dengan *hero banner*, *floating tabs*, dan daftar acara menggunakan *builder* `_buildAcaraCard()`.
3. **`PilihTiketPage`** — Formulir tahap 1 dengan `LinearProgressIndicator(value: 0.5)`, pemilihan kartu tiket reguler, dan `SiluetGedungKampus`.
4. **`PeriksaDataPage`** — Formulir tahap 2 dengan `LinearProgressIndicator(value: 1.0)`, kartu ringkasan pendaftaran, dan banner status validasi.
5. **`PendaftaranBerhasilPage`** — Layar akhir dengan ikon centang berlapis (`BoxShape.circle`), kartu detail acara terdaftar, dan tombol kembali ke halaman awal (`popUntil`).
6. **`SiluetGedungKampus` & `ThumbnailAcara`** — *Reusable stateless widgets* untuk elemen ilustrasi prosedural.

---

## 🚀 Cara Menjalankan

```bash
# 1. Masuk ke direktori proyek Flutter
cd seminar_kampus

# 2. Pastikan perangkat/emulator aktif
flutter devices

# 3. Jalankan aplikasi
flutter run
```
