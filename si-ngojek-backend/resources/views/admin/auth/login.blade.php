<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login - si ngojek</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #e1f5fe; /* Light Blue 50 */
        }
        .login-card {
            width: 100%;
            max-width: 450px;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }
        .login-card .logo {
            height: 60px;
            margin-bottom: 2rem;
        }
        .btn-login {
            background-color: #29b6f6; /* Light Blue 400 */
            border-color: #29b6f6;
            font-weight: bold;
            padding: 12px;
        }
        .btn-login:hover {
            background-color: #039be5; /* Light Blue 600 */
            border-color: #039be5;
        }
    </style>
</head>
<body class="d-flex align-items-center justify-content-center vh-100">
    <div class="card login-card border-0">
        <div class="card-body">
            <div class="text-center">
                <img src="{{ asset('images/logo.png') }}" alt="Logo" class="logo">
                <h3 class="mb-1 fw-bold">ADMIN LOGIN</h3>
                <p class="text-muted mb-4">Selamat Datang Kembali</p>
            </div>
            
            @error('login')
                <div class="alert alert-danger" role="alert">
                    {{ $message }}
                </div>
            @enderror

            <form method="POST" action="{{ route('admin.login') }}">
                @csrf
                <div class="mb-3">
                    <label for="login" class="form-label">Alamat Email atau Nomor HP</label>
                    <input type="text" class="form-control" id="login" name="login" value="{{ old('login') }}" required autofocus>
                </div>
                <div class="mb-4">
                    <label for="password" class="form-label">Password</label>
                    <input type="password" class="form-control" id="password" name="password" required>
                </div>
                <div class="d-grid">
                    <button type="submit" class="btn btn-primary btn-login text-white">MASUK</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>