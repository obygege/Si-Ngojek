@extends('admin.layouts.admin')

@section('title', 'Manajemen Banner Slider')

@section('content')
<div class="d-flex justify-content-between align-items-center mb-4">
    <h3>Daftar Banner</h3>
    <a href="{{ route('admin.banners.create') }}" class="btn btn-primary">Tambah Banner Baru</a>
</div>

@if (session('success'))
    <div class="alert alert-success">
        {{ session('success') }}
    </div>
@endif

<div class="card">
    <div class="card-body">
        <table class="table">
            <thead>
                <tr>
                    <th>Gambar</th>
                    <th>Judul</th>
                    <th>Aksi</th>
                </tr>
            </thead>
            <tbody>
                @forelse ($banners as $banner)
                    <tr>
                        <td>
                            <img src="{{ asset('storage/' . $banner->image_path) }}" alt="{{ $banner->title }}" width="150">
                        </td>
                        <td>{{ $banner->title }}</td>
                        <td>
                            <form action="{{ route('admin.banners.destroy', $banner->id) }}" method="POST" onsubmit="return confirm('Apakah Anda yakin ingin menghapus banner ini?');">
                                @csrf
                                @method('DELETE')
                                <button type="submit" class="btn btn-danger btn-sm">Hapus</button>
                            </form>
                        </td>
                    </tr>
                @empty
                    <tr>
                        <td colspan="3" class="text-center">Belum ada banner.</td>
                    </tr>
                @endforelse
            </tbody>
        </table>
    </div>
</div>
@endsection