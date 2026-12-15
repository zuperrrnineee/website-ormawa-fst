# Website ORMAWA Fakultas Sains dan Teknologi

Website pengelolaan Organisasi Mahasiswa (ORMAWA) Fakultas Sains dan Teknologi berbasis Laravel 9 dan MySQL.

## Teknologi
- PHP
- Laravel 9
- MySQL
- Bootstrap
- HTML, CSS, JavaScript

## Fitur
- Beranda dan profil ORMAWA
- Informasi kegiatan
- Pendaftaran anggota
- Pendaftaran kegiatan
- Aspirasi mahasiswa
- Pertanyaan dan FAQ
- Galeri dokumentasi
- Dashboard pengurus
- Pengelolaan data ORMAWA

## Cara Instalasi

### 1. Persiapan
Pastikan sudah menginstal:
- XAMPP
- Composer
- PHP 8.0.2 atau lebih baru

### 2. Ekstrak Project
Ekstrak file `app_laravel_pengembangan.zip` ke folder `htdocs` XAMPP.

### 3. Instal Dependency
Buka terminal di folder project, kemudian jalankan:

```bash
composer install
```

### 4. Konfigurasi Environment
Salin `.env.example` menjadi `.env`, kemudian sesuaikan konfigurasi database:

```env
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=ormawa_pengembangan_db
DB_USERNAME=root
DB_PASSWORD=
```

### 5. Import Database
- Buka phpMyAdmin.
- Buat database `ormawa_pengembangan_db`.
- Import file `ormawa_pengembangan_db.sql`.

### 6. Generate Application Key

```bash
php artisan key:generate
```

### 7. Jalankan Project

```bash
php artisan serve --port=8002
```

Buka browser:

`http://127.0.0.1:8002`

## Catatan
Project ini dikembangkan untuk kebutuhan pembelajaran dan pengembangan sistem informasi ORMAWA Fakultas Sains dan Teknologi.
