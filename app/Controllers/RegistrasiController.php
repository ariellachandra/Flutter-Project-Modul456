<?php
namespace App\Controllers;
use App\Models\MemberModel; // Import MemberModel

// Kelas ini 'mewarisi' BaseController agar bisa memakai failResponse() & successResponse()
class RegistrasiController extends BaseController 
{
    /**
     * Fungsi untuk memproses pembuatan member baru (registrasi).
     * Dipetakan ke POST /registrasi
     */
    public function create()
    {
        $model = new MemberModel();
        $data = $this->request->getJSON();

        // Validasi input
        if (!isset($data->nama) || !isset($data->email) || !isset($data->password)) {
            return $this->failResponse("Nama, email, dan password diperlukan", 400);
        }

        // Validasi panjang password
        if (strlen($data->password) < 8) {
            return $this->failResponse("Password minimal 8 karakter", 400);
        }

        if ($model->where('email', $data->email)->first()) {
            return $this->failResponse("Email sudah terdaftar", 400);
        }

        try {
            $model->insert([
                'nama' => $data->nama,
                'email' => $data->email,
                'password' => $data->password
            ]);
            return $this->successResponse("Registrasi berhasil", [], 201);
        } catch (\Exception $e) {
            return $this->failResponse("Gagal mendaftar: " . $e->getMessage(), 500);
        }
    }
}