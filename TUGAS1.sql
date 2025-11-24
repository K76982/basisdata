-- =========================================================
-- NAMA : (MUHAMMAD AYDIL)
-- NIM  : (D0224025)
-- =========================================================

-- Buat database
CREATE DATABASE toko_pakaian;
USE toko_pakaian;

-- Tabel pelanggan
CREATE TABLE pelanggan (
    id_pelanggan SERIAL PRIMARY KEY,
    nama VARCHAR(100),
    alamat VARCHAR(150),
    no_telp VARCHAR(15)
);

-- Tabel produk
CREATE TABLE produk (
    id_produk SERIAL PRIMARY KEY,
    nama_produk VARCHAR(100),
    ukuran VARCHAR(10),
    harga INT,
    kategori VARCHAR(50)
);

-- Tabel transaksi
CREATE TABLE transaksi (
    id_transaksi SERIAL PRIMARY KEY,
    id_pelanggan INT,
    id_produk INT,
    tanggal_beli DATE,
    jumlah INT,
    FOREIGN KEY (id_pelanggan) REFERENCES pelanggan(id_pelanggan),
    FOREIGN KEY (id_produk) REFERENCES produk(id_produk)
);

-- DATA PELANGGAN (15 baris)
INSERT INTO pelanggan (nama, alamat, no_telp) VALUES
('Andi Santoso', 'Jl. Jambu No. 10', '081300000001'),
('Mira Salsabila', 'Jl. Kemuning No. 4', '081300000002'),
('Dian Prasetyo', 'Jl. Angsana No. 7', '081300000003'),
('Tania Wulandari', 'Jl. Matoa No. 9', '081300000004'),
('Ridho Mahendra', 'Jl. Alpukat No. 2', '081300000005'),
('Citra Amelia', 'Jl. Mawar No. 15', '081300000006'),
('Randy Saputra', 'Jl. Sawo No. 11', '081300000007'),
('Nabila Adinda', 'Jl. Flamboyan No. 5', '081300000008'),
('Heri Gunawan', 'Jl. Merpati No. 3', '081300000009'),
('Felia Karina', 'Jl. Cempaka No. 12', '081300000010'),
('Yuda Pratama', 'Jl. Anggrek No. 14', '081300000011'),
('Sarah Nabila', 'Jl. Dahlia No. 6', '081300000012'),
('Rio Saputra', 'Jl. Kenanga No. 8', '081300000013'),
('Lia Melati', 'Jl. Belimbing No. 16', '081300000014'),
('Fikri Akbar', 'Jl. Randu No. 18', '081300000015');

-- DATA PRODUK (15 baris)
INSERT INTO produk (nama_produk, ukuran, harga, kategori) VALUES
('Kaos Polos Pria', 'L', 75000, 'Kaos'),
('Kemeja Formal', 'M', 150000, 'Kemeja'),
('Jaket Hoodie', 'XL', 230000, 'Jaket'),
('Celana Jeans', '32', 180000, 'Celana'),
('Rok Mini', 'M', 95000, 'Rok'),
('Sweater Rajut', 'L', 120000, 'Sweater'),
('Kaos Wanita', 'S', 65000, 'Kaos'),
('Cardigan', 'M', 140000, 'Outer'),
('Celana Jogger', 'L', 110000, 'Celana'),
('Topi Fashion', '-', 45000, 'Aksesoris'),
('Sabuk Kulit', '-', 85000, 'Aksesoris'),
('Sepatu Canvas', '42', 200000, 'Sepatu'),
('Kemeja Denim', 'L', 170000, 'Kemeja'),
('Tas Selempang', '-', 130000, 'Aksesoris'),
('Jaket Parasut', 'XL', 210000, 'Jaket');

-- DATA TRANSAKSI (15 baris)
INSERT INTO transaksi (id_pelanggan, id_produk, tanggal_beli, jumlah) VALUES
(1, 3, '2025-11-01', 1),
(2, 1, '2025-11-02', 2),
(3, 5, '2025-11-03', 1),
(4, 2, '2025-11-03', 1),
(5, 4, '2025-11-04', 1),
(6, 6, '2025-11-05', 1),
(7, 7, '2025-11-05', 3),
(8, 8, '2025-11-06', 1),
(9, 9, '2025-11-06', 2),
(10, 10, '2025-11-07', 1),
(11, 11, '2025-11-07', 1),
(12, 12, '2025-11-08', 1),
(13, 13, '2025-11-08', 1),
(14, 14, '2025-11-09', 1),
(15, 15, '2025-11-09', 1);
