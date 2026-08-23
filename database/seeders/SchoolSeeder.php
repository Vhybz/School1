<?php

namespace Database\Seeders;

use App\Enums\UserRole;
use App\Models\AcademicYear;
use App\Models\SchoolLevel;
use App\Models\Term;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class SchoolSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // 1. School Levels (Primary, JHS, SHS)
        $primary = SchoolLevel::firstOrCreate(
            ['code' => 'PRIMARY'],
            [
                'name' => 'Kindergarten & Primary (KG - Basic 6)',
                'description' => 'Early childhood foundation and basic primary education (Classes 1-6).',
                'has_programs' => false,
                'has_boarding' => false,
                'has_behavioral_traits' => true,
                'display_order' => 1,
                'is_active' => true,
            ]
        );

        $jhs = SchoolLevel::firstOrCreate(
            ['code' => 'JHS'],
            [
                'name' => 'Junior High School (JHS 1 - 3)',
                'description' => 'Junior secondary education preparing students for national basic certification.',
                'has_programs' => false,
                'has_boarding' => false,
                'has_behavioral_traits' => true,
                'display_order' => 2,
                'is_active' => true,
            ]
        );

        $shs = SchoolLevel::firstOrCreate(
            ['code' => 'SHS'],
            [
                'name' => 'Senior High School (SHS 1 - 3)',
                'description' => 'Senior secondary education with specialized program tracks (Science, Business, Arts, etc.).',
                'has_programs' => true,
                'has_boarding' => true,
                'has_behavioral_traits' => false,
                'display_order' => 3,
                'is_active' => true,
            ]
        );

        $university = SchoolLevel::firstOrCreate(
            ['code' => 'TERTIARY'],
            [
                'name' => 'University & Tertiary (Undergrad & Postgrad)',
                'description' => 'Higher education institution with Faculties, Departments, Degree Programs, and Semester Credit-Hour Registrations.',
                'has_programs' => true,
                'has_boarding' => true,
                'has_behavioral_traits' => false,
                'display_order' => 4,
                'is_active' => true,
            ]
        );

        // 2. Academic Year & Terms
        $academicYear = AcademicYear::firstOrCreate(
            ['code' => 'AY-2025-2026'],
            [
                'name' => '2025/2026 Academic Year',
                'start_date' => '2025-09-01',
                'end_date' => '2026-07-20',
                'is_current' => true,
            ]
        );

        Term::firstOrCreate(
            ['academic_year_id' => $academicYear->id, 'term_number' => 1],
            [
                'name' => 'First Term',
                'start_date' => '2025-09-01',
                'end_date' => '2025-12-15',
                'is_current' => false,
            ]
        );

        Term::firstOrCreate(
            ['academic_year_id' => $academicYear->id, 'term_number' => 2],
            [
                'name' => 'Second Term (Active)',
                'start_date' => '2026-01-08',
                'end_date' => '2026-04-10',
                'is_current' => true,
            ]
        );

        Term::firstOrCreate(
            ['academic_year_id' => $academicYear->id, 'term_number' => 3],
            [
                'name' => 'Third Term',
                'start_date' => '2026-05-04',
                'end_date' => '2026-07-20',
                'is_current' => false,
            ]
        );

        // 3. Demo Users for all roles
        $password = Hash::make('password');

        $users = [
            [
                'name' => 'Dr. Michael Sterling',
                'email' => 'superadmin@mmeredane.edu.gh',
                'role' => UserRole::SuperAdmin,
                'phone' => '+233 24 100 0001',
                'avatar_url' => 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150&auto=format&fit=crop&q=80',
                'school_level_id' => null,
            ],
            [
                'name' => 'Sarah Jenkins',
                'email' => 'admin@mmeredane.edu.gh',
                'role' => UserRole::Admin,
                'phone' => '+233 24 100 0002',
                'avatar_url' => 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150&auto=format&fit=crop&q=80',
                'school_level_id' => null,
            ],
            [
                'name' => 'Prof. Kwame Boateng',
                'email' => 'principal@mmeredane.edu.gh',
                'role' => UserRole::Principal,
                'phone' => '+233 24 100 0003',
                'avatar_url' => 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&auto=format&fit=crop&q=80',
                'school_level_id' => $shs->id,
            ],
            [
                'name' => 'Emmanuel Osei',
                'email' => 'teacher@mmeredane.edu.gh',
                'role' => UserRole::Teacher,
                'phone' => '+233 24 100 0004',
                'avatar_url' => 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150&auto=format&fit=crop&q=80',
                'school_level_id' => $shs->id,
            ],
            [
                'name' => 'Patricia Mensah',
                'email' => 'accountant@mmeredane.edu.gh',
                'role' => UserRole::Accountant,
                'phone' => '+233 24 100 0005',
                'avatar_url' => 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=150&auto=format&fit=crop&q=80',
                'school_level_id' => null,
            ],
            [
                'name' => 'David & Comfort Annan',
                'email' => 'parent@mmeredane.edu.gh',
                'role' => UserRole::Parent,
                'phone' => '+233 24 100 0006',
                'avatar_url' => 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=150&auto=format&fit=crop&q=80',
                'school_level_id' => null,
            ],
            [
                'name' => 'Kofi Annan Jr.',
                'email' => 'student@mmeredane.edu.gh',
                'role' => UserRole::Student,
                'phone' => '+233 24 100 0007',
                'avatar_url' => 'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=150&auto=format&fit=crop&q=80',
                'school_level_id' => $shs->id,
            ],
            [
                'name' => 'Prof. Kwame Mensah-Ababio',
                'email' => 'dean@cliff.edu.gh',
                'role' => UserRole::Principal,
                'phone' => '+233 24 100 0010',
                'avatar_url' => 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150&auto=format&fit=crop&q=80',
                'school_level_id' => $university->id,
            ],
            [
                'name' => 'Nana Kwesi Frimpong',
                'email' => 'undergrad@cliff.edu.gh',
                'role' => UserRole::Student,
                'phone' => '+233 24 100 0011',
                'avatar_url' => 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=150&auto=format&fit=crop&q=80',
                'school_level_id' => $university->id,
            ],
        ];

        foreach ($users as $userData) {
            User::updateOrCreate(
                ['email' => $userData['email']],
                [
                    'name' => $userData['name'],
                    'password' => $password,
                    'role' => $userData['role'],
                    'phone' => $userData['phone'],
                    'avatar_url' => $userData['avatar_url'],
                    'school_level_id' => $userData['school_level_id'],
                    'status' => 'active',
                    'email_verified_at' => now(),
                ]
            );
        }
    }
}
