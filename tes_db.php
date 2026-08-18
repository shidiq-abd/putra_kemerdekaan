<?php
$koneksi = mysqli_connect("localhost", "root", "", "db_tiket_kolam_renang");

if ($koneksi) {
    echo "Gokil! Koneksi Database Berhasil.";
} else {
    echo "Gagal total bro: " . mysqli_connect_error();
}
?>