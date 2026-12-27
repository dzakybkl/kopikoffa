# PRD — Kopi Koffa (Frontend UI Customer — Interactive Dummy Data)

## 1. Ruang Lingkup & Batasan Proyek
Proyek ini adalah tahap **Frontend / UI Aplikasi Mobile Flutter** untuk **Kopi Koffa: Sistem Manajemen Reservasi Meja & Pre-Order Menu** yang berfokus khusus pada **alur Pelanggan (Customer)** dengan data *dummy* yang interaktif penuh (sesuai cakupan **Modul 7–10 Bahasa Pemrograman II**).

**Aturan Ketat (WAJIB DIPATUHI):**
- **Tanpa Database & Tanpa API:** Jangan membuat folder PHP, SQL, atau memanggil `http` / backend. Seluruh data menggunakan data *dummy* lokal di dalam aplikasi.
- **Khusus Peran Customer & Layar Figma:** Hanya buat layar yang ada pada desain Figma (Splash 1–3, Get Started, Login, Tab Reservasi, Tab Menu, Keranjang/Rincian, Pop Up QRIS, Tab Pesanan / List Nota, dan Detail Pesanan). Jangan membuat halaman Staff, Admin, Register, atau Profile terpisah (tautan seperti *Forgot Password?* dan *Create a new account* cukup memunculkan `SnackBar` notifikasi sementara).
- **Target Folder:** Kerjakan langsung di dalam proyek Flutter yang **SUDAH ADA** yaitu `kopikoffa/` (JANGAN menjalankan `flutter create` lagi).
- **Target Uji:** **Chrome (`flutter run -d chrome`)**.
  - Bungkus seluruh layar dengan *wrapper* mobile-first (`maxWidth: 430` di tengah layar) agar proporsi di browser Chrome tetap rapi seperti layar ponsel pada Figma.
  - Dilarang mengimpor `dart:io` di seluruh file `lib/`.
- **Package yang Digunakan:** `provider` dan `google_fonts` (via `flutter pub add provider google_fonts`) serta widget bawaan Material Flutter. Dilarang memakai GetX, BLoC, Riverpod, atau Firebase.

## 2. Sistem Desain, Palet Warna & Tipografi (Persis Figma)
Definisikan terpusat pada `lib/theme/app_theme.dart`:

### A. Palet Warna
- **Espresso Dark (`#2B1D17`):** Latar Splash Screen 1, chip kategori aktif, floating bar keranjang, kartu header *PESANAN DITERIMA*, dan warna teks utama.
- **Roast Brown (`#6B4A3A`):** Tombol aksi utama (*Lanjut pilih Menu*, *Bayar Sekarang*, *Download QRIS*, *Kembali*), tombol `+` / badge jumlah pada kartu menu, dan aksen utama.
- **Caramel Accent (`#C48A5A`):** Tombol utama *Login* pada halaman Login.
- **Warm Latte (`#E7D6C1`):** Latar utama (`scaffoldBackgroundColor`), AppBar, Bottom Navigation Bar, dan latar Pop Up QRIS.
- **Cream Surface (`#FAF6F0`):** Kartu meja, kartu menu, kartu item keranjang, input field, kartu nota pesanan, dan tombol putih.
- **Warna Teks & Pendukung Sesuai Figma:**
  - Heading gelap: `#301C16` | Cokelat tua: `#48230D` | Teks sekunder/deskripsi: `#72564A` | Harga/nominal & eyebrow: `#873D28` | Teks terang hangat (di atas latar gelap): `#E8C3A4`
  - Kotak indikator Minimum Order (Tab Menu): latar `#F8E9B0`, border `#C48A5A`, progress bar gradasi `#6B4A3A` ke `#D97706`, status terpenuhi `#2DB600`, status belum terpenuhi `#C62828`.
  - Badge `Sisa Waktu` (Pop Up QRIS): latar `#FAD2D2`, teks `#FF0000`.
  - Status Meja: `• Tersedia` `#2E7D32`, `• Sedang terisi` `#9E9E9E`.

