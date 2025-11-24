-- =========================================================
-- NAMA : (MUHAMMAD AYDIL)
-- NIM  : (D0224028)
-- =========================================================

-- =========================================================
-- QUERY WHERE DAN BETWEEN
-- =========================================================

-- Barang dengan harga antara 300.000 - 1.500.000
SELECT *
FROM barang
WHERE harga BETWEEN 300000 AND 1500000;

-- Transaksi antara tanggal 2025-11-02 sampai 2025-11-06
SELECT *
FROM transaksi
WHERE tanggal_beli BETWEEN '2025-11-02' AND '2025-11-06';

-- Pelanggan yang namanya mengandung huruf 'i'
SELECT *
FROM pelanggan
WHERE nama LIKE '%i%';

-- Barang kategori Laptop dan harga antara 5.000.000 - 8.000.000
SELECT *
FROM barang
WHERE kategori = 'Laptop'
  AND harga BETWEEN 5000000 AND 8000000;

-- Transaksi untuk id pelanggan 3 sampai 12
SELECT *
FROM transaksi
WHERE id_pelanggan BETWEEN 3 AND 12;
