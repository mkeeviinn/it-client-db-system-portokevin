CREATE TABLE klien (
    id_klien SERIAL PRIMARY KEY,
    nama_perusahaan VARCHAR(100) NOT NULL,
    industri VARCHAR(50) CHECK (industri IN ('Startup', 'Enterprise', 'E-commerce', 'Pemerintah', 'Lainnya')),
    alamat TEXT,
    email VARCHAR(100) UNIQUE,
    telepon VARCHAR(20),
    tanggal_bergabung DATE DEFAULT CURRENT_DATE,
    tingkat_prioritas VARCHAR(10) CHECK (tingkat_prioritas IN ('Low', 'Medium', 'High', 'VIP')),
    status_aktif BOOLEAN DEFAULT TRUE
);

CREATE TABLE proyek (
    id_proyek SERIAL PRIMARY KEY,
    id_klien INTEGER REFERENCES klien(id_klien),
    nama_proyek VARCHAR(100) NOT NULL,
    deskripsi TEXT,
    tanggal_mulai DATE,
    deadline DATE,
    anggaran NUMERIC(12,2),
    status VARCHAR(20) CHECK (status IN ('Planning', 'Development', 'Testing', 'Deployed', 'Maintenance', 'Cancelled')),
    teknologi_utama VARCHAR(100)  
);

INSERT INTO klien (nama_perusahaan, industri, alamat, email, telepon, tingkat_prioritas)
VALUES
    ('TechVision Inc.', 'Startup', 'Jl. BSD Green Office Park, Tangerang', 'contact@techvision.id', '021-12345678', 'High'),
    ('Bank Mandala Digital', 'Enterprise', 'Gedung Mandala Tower, Jakarta', 'it@bankmandala.co.id', '021-87654321', 'VIP'),
    ('E-Shop Indonesia', 'E-commerce', 'Kawasan Industri Cikarang, Bekasi', 'support@eshop.co.id', '021-11223344', 'Medium'),
    ('Dinas Kominfo Jabar', 'Pemerintah', 'Jl. Diponegoro No. 66, Bandung', 'kominfo@jabarprov.go.id', '022-55667788', 'High'),
    ('HealthTech Solutions', 'Startup', 'Jl. Prof. Dr. Satrio, Kuningan, Jakarta', 'hello@healthtech.com', '021-99887766', 'Medium');

INSERT INTO proyek (id_klien, nama_proyek, deskripsi, tanggal_mulai, deadline, anggaran, status, teknologi_utama)
VALUES
    (1, 'Aplikasi Manajemen Proyek', 'Pengembangan aplikasi project management berbasis web', '2024-01-15', '2024-06-30', 250000000, 'Development', 'React, Node.js, PostgreSQL'),
    (2, 'Migrasi Sistem Core Banking', 'Upgrade sistem legacy ke microservices', '2023-11-01', '2024-12-31', 1500000000, 'Planning', 'Java, Kubernetes, Oracle DB'),
    (3, 'Optimasi Checkout E-commerce', 'Redesign flow checkout untuk konversi lebih tinggi', '2024-02-10', '2024-04-30', 120000000, 'Testing', 'Vue.js, Laravel, Redis'),
    (4, 'Sistem Layanan Publik Online', 'Aplikasi layanan masyarakat terintegrasi', '2024-03-01', '2024-09-30', 500000000, 'Development', 'Django, PostgreSQL, Docker'),
    (5, 'Platform Telemedicine', 'Aplikasi konsultasi dokter online', '2023-09-01', '2024-05-15', 350000000, 'Deployed', 'Flutter, Firebase, Python');

select* from klien;

select* from proyek;