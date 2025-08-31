<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\User;
use Illuminate\Support\Facades\Hash;

class AdminUserSeeder extends Seeder
{
    public function run(): void
    {
        User::create([
            'name' => 'Admin Satu',
            'email' => 'admin1@singo.jek',
            'phone_number' => '081111111111',
            'password' => Hash::make('password123'),
        ]);

        User::create([
            'name' => 'Admin Dua',
            'email' => 'admin2@singo.jek',
            'phone_number' => '082222222222',
            'password' => Hash::make('password123'),
        ]);
    }
}