# Latihan Docker

Proyek ini merupakan aplikasi web sederhana menggunakan PHP 8.3, PostgreSQL 16, dan Docker Compose. Aplikasi menyediakan endpoint `/health` untuk memeriksa kondisi aplikasi dan database, serta endpoint `/` untuk menampilkan jumlah data mahasiswa.

## Persyaratan

- Docker Engine
- Docker Compose Plugin
- Git

## Cara Menjalankan Proyek

1. **Clone repository dan masuk ke direktori proyek.**
   ```bash
   git clone [https://github.com/aryaputramp08-sourc/website-portofolio]
   cd latihan-docker
   ```

2. **Buat file konfigurasi lingkungan.**
   ```bash
   cp .env.example .env
   ```
   Sesuaikan nilai `POSTGRES_DB`, `POSTGRES_USER`, dan `POSTGRES_PASSWORD` pada file `.env`.

3. **Bangun image dan jalankan seluruh layanan.**
   ```bash
   docker compose up -d --build
   ```

4. **Periksa status container dan akses aplikasi.**
   ```bash
   docker compose ps
   curl http://localhost:8080/health
   curl http://localhost:8080/
   ```
   Aplikasi dapat diakses melalui `http://localhost:8080` dan Mailpit melalui `http://localhost:8025`.

5. **Hentikan layanan setelah selesai digunakan.**
   ```bash
   docker compose down
   ```

## Layanan

| Layanan | Keterangan |
|---|---|
| App | Aplikasi PHP |
| PostgreSQL | Database aplikasi |
| Mailpit | Pengujian email |

## Keamanan

- File `.env` tidak boleh dimasukkan ke repository Git.
- Gunakan `.env.example` sebagai contoh konfigurasi.
- PostgreSQL hanya dapat diakses melalui jaringan internal Docker dan tidak membuka port database langsung ke laptop.
- Aplikasi dan Mailpit hanya dipublikasikan melalui alamat lokal `127.0.0.1`.