### B. Tipografi (4 Font Resmi Figma via `google_fonts`)
1. **Playfair Display:**
   - Judul halaman besar (`Teman ngopimu`, `Keranjang`): SemiBold `38px`, line-height `1.08`, warna `#301C16`.
   - Kode nota (`#SL-024`, `#SL-015`): SemiBold `30px`, line-height `1.08`, warna `#301C16`.
   - Brand `Kopi Koffa` (Splash/Login): Bold `24px`, letter-spacing `-0.24`, warna `#6B4A3A`.
   - Brand `Kopi Koffa` (AppBar): SemiBold `16px`, line-height `1.08`, warna `#301C16`.
2. **Inria Serif:**
   - Nomor meja (`01`–`06`): Bold `32px`, warna `#2B1D17`.
   - Judul banner (`Jeda Kecil, Cerita Besar.`) & seksi (`Mau duduk di mana?`): Bold `24px`, warna `#FFFFFF` / `#2B1D17`.
   - Subjudul reservasi (`Tempat duduk nyaman, menantimu`): Bold `13px`, warna `#2B1D17`.
   - Subteks banner (`Kopi Koffa Buka 24Jam`): Bold `12px`, warna `#FFFFFF`.
   - Meta kartu meja (`2 Kursi`, `Tersedia`, `Indoor`): Bold `10px`, warna `#2B1D17` / status.
3. **Poppins (khusus Onboarding & Login):**
   - Tombol `Get Started` & `Login`: SemiBold `20px`, warna `#48230D` / `#6B4A3A` / `#FFFFFF`.
   - Tombol `Login With Google`: SemiBold `15px`, warna `#6B4A3A`.
   - Input `Masukkan Username` & `Masukkan Password`: Regular `14px`, warna `#000000` / `#6B4A3A`.
   - `Forgot Password?`: Regular `12px`, warna `#6B4A3A`.
   - `Create a new account`: Regular `11px`, warna `#6B4A3A`.
4. **Inter (seluruh UI, menu, label, harga, QRIS & nota):**
   - `PT Kopi Koffa` (QRIS): Light `20px`, line-height `1.3`, warna `#000000`.
   - `Nominal : Rp58.300` (QRIS): Bold `20px`, line-height `1.3`, warna `#000000`.
   - Nominal total (`Rp58.300` di Keranjang & Nota): SemiBold `17px`, line-height `1.3`, warna `#873D28`.
   - Heading kecil (`Pilih Mejamu`): Bold `16px`, warna `#2B1D17`.
   - Tombol QRIS (`Download QRIS`, `Cek Status Pembayaran`): Bold `15px`, warna `#FFFFFF` / `#000000`.
   - Label `Bayar Qris` / `Total`: SemiBold `15px`, line-height `1.3`, warna `#301C16`.
   - Nama menu di katalog (`Kopi Koffa Aren`, `Karamel Latte`): SemiBold `14px`, line-height `1.3`, warna `#301C16`.
   - Badge `3 Tersedia`: Regular `14px`, warna `#2B1D17`.
   - Tombol CTA (`Lanjut pilih Menu →`, `Bayar Sekarang →`, `Kembali →`): Bold `13px`, warna `#FFFFFF`.
   - Nama item di keranjang/nota (`Butter Croissant`): SemiBold `13px`, line-height `1.3`, warna `#301C16`.
   - Subjudul & deskripsi menu: Regular `13px`, line-height `1.3`, warna `#72564A`.
   - Label input (`Nama Pemesan`, `Min. Order Meja : Rp50.000`): Bold `12px`, warna `#2B1D17`.
   - Status `Minimum Order Terpenuhi`: Medium `12px`, warna `#2DB600`.
   - Harga menu (`Rp28.000`): SemiBold `12px`, line-height `1.3`, warna `#873D28`.
   - Chip kategori (`Semua`, `Kopi`, `Nonkopi`, `Camilan`): SemiBold `11px`, line-height `1.3`.
   - Subteks floating bar (`2 item · Rp53.000`) & info QRIS: Regular `11px`, warna `#E8C3A4` / `#72564A`.
   - Eyebrow (`DAFTAR MENU`, `PESAN & AMBIL`, `NOMOR PESANAN`): SemiBold `10px`, letter-spacing `1.6`, warna `#873D28` / `#E8C3A4`.
   - `Sisa Waktu : 19:59` (QRIS): Medium `10px`, warna `#FF0000`.
   - Label `Tanggal`, `Jam Datang`, `Bebas biaya reservasi`: Regular/Bold `10px`.
   - `Min. Order : Rp30.000` di kartu meja: SemiBold `11px`, warna `#6B4A3A`.

