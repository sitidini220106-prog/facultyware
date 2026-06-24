# Dokumentasi Perbaikan Modul Event & Panitia (Siti #1-7)

Modul Manajemen Event & Panitia mengalami beberapa bug yang membuat sebagian besar fitur (no. 2, 4, 5, 6, 7 pada daftar fitur) tidak berfungsi. Dokumen ini merangkum akar masalah dan perbaikan yang sudah dilakukan.

## Akar Masalah Utama

**Bug paling kritis:** kode lama melakukan query ke tabel bernama `committee`, padahal di database (`facultyware.sql`) tabel yang sebenarnya bernama **`event_committee_members`**. Karena tabel `committee` tidak pernah ada, setiap fitur yang berhubungan dengan panitia otomatis gagal/error.

Selain itu, tabel `event_committee_members` hanya menyimpan `employee_id` (bukan nama langsung), sehingga setiap query panitia **wajib di-JOIN** ke tabel `employees` untuk menampilkan nama. Kode lama tidak melakukan JOIN ini.

## Status Per Fitur (Sebelum -> Sesudah)

| No | Fitur | Sebelum | Sesudah |
|----|-------|---------|---------|
| 1 | Admin dapat menambahkan event | ✅ Sudah jalan | ✅ Tidak diubah, tetap jalan |
| 2 | Admin dapat memperbarui data event | ❌ Tidak ada route/controller sama sekali | ✅ Ditambahkan: `GET/POST /admin/events/:id/edit` + halaman form edit |
| 3 | Admin dapat mempublikasikan event | ✅ Sudah jalan | ✅ Tidak diubah, tetap jalan |
| 4 | Admin dapat menentukan anggota panitia | ❌ Tidak ada UI maupun endpoint untuk menambah panitia | ✅ Ditambahkan halaman "Kelola Panitia" + `POST /admin/events/:id/panitia/add` |
| 5 | Admin dapat melihat detail data panitia | ❌ Query ke tabel `committee` yang tidak ada -> selalu gagal/kosong | ✅ Diperbaiki ke tabel `event_committee_members` + JOIN `employees`, ditampilkan di halaman "Kelola Panitia" |
| 6 | Admin dapat mengekspor data panitia ke PDF / DOCX | ❌ Hanya ada export Excel, PDF & DOCX belum ada | ✅ Ditambahkan `GET /admin/panitia/export/:id/pdf` dan `.../docx` (Excel tetap dipertahankan) |
| 7 | API JSON untuk setiap operasi panitia (GET/POST/PUT/DELETE) | ❌ Hanya `GET` (dan itu pun rusak), POST/PUT/DELETE belum pernah dibuat | ✅ Lengkap: `GET/POST /admin/api/committee/:id` dan `PUT/DELETE /admin/api/committee/:id/:memberId` |

## File yang Diubah / Ditambahkan

**Diubah:**
- `controllers/adminController.js` — ditulis ulang lengkap, query tabel diperbaiki, ditambah fungsi baru
- `routes/admin.js` — ditambah endpoint untuk edit event, kelola panitia, export PDF/DOCX, dan REST API panitia
- `views/admin/events.ejs` — ditambah tombol "Edit" dan "Kelola Panitia" pada tiap baris event
- `package.json` — ditambah dependency `docx` (dipakai untuk export Word)
- `README.md` — ditambah dokumentasi endpoint API Siti

