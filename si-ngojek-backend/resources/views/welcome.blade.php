<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Selamat Datang di si ngojek</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f0f8ff;
        }
        .welcome-container {
            text-align: center;
        }
        .logo {
            width: 120px;
            margin-bottom: 2rem;
        }
        .btn-custom {
            background-color: #29b6f6; /* Light Blue 400 */
            border-color: #29b6f6;
            font-size: 1.2rem;
            padding: 0.8rem 2.5rem;
            font-weight: bold;
            transition: background-color 0.3s ease;
        }
        .btn-custom:hover {
            background-color: #039be5; /* Light Blue 600 */
            border-color: #039be5;
        }
    </style>
</head>
<body class="d-flex align-items-center justify-content-center vh-100">
    <div class="welcome-container">
        <img src="{{ asset('images/logo.png') }}" alt="Logo si ngojek" class="logo">
        <h1 class="display-4 fw-bold">Selamat Datang di si ngojek</h1>
        <p class="lead text-muted mb-4">Platform untuk mengelola semua kebutuhan operasional Anda.</p>
        <div>
            <a href="{{ route('admin.login') }}" class="btn btn-primary btn-custom text-white">
                Masuk sebagai Admin
            </a>
        </div>
    </div>
</body>
</html>