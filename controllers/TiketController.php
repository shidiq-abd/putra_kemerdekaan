<?php
include_once 'models/TiketModel.php';

class TiketController {
    private $model;

    public function __construct($koneksi) {
        $this->model = new TiketModel($koneksi);
    }

    public function index() {
        $data_tiket = $this->model->getAllTiket();
        include 'views/tiket_view.php';
    }
}
?>