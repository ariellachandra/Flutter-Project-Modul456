<?php
$conn = new mysqli("localhost", "root", "", "toko_api");

if ($conn->connect_error) {
    die("Gagal konek: " . $conn->connect_error);
}
echo "✅ Koneksi MySQL Berhasil!";
?>
