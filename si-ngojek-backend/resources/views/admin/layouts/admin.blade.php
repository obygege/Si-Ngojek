<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - si ngojek</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        body {
            background-color: #f8f9fa;
        }
        .sidebar {
            width: 280px;
            min-height: 100vh;
            background-color: #29b6f6; /* Light Blue 400 */
            padding-top: 1rem;
        }
        .sidebar .nav-link {
            color: #ffffff;
            font-size: 1.1rem;
            margin: 0.2rem 0;
            padding: 0.8rem 1rem;
            border-radius: 0.5rem;
        }
        .sidebar .nav-link:hover, .sidebar .nav-link.active {
            background-color: #039be5; /* Light Blue 600 */
        }
        .sidebar .nav-link .bi {
            margin-right: 0.8rem;
        }
        .sidebar .sidebar-heading {
            font-size: 0.9rem;
            text-transform: uppercase;
            color: #e1f5fe; /* Light Blue 50 */
            padding: 0 1rem;
            margin-top: 1rem;
        }
        .main-content {
            flex-grow: 1;
        }
        .navbar {
            box-shadow: 0 2px 4px rgba(0,0,0,.05);
        }
    </style>
</head>
<body>
    <div class="d-flex">
        @include('admin.partials.sidebar')
        <div class="main-content">
            @include('admin.partials.navbar')
            <main class="p-4">
                @yield('content')
            </main>
            @include('admin.partials.footer')
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>