**Baru:**
- `views/admin/edit-event.ejs` — form edit event (fitur #2)
- `views/admin/committee.ejs` — halaman kelola & lihat detail panitia (fitur #4 & #5), termasuk tombol export
- `utils/exportCommitteePdf.js` — generator PDF daftar panitia (pakai `pdfkit`, mengikuti pola `generateTicketPdf.js`)
- `utils/exportCommitteeDocx.js` — generator DOCX daftar panitia (pakai `docx`)

## Hasil Pengujian Manual

Karena sandbox pengujian tidak memiliki server MySQL aktif, pengujian dilakukan dengan men-*mock* `lib/db.js` lalu memanggil controller secara langsung melalui Express + Supertest:

1. ✅ `node --check` pada seluruh file yang diubah — tidak ada syntax error.
2. ✅ `require()` seluruh controller dan router — berhasil dimuat, total 19 route admin terdaftar dengan benar (termasuk method GET/POST/PUT/DELETE).
3. ✅ `GET /admin/api/committee/1` (mock data) → `200`, mengembalikan data panitia lengkap dengan nama (hasil JOIN ke `employees`).
4. ✅ `POST /admin/api/committee/1` dengan body valid → `201`, data tersimpan dan dikembalikan.
5. ✅ `POST /admin/api/committee/1` dengan body kosong → `400`, validasi berjalan dengan pesan error yang jelas.
6. ✅ `exportCommitteePdf()` dengan data dummy → menghasilkan file `.pdf` valid (dikonfirmasi dengan `file` command: *PDF document, version 1.3*).
7. ✅ `exportCommitteeDocx()` dengan data dummy → menghasilkan file `.docx` valid (dikonfirmasi dengan `file` command: *Microsoft Word 2007+*).

## Update Tambahan: Navigasi Sidebar & Halaman Landing Panitia

Setelah revisi awal, ditemukan bahwa link sidebar "Tambah Event" dan "Publish Event" masih mengarah ke URL yang identik (`/admin/events`), dan "Kelola Panitia" / "Export Panitia" tidak punya halaman sendiri. Diperbaiki sebagai berikut:

| Menu Sidebar | Sebelum | Sesudah |
|---|---|---|
| Tambah Event | `/admin/events` | `/admin/events#tambah-event` (langsung scroll ke form tambah) |
| Publish Event | `/admin/events` | `/admin/events#daftar-event` (langsung scroll ke tabel + tombol publikasi) |
| Kelola Panitia | `/admin/events` (sama dengan menu lain) | `/admin/panitia` (halaman baru, lihat di bawah) |
| Export Panitia | `/admin/events` (sama dengan menu lain) | `/admin/panitia` (halaman baru, lihat di bawah) |

**Halaman baru `/admin/panitia`** (controller: `panitiaIndex`, view: `views/admin/panitia-index.ejs`):
- Judul halaman: "Kelola Panitia"
- Menampilkan **semua event** yang ada beserta jumlah panitia yang sudah terdaftar di masing-masing event
- Ada kolom pencarian untuk filter event
- Setiap baris event punya tombol "Kelola Panitia" yang mengarah ke `/admin/events/:id/panitia` — di halaman itulah baru muncul form tambah panitia, tabel detail, dan tombol export (PDF/DOCX/Excel) untuk event yang dipilih

Sudah dites end-to-end (HTTP request penuh via Supertest):
- `GET /admin/panitia` → 200, menampilkan daftar event dengan jumlah panitia masing-masing
- Klik salah satu event → `GET /admin/events/:id/panitia` → 200, form tambah panitia tampil
- Dikonfirmasi `GET /admin/panitia/export/:id` (route export yang sudah ada) tidak konflik dengan `GET /admin/panitia` (route baru) — keduanya mengembalikan response yang benar sesuai fungsinya masing-masing.



1. Jalankan `npm install` di root project (akan menarik package `docx` yang baru ditambahkan).
2. Pastikan file `.env` berisi kredensial database yang benar (`DB_HOST`, `DB_USER`, `DB_PASSWORD`, `DB_NAME`, `SESSION_SECRET`).
3. Import ulang `facultyware.sql` jika database lokal belum punya tabel `event_committee_members`.
4. Jalankan `npm run dev`, lalu login sebagai admin dan buka menu **Event & Panitia** di sidebar:
   - Coba **Edit** salah satu event (fitur #2).
   - Coba **Kelola Panitia**, tambahkan anggota, lalu cek tabelnya menampilkan nama dengan benar (fitur #4 & #5).
   - Coba tombol **Export PDF** dan **Export DOCX** di halaman Kelola Panitia (fitur #6).
   - Tes endpoint API dengan Postman/Thunder Client: `GET`, `POST`, `PUT`, `DELETE` ke `/admin/api/committee/:id` (fitur #7).
