@extends('admin.layouts.admin')

@section('title', 'Dashboard Utama')

@section('content')
<div class="row">
    <div class="col-12">
        <h3>Selamat Datang Kembali, Admin!</h3>
        <p class="text-muted">Berikut adalah ringkasan aktivitas hari ini.</p>
    </div>
</div>

<div class="row mt-4">
    <div class="col-md-6 col-xl-3 mb-4">
        <div class="card shadow border-start-primary h-100 py-2">
            <div class="card-body">
                <div class="row no-gutters align-items-center">
                    <div class="col me-2">
                        <div class="text-xs fw-bold text-primary text-uppercase mb-1">Total User</div>
                        <div class="h5 mb-0 fw-bold text-gray-800">1,250</div>
                    </div>
                    <div class="col-auto">
                        <i class="bi bi-people fs-2 text-gray-300"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-md-6 col-xl-3 mb-4">
        <div class="card shadow border-start-success h-100 py-2">
            <div class="card-body">
                <div class="row no-gutters align-items-center">
                    <div class="col me-2">
                        <div class="text-xs fw-bold text-success text-uppercase mb-1">Total Driver</div>
                        <div class="h5 mb-0 fw-bold text-gray-800">340</div>
                    </div>
                    <div class="col-auto">
                        <i class="bi bi-person-badge fs-2 text-gray-300"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-md-6 col-xl-3 mb-4">
        <div class="card shadow border-start-info h-100 py-2">
            <div class="card-body">
                <div class="row no-gutters align-items-center">
                    <div class="col me-2">
                        <div class="text-xs fw-bold text-info text-uppercase mb-1">Pesanan Selesai</div>
                        <div class="h5 mb-0 fw-bold text-gray-800">5,821</div>
                    </div>
                    <div class="col-auto">
                        <i class="bi bi-check-circle fs-2 text-gray-300"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>
     <div class="col-md-6 col-xl-3 mb-4">
        <div class="card shadow border-start-warning h-100 py-2">
            <div class="card-body">
                <div class="row no-gutters align-items-center">
                    <div class="col me-2">
                        <div class="text-xs fw-bold text-warning text-uppercase mb-1">Pesanan Berlangsung</div>
                        <div class="h5 mb-0 fw-bold text-gray-800">18</div>
                    </div>
                    <div class="col-auto">
                        <i class="bi bi-arrow-repeat fs-2 text-gray-300"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
@endsection