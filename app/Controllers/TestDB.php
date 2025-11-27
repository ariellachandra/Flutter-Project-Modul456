<?php

namespace App\Controllers;

use CodeIgniter\Controller;
use Config\Database;

class Testdb extends Controller
{
    public function index()
    {
        try {
            $db = Database::connect();
            $db->connect();
            echo "✅ Koneksi ke database berhasil!";
        } catch (\Throwable $e) {
            echo "<h3 style='color:red'>❌ Gagal terhubung ke database!</h3>";
            echo "<p><strong>Detail error:</strong> " . $e->getMessage() . "</p>";
        }
    }
}