## 3. Panduan Aset Gambar & Placeholder Wajib
Siapkan dukungan aset gambar yang aman di Chrome:
1. Buat folder `kopikoffa/assets/images/` (sertakan file `.gitkeep` kosong agar folder terdeteksi).
2. Daftarkan folder aset pada `kopikoffa/pubspec.yaml` di bawah blok `flutter:` dengan indentasi YAML yang tepat:
   - `uses-material-design: true`
   - `assets:`
     - `- assets/images/`
3. **Komentar Penanda Aset Wajib:** Di setiap lokasi gambar (`lib/utils/app_assets.dart` dan tiap widget terkait), wajib tambahkan komentar Bahasa Indonesia yang jelas:
   `// TODO ASSET: Masukkan file gambar [nama_file] ke folder kopikoffa/assets/images/`
4. **Fallback Placeholder Anti-Error:** Setiap pemanggilan `Image.asset(...)` wajib dibungkus `errorBuilder` yang menampilkan *placeholder* visual elegan bertema kopi (bukan tanda silang merah/error), sehingga aplikasi langsung tampil rapi di Chrome meskipun file fotonya belum dimasukkan:
   - Logo: `assets/images/logo_kopikoffa.png` (fallback: ikon cangkir kopi dalam lingkaran warna `#6B4A3A`).
   - Banner kafe: `assets/images/hero_cafe.jpg` (fallback: kotak gradient hangat `#2B1D17` -> `#6B4A3A`).
   - Foto 4 menu utama:
     - `assets/images/menu_kopi_koffa_aren.jpg`
     - `assets/images/menu_karamel_latte.jpg`
     - `assets/images/menu_matcha_latte.jpg`
     - `assets/images/menu_butter_croissant.jpg`

## 4. Spesifikasi Layar & Interaktivitas (Persis Figma)

### A. Alur Pembuka & Login
1. **Splash Screen 1 -> 2 -> 3 -> Get Started (`splash_screen.dart`):**
   - Dibuat dalam satu layar beranimasi transisi mulus:
     - Tahap 1 (~0.9 detik): Latar gelap `#2B1D17`, logo Kopi Koffa ukuran ~110–120px di tengah.
     - Tahap 2 (~0.7 detik): Latar berubah ke `#E7D6C1`, logo membesar ke ~220–240px di tengah.
     - Tahap 3 (~0.7 detik): Teks Playfair Display Bold 24px `Kopi Koffa` muncul di bawah logo.
     - Tahap 4 (Menetap): Tombol putih membulat **"Get Started"** (Poppins SemiBold 20px) muncul di bagian bawah layar; diklik berpindah ke `LoginScreen`.
