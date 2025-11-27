<?php
namespace App\Controllers;
use App\Models\MemberTokenModel;

class LogoutController extends BaseController
{
    /**
     * Endpoint: POST /logout
     * Logika: Menghapus token dari tabel member_token
     */
    public function logout()
    {
        $tokenModel = new MemberTokenModel();

        // Ambil token dari Header Authorization
        $authHeader = $this->request->getHeaderLine('Authorization');

        // Header seharusnya dikirim seperti: Authorization: Bearer <token>
        if (!$authHeader || !str_starts_with($authHeader, 'Bearer ')) {
            return $this->failResponse("Token tidak ditemukan di header Authorization", 401);
        }

        // Ambil token-nya
        $token = trim(str_replace('Bearer', '', $authHeader));

        // Cek apakah token ada di database
        $existing = $tokenModel->where('auth_key', $token)->first();

        if (!$existing) {
            return $this->failResponse("Token tidak valid atau sudah logout", 401);
        }

        // Hapus token dari tabel
        try {
            $tokenModel->delete($existing['id']);
            return $this->successResponse("Logout berhasil", [], 200);
        } catch (\Exception $e) {
            return $this->failResponse("Gagal logout: " . $e->getMessage(), 500);
        }
    }
}
