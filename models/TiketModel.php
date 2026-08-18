<?php
class TiketModel {
    private $db;

    public function __construct($koneksi) {
        $this->db = $koneksi;
    }

    public function getAllTiket() {
        return mysqli_query($this->db, "SELECT * FROM tb_tiket");
    }
}
?>