2. **Halaman Login (`login_screen.dart`):**
   - Latar `#E7D6C1`, logo (~180–200px) + teks `Kopi Koffa` di bagian atas.
   - `Form` dengan `GlobalKey<FormState>`:
     - Input `Masukkan Username` (latar `#FAF6F0`, Poppins Regular 14px, wajib diisi).
     - Input `Masukkan Password` (dengan tombol ikon mata *show/hide password*, Poppins Regular 14px, wajib diisi).
     - Tautan kecil rata kanan `Forgot Password?` (Poppins Regular 12px, klik -> SnackBar info).
   - Tombol utama `#C48A5A`: **"Login"** (Poppins SemiBold 20px; jika validasi form lolos, langsung masuk ke `MainNavigationScreen` dan username mengisi *Nama Pemesan*).
   - Pemisah garis tipis dengan teks `or`.
   - Tombol putih berborder: ikon G + **"Login With Google"** (Poppins SemiBold 15px; langsung masuk ke `MainNavigationScreen` sebagai `Yoga Kurniawan`).
   - Teks bawah: `Don't have account? Create a new account` (Poppins Regular 11px, klik -> SnackBar info).

### B. Kerangka Utama (`main_navigation_screen.dart`)
- **AppBar Konsisten (di Tab Reservasi, Menu, Keranjang, Pesanan, Detail Pesanan):**
  - Latar `#E7D6C1`, garis pembatas tipis di bawah.
  - Kiri: Logo kecil Kopi Koffa + teks Playfair Display SemiBold 16px `Kopi Koffa`.
- **Bottom Navigation Bar (3 Tab Persis Figma):**
  - Latar `#E7D6C1` dengan garis atas tipis:
    1. `Reservasi` (ikon sofa/kursi)
    2. `Menu` (ikon cangkir kopi)
    3. `Pesanan` (ikon clipboard/checklist)

### C. Tab 1 — Reservasi (`reservation_screen.dart`)
1. **Hero Banner:** Kartu sudut membulat (`assets/images/hero_cafe.jpg` + fallback) dengan overlay gelap halus, teks Inria Serif Bold 24px putih: **"Jeda Kecil,\nCerita Besar."** dan subteks Inria Serif Bold 12px *"Kopi Koffa Buka 24Jam"*.
2. **Judul Seksi:** **"Mau duduk di mana?"** (Inria Serif Bold 24px) dan subjudul *"Tempat duduk nyaman, menantimu"* (Inria Serif Bold 13px).
3. **Input Tanggal & Jam Datang (2 Kolom Sejajar):**
   - Kotak `Tanggal` (ikon kalender, default `07/12/2026`, interaktif dengan `showDatePicker`).
   - Kotak `Jam Datang` (ikon jam, default `13.00`, interaktif dengan `showTimePicker`).
4. **Header Grid Meja:** Kiri **"Pilih Mejamu"** (Inter Bold 16px), kanan status dinamis **`• 3 Tersedia`** (Inter Regular 14px).
5. **Grid 2 Kolom Kartu Meja (`01` s/d `06`):**
   - Data *dummy* default (6 meja persis Figma):
     - `01`: 2 Kursi, Indoor, `Tersedia`, `Min. Order : Rp30.000`
     - `02`: 2 Kursi, Outdoor, `Sedang terisi`, `Min. Order : Rp30.000`
     - `03`: 4 Kursi, Indoor, `Tersedia`, `Min. Order : Rp50.000` (terpilih default)
     - `04`: 4 Kursi, Outdoor, `Tersedia`, `Min. Order : Rp50.000`
     - `05`: 6 Kursi, Indoor, `Sedang terisi`, `Min. Order : Rp80.000`
     - `06`: 6 Kursi, Outdoor, `Sedang terisi`, `Min. Order : Rp80.000`
   - Tampilan kartu: Nomor meja Inria Serif Bold 32px (`01`), ikon kursi kanan atas, kapasitas & zona (Inria Serif Bold 10px), status `• Tersedia` / `• Sedang terisi`, dan footer Inter SemiBold 11px `Min. Order : Rp...`.
   - Meja `Sedang terisi` berwarna pudar dan tidak bisa diklik. Meja terpilih mendapat border tegas `#6B4A3A`.
6. **Input Data Pemesan (2 Kolom Sejajar):**
   - `Nama Pemesan` (default `Yoga Kurniawan`)
   - `No WhatsApp` (default `085912524632`, hanya angka 10–15 digit)
