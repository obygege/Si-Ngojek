<div class="sidebar d-flex flex-column flex-shrink-0 p-3">
    <a href="{{ route('admin.dashboard') }}"
        class="d-flex align-items-center mb-3 mb-md-0 me-md-auto text-white text-decoration-none">
        <img src="{{ asset('images/logo.png') }}" alt="Logo" style="height: 40px;" class="me-3">
        <span class="fs-5 text-uppercase fw-bold">SI NGOJEK ADMIN</span>
    </a>
    <hr class="text-white">
    <ul class="nav nav-pills flex-column mb-auto">
        <li class="nav-item">
            <a href="{{ route('admin.dashboard') }}"
                class="nav-link {{ request()->routeIs('admin.dashboard') ? 'active' : '' }}" aria-current="page">
                <i class="bi bi-speedometer2"></i>
                Dashboard
            </a>
        </li>
        <li>
            <a href="#" class="nav-link">
                <i class="bi bi-people"></i>
                Manajemen User
            </a>
        </li>
        <li>
            <a href="#" class="nav-link">
                <i class="bi bi-person-badge"></i>
                Manajemen Driver
            </a>
        </li>
        <li>
            <a href="#" class="nav-link">
                <i class="bi bi-receipt"></i>
                Daftar Pesanan
            </a>
        </li>
        <li>
            <a href="{{ route('admin.banners.index') }}"
                class="nav-link {{ request()->routeIs('admin.banners.*') ? 'active' : '' }}">
                <i class="bi bi-card-image"></i>
                Edit Banner Slider
            </a>
        </li>
        <div class="sidebar-heading mt-3">Lainnya</div>
        <li>
            <a href="#" class="nav-link">
                <i class="bi bi-gear"></i>
                Pengaturan
            </a>
        </li>
    </ul>
    <hr class="text-white">
    <div class="dropdown">
        <a href="#" class="d-flex align-items-center text-white text-decoration-none dropdown-toggle"
            data-bs-toggle="dropdown" aria-expanded="false">
            <img src="https://via.placeholder.com/40" alt="" width="32" height="32"
                class="rounded-circle me-2">
            <strong>Admin</strong>
        </a>
        <ul class="dropdown-menu dropdown-menu-dark text-small shadow">
            <li><a class="dropdown-item" href="#">Profil</a></li>
            <li>
                <hr class="dropdown-divider">
            </li>
            <li>
                <a class="dropdown-item" href="#"
                    onclick="event.preventDefault(); document.getElementById('logout-form').submit();">
                    Keluar
                </a>
                <form id="logout-form" action="{{ route('admin.logout') }}" method="POST" style="display: none;">
                    @csrf
                </form>
            </li>
        </ul>
    </div>
</div>
