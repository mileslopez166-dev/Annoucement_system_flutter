<?php

namespace Database\Seeders;

use App\Models\Category;
use App\Models\User;
// use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class DatabaseSeeder extends Seeder
{
    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        $admin = User::firstOrCreate(
            ['email' => 'admin@example.com'],
            [
                'name' => 'Community Admin',
                'password' => Hash::make('password123'),
                'role' => 'admin',
            ],
        );

        User::firstOrCreate(
            ['email' => 'user@example.com'],
            [
                'name' => 'Community User',
                'password' => Hash::make('password123'),
                'role' => 'user',
            ],
        );

        $categories = collect([
            'Community',
            'Events',
            'Emergency',
            'Maintenance',
            'Public Services',
        ])->map(fn (string $name) => Category::firstOrCreate([
            'category_name' => $name,
        ]));

        $admin->announcements()->firstOrCreate(
            ['title' => 'Welcome to the Community Announcement System'],
            [
                'content' => 'This platform keeps residents informed about events, alerts, and public updates.',
                'category_id' => $categories->firstWhere('category_name', 'Community')->id,
            ],
        );
    }
}