7. **Kartu Ringkasan Bawah:**
   - Baris atas: ikon centang + kode meja terpilih (`Meja 03`), kapasitas (`4 Kursi`), teks `Syarat Min.Order : Rp50.000`, serta label kanan `Bebas biaya reservasi`.
   - Tombol penuh `#6B4A3A`: **"Lanjut pilih Menu →"** (Inter Bold 13px; memvalidasi nama & WA lalu pindah ke Tab 2: **Menu**).

### D. Tab 2 — Menu (`menu_screen.dart`)
1. **Header Seksi:** Eyebrow `DAFTAR MENU` (Inter SemiBold 10px, letter-spacing 1.6), judul **"Teman ngopimu"** (Playfair Display SemiBold 38px), subjudul *"Dari seduhan klasik hingga racikan khas Koffa."* (Inter Regular 13px).
2. **Filter Kategori (4 Pill Horizontal):** `Semua`, `Kopi`, `Nonkopi`, `Camilan` (Inter SemiBold 11px). Klik filter menyaring daftar menu secara *real-time* menggunakan `where()`.
3. **Kartu Progres Minimum Order (Persis Figma):**
   - Kotak `#F8E9B0` berborder `#C48A5A`.
   - Baris atas: **`Min. Order Meja : Rp50.000`** (Inter Bold 12px, mengikuti meja terpilih).
   - Progress bar linear dinamis sesuai `totalAmount / minOrder` (maksimal 100%).
   - Teks kanan bawah progress bar: **`Rp[total]/Rp[minOrder]`**.
   - Status bawah:
     - Jika terpenuhi (`totalAmount >= minOrder`): ikon centang hijau + **`Minimum Order Terpenuhi`** (Inter Medium 12px `#2DB600`).
     - Jika belum terpenuhi: ikon info/peringatan + **`Kurang Rp[selisih] lagi untuk memenuhi Minimum Order`**.
4. **Grid 2 Kolom Kartu Menu (Data Dummy Persis Figma):**
   - `Kopi Koffa Aren` — Kategori `Kopi` — *"Espreso, susu & gula aren"* — `Rp28.000`
   - `Karamel Latte` — Kategori `Kopi` — *"Espreso & karamel"* — `Rp34.000`
   - `Matcha Latte` — Kategori `Nonkopi` — *"Matcha & susu segar"* — `Rp32.000`
   - `Butter Croissant` — Kategori `Camilan` — *"Renyah, harum mentega"* — `Rp25.000`
   - Setiap kartu menampilkan foto (dengan `errorBuilder` placeholder rapi), nama (Inter SemiBold 14px), deskripsi (Inter Regular 13px), harga (Inter SemiBold 12px `#873D28`), dan tombol kotak `#6B4A3A` kanan bawah: menampilkan **`+`** jika jumlah di keranjang 0, atau angka jumlah (`1`, `2`, dst.) jika sudah ada di keranjang.
5. **Floating Bar Bawah (`#2B1D17`):**
   - Kiri: ikon cangkir kopi + **`Lihat keranjang`** dan subteks **`[X] item · Rp[subtotal]`** (Inter Regular 11px `#E8C3A4`).
   - Kanan: ikon panah `→`. Diklik membuka halaman **Keranjang (`CartScreen`)**.

### E. Halaman Keranjang / Rincian (`cart_screen.dart`)
1. **Header Seksi:** Eyebrow `PESAN & AMBIL`, judul **"Keranjang"** (Playfair Display SemiBold 38px), subjudul *"Cek kembali pesanan sebelum melanjutkan."*.
2. **Daftar Item Pesanan (Persis Figma):**
   - Header kecil `X ITEM PESANAN`.
   - Setiap item dalam kartu `#FAF6F0` berisi:
     - Thumbnail foto menu, nama menu (Inter SemiBold 13px), harga satuan, dan kontrol stepper `- [qty] +` di sisi kanan. Jika tombol `-` ditekan saat qty = 1, muncul `AlertDialog` konfirmasi hapus item.
     - Garis pemisah tipis.
     - Label **`Catatan :`** diikuti kotak input `TextField` membulat langsung di bawah item tersebut (mengubah `notes` item di `Provider`).
