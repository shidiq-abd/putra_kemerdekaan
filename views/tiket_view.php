<!DOCTYPE html>
<html>
<head>
    <title>Daftar Tiket</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="container mt-5">
    <h2>Daftar Harga Tiket Kolam Renang</h2>
    <table class="table table-bordered mt-3">
        <thead class="table-dark">
            <tr>
                <th>No</th>
                <th>Kategori</th>
                <th>Harga</th>
            </tr>
        </thead>
        <tbody>
            <?php $no = 1; foreach ($data_tiket as $tiket): ?>
            <tr>
                <td><?= $no++; ?></td>
                <td><?= $tiket['kategori']; ?></td>
                <td>Rp <?= number_format($tiket['harga'], 0, ',', '.'); ?></td>
            </tr>
            <?php endforeach; ?>
        </tbody>
    </table>
</body>
</html>