<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\API\AuthController;
use App\Models\Banner;

Route::post('/register', [AuthController::class, 'register']);
Route::post('/login', [AuthController::class, 'login']);

Route::middleware('auth:sanctum')->get('/user', function (Request $request) {
    return $request->user();
});

Route::get('/banners', function () {
    $banners = Banner::latest()->get()->map(function ($banner) {
        return [
            'id' => $banner->id,
            'title' => $banner->title,
            'image_url' => asset('storage/' . $banner->image_path)
        ];
    });
    return response()->json($banners);
});