3. **Kartu `RINCIAN PEMBAYARAN` (`#FAF6F0`):**
   - `Subtotal` : `Rp...`
   - `Pajak (10%)` : `Rp...` (`(subtotal * 0.10).round()`)
   - Divider
   - **`Total`** (Inter SemiBold 15px) : **`Rp...`** (Inter SemiBold 17px `#873D28`)
4. **Validasi Minimum Order & Tombol Bayar:**
   - Jika belum memenuhi syarat `minOrder` meja terpilih, tampilkan pesan peringatan singkat dan nonaktifkan tombol bayar.
   - Tombol penuh `#6B4A3A`: **"Bayar Sekarang →"** -> Membuka **Pop Up QRIS (`QrisDialog`)**.

### F. Pop Up QRIS (`qris_dialog.dart`)
- Dialog membulat berlatar `#E7D6C1` (persis Figma):
  - Badge kapsul merah muda `#FAD2D2` di atas: **`Sisa Waktu : 19:59`** (Inter Medium 10px `#FF0000`, `Timer.periodic` menghitung mundur tiap detik).
  - Teks **`PT Kopi Koffa`** (Inter Light 20px) dan **`Nominal : Rp[total]`** (Inter Bold 20px).
  - Kotak **QR Code** tajam yang digambar memakai `CustomPaint` (pola QR realistis tanpa gambar eksternal).
  - Keterangan: *"Unduh QRIS, lalu unggah di aplikasi m-banking atau e-wallet pilihanmu."* (Inter Regular 11px).
  - Tombol 1 (`#6B4A3A`, Inter Bold 15px putih): **"Download QRIS"** (menampilkan `SnackBar`: *"QRIS berhasil diunduh"*).
  - Tombol 2 (putih berborder gelap, Inter Bold 15px hitam): **"Cek Status Pembayaran"** -> Menyelesaikan simulasi pembayaran:
    1. Membuat data pesanan baru (`#SL-024`, `#SL-025`, dst.) dan menaruhnya di urutan paling atas daftar pesanan.
    2. Mengubah status meja yang dipilih menjadi `Sedang terisi`.
    3. Mengosongkan keranjang.
    4. Menutup dialog & `CartScreen`, lalu mengarahkan ke Tab 3 (`Pesanan` / `List Nota`) atau langsung membuka `OrderDetailScreen`.

### G. Tab 3 — Pesanan (`orders_screen.dart` — List Nota & `order_detail_screen.dart` — Detail Pesanan)
1. **Halaman `List Nota` (`orders_screen.dart`):**
   - Sediakan 1 data dummy riwayat awal (`#SL-015`, tanggal `Minggu, 06 Des 2026`, 3x Kopi Koffa Aren + 1x Butter Croissant, total `Rp119.900`) agar daftar nota langsung terisi saat pertama dibuka; transaksi baru dari checkout QRIS (`#SL-024`, dst.) masuk paling atas.
   - Setiap kartu (`#FAF6F0`, membulat) menampilkan:
     - Label `NOMOR PESANAN` (Inter SemiBold 10px)
     - Kode besar `#SL-024` (Playfair Display SemiBold 30px `#301C16`)
     - Baris bawah: tanggal di kiri (`Senin, 07 Des 2026`) dan tautan **`Lihat Rincian →`** di kanan.
   - Klik kartu atau `Lihat Rincian →` membuka `OrderDetailScreen(order: order)`.
