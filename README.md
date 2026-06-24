# Facultyware - Central Panel

Aplikasi sistem informasi akademik dan manajemen event.

## Ghufran API Module

REST API endpoint untuk integrasi mobile atau pihak ketiga terkait pendaftaran event.
Base URL: `/api/ghufran`

### 1. Dapatkan Daftar Event
`GET /api/ghufran/events`
Parameter query opsional:
- `q`: string pencarian (judul / deskripsi)
- `page`: nomor halaman (default: 1)
- `limit`: item per halaman (default: 10)

### 2. Registrasi Event
`POST /api/ghufran/events/:id/register`
Body (JSON):
```json
{
  "userId": 1,
  "notes": "Alergi seafood"
}
```

### 3. Detail Tiket
`GET /api/ghufran/tickets/:ticketNumber`
Mengembalikan info registrasi beserta data *Data URI* dari QR Code e-ticket.

## Siti API Module (Event & Panitia)

REST API endpoint untuk manajemen event dan panitia.
Base URL: `/admin/api`

Semua response memakai format konsisten:
```json
{
  "status": "success | error",
  "message": "...",
  "data": { }
}
```

### 1. Daftar Event Aktif
`GET /admin/api/events/active`
Mengembalikan seluruh event yang belum dihapus (status != cancelled).

### 2. Daftar Event Terhapus
`GET /admin/api/events/deleted`
Mengembalikan seluruh event dengan status cancelled.

### 3. Daftar Panitia per Event
`GET /admin/api/committee/:id`
`:id` adalah event ID. Mengembalikan daftar anggota panitia (sudah di-join dengan data pegawai sehingga nama tampil langsung).

### 4. Tambah Anggota Panitia
`POST /admin/api/committee/:id`
Body (JSON):
```json
{
  "employee_id": 2,
  "role": "Sekretaris",
  "is_leader": false
}
```
Response `201` jika sukses, `409` jika pegawai sudah terdaftar sebagai panitia pada event tersebut, `404` jika event/pegawai tidak ditemukan.

### 5. Update Anggota Panitia
`PUT /admin/api/committee/:id/:memberId`
`:id` = event ID, `:memberId` = id baris pada `event_committee_members`.
Body (JSON):
```json
{
  "role": "Ketua Panitia",
  "is_leader": true
}
```

### 6. Hapus Anggota Panitia
`DELETE /admin/api/committee/:id/:memberId`

### 7. Export Panitia
- `GET /admin/panitia/export/:id` — unduh Excel (.xlsx)
- `GET /admin/panitia/export/:id/pdf` — unduh PDF
- `GET /admin/panitia/export/:id/docx` — unduh Word (.docx)

### 8. Import Panitia dari File
`POST /admin/events/:id/panitia/import` (multipart/form-data, field `file`)
Menerima file `.xlsx`, `.xls`, atau `.csv` dengan kolom **Nama**, **Peran**, dan **Ketua** (opsional, isi "Ya" untuk menjadikan ketua panitia). Nama dicocokkan otomatis ke data pegawai yang sudah ada di sistem; nama yang tidak ditemukan atau sudah terdaftar sebagai panitia akan dilewati dan dilaporkan di pesan hasil import.

