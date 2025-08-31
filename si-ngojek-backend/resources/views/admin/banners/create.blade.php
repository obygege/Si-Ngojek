@extends('admin.layouts.admin')

@section('title', 'Tambah Banner Baru')

@section('content')
<h3>Form Tambah Banner Baru</h3>
<div class="card mt-4">
    <div class="card-body">
        <form action="{{ route('admin.banners.store') }}" method="POST" enctype="multipart/form-data">
            @csrf
            <div class="mb-3">
                <label for="title" class="form-label">Judul Banner</label>
                <input type="text" class="form-control" id="title" name="title" required>
            </div>
            <div class="mb-3">
                <label for="image" class="form-label">Gambar Banner (Rasio 16:9 disarankan)</label>
                <input class="form-control" type="file" id="image" name="image" required>
            </div>
            <button type="submit" class="btn btn-primary">Simpan</button>
            <a href="{{ route('admin.banners.index') }}" class="btn btn-secondary">Batal</a>
        </form>
    </div>
</div>
@endsection