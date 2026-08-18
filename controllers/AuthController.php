<?php
class AuthController {
    private $koneksi;

    public function __construct($db) {
        $this->koneksi = $db;
    }

    public function index() {
        include 'views/login_view.php';
    }

    public function proses_login() {
        $user = $_POST['username'];
        $pass = $_POST['password'];

        $query = mysqli_query($this->koneksi, "SELECT * FROM tb_user WHERE username='$user' AND password='$pass'");
        $data  = mysqli_fetch_assoc($query);

        if ($data) {
            // Hilangkan session_start() di sini karena sudah ada di index.php
            $_SESSION['id_user'] = $data['id_user'];
            $_SESSION['nama']    = $data['nama'];
            $_SESSION['role']    = $data['role'];
            header("Location: index.php?page=transaksi");
        } else {
            echo "<script>alert('Login Gagal!'); window.location='index.php';</script>";
        }
    }
}
?>