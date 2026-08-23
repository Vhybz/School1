<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\SchoolLevel;
use App\Models\User;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Inertia\Response;

class TeacherController extends Controller
{
    public function index(Request $request): Response
    {
        $schoolLevels = SchoolLevel::where('is_active', true)->orderBy('display_order')->get();

        $teachers = User::where('role', 'teacher')
            ->with(['schoolLevel'])
            ->get()
            ->map(function ($u) {
                return [
                    'id' => $u->id,
                    'name' => $u->name,
                    'email' => $u->email,
                    'phone' => $u->phone ?? '+233 24 100 0004',
                    'avatar' => $u->avatar_url ?? 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150&auto=format&fit=crop&q=80',
                    'employee_code' => 'TCH-'.str_pad($u->id, 3, '0', STR_PAD_LEFT),
                    'designation' => 'Senior Subject Specialist',
                    'specialization' => 'Physics, Science & Maths',
                    'level' => $u->schoolLevel?->code ?? 'SHS',
                    'assigned_classes' => ['SHS 2 Science', 'SHS 3 Science', 'JHS 3-A'],
                    'weekly_periods' => 18,
                    'status' => 'active',
                ];
            });

        return Inertia::render('Teachers/Index', [
            'teachers' => $teachers,
            'schoolLevels' => $schoolLevels,
        ]);
    }
}
