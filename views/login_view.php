<!DOCTYPE html>
<html>
<head>
    <title>Login Tiket</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-dark text-white p-5">
    <div class="container col-md-4">
        <h2 class="text-center">LOGIN TIKET</h2>
        <form action="index.php?page=proses_login" method="POST">
            <input type="text" name="username" class="form-control mb-2" placeholder="Username" required>
            <input type="password" name="password" class="form-control mb-2" placeholder="Password" required>
            <button type="submit" name="login" class="btn btn-primary w-100">MASUK</button>
        </form>
    </div>
</body>
</html>