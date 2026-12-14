<?php
// Login admin/kasir StudioMusik untuk XAMPP (server-side, session PHP).
//   POST api/login.php            body JSON {"username":"admin","password":"..."}
//   POST api/login.php?aksi=keluar
//   GET  api/login.php?aksi=saya  -> cek sesi yang sedang login
// Password disimpan sebagai hash (password_hash) di tabel pengguna.
// Akun contoh dari SQL: admin/admin123 dan kasir/kasir123 — WAJIB ganti
// password saat login pertama (kolom wajib_ganti_password = 1).
declare(strict_types=1);

session_start();
require __DIR__ . '/koneksi.php';

header('Content-Type: application/json; charset=utf-8');

$aksi = $_GET['aksi'] ?? 'masuk';
$method = $_SERVER['REQUEST_METHOD'];

function bodyJsonLogin(): array
{
    $raw = file_get_contents('php://input');
    $data = json_decode($raw ?: '[]', true);
    return is_array($data) ? $data : [];
}

try {
    if ($aksi === 'keluar' && $method === 'POST') {
        $_SESSION = [];
        session_destroy();
        echo json_encode(['ok' => true, 'pesan' => 'Sudah keluar.']);
        exit;
    }

    if ($aksi === 'saya' && $method === 'GET') {
        if (empty($_SESSION['pengguna_id'])) {
            http_response_code(401);
            echo json_encode(['error' => 'Belum login.']);
            exit;
        }
        echo json_encode(['data' => [
            'username' => $_SESSION['username'],
            'peran' => $_SESSION['peran'],
            'wajib_ganti_password' => (bool) $_SESSION['wajib_ganti_password'],
        ]]);
        exit;
    }

    if ($aksi === 'ganti-password' && $method === 'POST') {
        if (empty($_SESSION['pengguna_id'])) {
            http_response_code(401);
            echo json_encode(['error' => 'Belum login.']);
            exit;
        }
        $input = bodyJsonLogin();
        $baru = (string) ($input['password_baru'] ?? '');
        if (strlen($baru) < 8) {
            http_response_code(400);
            echo json_encode(['error' => 'Password baru minimal 8 karakter.']);
            exit;
        }
        $stmt = $pdo->prepare(
            'UPDATE pengguna SET password_hash = ?, wajib_ganti_password = 0 WHERE id = ?'
        );
        $stmt->execute([password_hash($baru, PASSWORD_DEFAULT), $_SESSION['pengguna_id']]);
        $_SESSION['wajib_ganti_password'] = false;
        echo json_encode(['ok' => true, 'pesan' => 'Password diganti.']);
        exit;
    }

    if ($method !== 'POST') {
        http_response_code(405);
        echo json_encode(['error' => 'Login memakai POST.']);
        exit;
    }

    $input = bodyJsonLogin();
    $username = trim((string) ($input['username'] ?? ''));
    $password = (string) ($input['password'] ?? '');
    if ($username === '' || $password === '') {
        http_response_code(400);
        echo json_encode(['error' => 'Username dan password wajib diisi.']);
        exit;
    }

    $stmt = $pdo->prepare(
        'SELECT id, username, password_hash, peran, wajib_ganti_password
         FROM pengguna WHERE username = ? AND aktif = 1'
    );
    $stmt->execute([$username]);
    $user = $stmt->fetch();

    if (!$user || !password_verify($password, $user['password_hash'])) {
        http_response_code(401);
        echo json_encode(['error' => 'Username atau password salah.']);
        exit;
    }

    session_regenerate_id(true);
    $_SESSION['pengguna_id'] = (int) $user['id'];
    $_SESSION['username'] = $user['username'];
    $_SESSION['peran'] = $user['peran']; // admin | kasir
    $_SESSION['wajib_ganti_password'] = (bool) $user['wajib_ganti_password'];

    echo json_encode(['data' => [
        'username' => $user['username'],
        'peran' => $user['peran'],
        'wajib_ganti_password' => (bool) $user['wajib_ganti_password'],
    ]]);
} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode(['error' => 'Query gagal. Cek tabel pengguna di api/db_studio_musik.sql.']);
}