2. **Halaman Detail Pesanan (`order_detail_screen.dart`):**
   - Dibungkus `MobileFrame` + `KoffaHeader` + Bottom Navigation Bar dengan tab `Pesanan` aktif.
   - **Kartu Atas (`#2B1D17`):** Lingkaran ikon centang, label `PESANAN DITERIMA`, teks *"Tunjukkan nomor pesanan ini saat mengambil pesanan di kasir."*
   - **Kartu Nota (`#FAF6F0`):**
     - Label `NOMOR PESANAN` & kode besar `#SL-024` (Playfair Display SemiBold 30px).
     - Divider, baris `Tanggal` (ikon kalender) | `Senin, 07 Des 2026`.
     - Divider, rincian tiap item: nama menu (Inter SemiBold 13px), baris `1x  @28.000` dengan subtotal kanan `28.000`, serta catatan item di bawahnya dalam tanda kurung (contoh: `(Tanpa ES)`) jika ada.
     - Divider, `Jumlah item` (`2 item`), `Perkiraan siap` (`10–15 menit`), dan **`Bayar Qris`** (Inter SemiBold 15px) | **`Rp58.300`** (Inter SemiBold 17px `#873D28`).
   - Tombol penuh `#6B4A3A`: **`Kembali →`** (`Navigator.pop(context)` kembali ke `List Nota`).

## 5. Struktur Folder `kopikoffa/`
- `kopikoffa/assets/images/.gitkeep` — Tempat `logo_kopikoffa.png`, `hero_cafe.jpg`, dan foto menu
- `kopikoffa/lib/main.dart` — `ChangeNotifierProvider` + `MaterialApp`
- `kopikoffa/lib/theme/app_theme.dart` — Palet warna & 4 font Figma (`google_fonts`)
- `kopikoffa/lib/utils/app_assets.dart` — Konstanta path asset + komentar `TODO ASSET`
- `kopikoffa/lib/utils/currency_formatter.dart` — Helper `formatRupiah()` & format tanggal Indonesia
- `kopikoffa/lib/models/cafe_table.dart`
- `kopikoffa/lib/models/menu_item.dart`
- `kopikoffa/lib/models/cart_item.dart`
- `kopikoffa/lib/models/order_record.dart`
- `kopikoffa/lib/data/dummy_data.dart` — 6 meja awal, 4 menu awal, & 1 riwayat nota awal (`#SL-015`)
- `kopikoffa/lib/providers/koffa_provider.dart` — State manajemen terpusat (meja, jadwal, keranjang, pesanan)
- `kopikoffa/lib/widgets/mobile_frame.dart` — Wrapper responsif `maxWidth: 430` untuk Chrome
- `kopikoffa/lib/widgets/koffa_header.dart` — AppBar logo + Kopi Koffa
- `kopikoffa/lib/widgets/asset_image_box.dart` — Widget gambar dengan `errorBuilder` placeholder + komentar `TODO ASSET`
- `kopikoffa/lib/widgets/qris_dialog.dart` — Pop Up QRIS + countdown timer + `CustomPaint` QR
- `kopikoffa/lib/screens/splash_screen.dart` — Transisi Splash 1 -> 2 -> 3 -> Get Started
- `kopikoffa/lib/screens/login_screen.dart` — Halaman Login persis Figma
- `kopikoffa/lib/screens/main_navigation_screen.dart` — Shell 3 tab (Reservasi, Menu, Pesanan)
- `kopikoffa/lib/screens/reservation_screen.dart` — Tab 1: Banner, tanggal/jam, grid meja, data pemesan
- `kopikoffa/lib/screens/menu_screen.dart` — Tab 2: Kategori, progress Min. Order, grid menu, floating bar
- `kopikoffa/lib/screens/cart_screen.dart` — Halaman Keranjang: daftar item + Catatan per item + rincian bayar
- `kopikoffa/lib/screens/orders_screen.dart` — Tab 3: Halaman List Nota (`#SL-024`, `#SL-015`)
- `kopikoffa/lib/screens/order_detail_screen.dart` — Halaman Detail Nota Pesanan + catatan item