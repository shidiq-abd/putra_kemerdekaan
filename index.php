<?php
session_start();
error_reporting(E_ALL);
ini_set('display_errors', 1);

require_once 'config/koneksi.php';
require_once 'controllers/AuthController.php';

$page = isset($_GET['page']) ? $_GET['page'] : 'login';
$auth = new AuthController($koneksi);

if ($page == 'login') {
    $auth->index();
} elseif ($page == 'proses_login') {
    $auth->proses_login();
} elseif ($page == 'transaksi') {
    if (!isset($_SESSION['id_user'])) { header("Location: index.php"); } // Proteksi login
    echo "<h1>Selamat Datang, " . $_SESSION['nama'] . "!</h1>";
    echo "<p>Halaman Transaksi Kolam Renang</p>";
    echo "<a href='index.php?page=logout'>Logout</a>";
} elseif ($page == 'logout') {
    session_destroy();
    header("Location: index.php");
}
?>