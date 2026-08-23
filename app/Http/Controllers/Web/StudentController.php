<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\SchoolClass;
use App\Models\SchoolLevel;
use App\Models\ShsProgram;
use App\Models\StudentProfile;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Inertia\Response;

class StudentController extends Controller
{
    public function index(Request $request): Response
    {
        $schoolLevels = SchoolLevel::where('is_active', true)->orderBy('display_order')->get();
        $classes = SchoolClass::with('sections')->get();
        $programs = ShsProgram::all();

        $students = StudentProfile::with([
            'user',
            'shsDetail.program',
            'shsDetail.house',
            'latestEnrollment.section.schoolClass.schoolLevel',
        ])
            ->get()
            ->map(function ($s) {
                $enrollment = $s->latestEnrollment;
                $level = $enrollment?->section?->schoolClass?->schoolLevel?->code ?? 'PRIMARY';

                return [
                    'id' => $s->id,
                    'name' => $s->user->name,
                    'email' => $s->user->email,
                    'avatar' => $s->user->avatar_url ?? 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150&auto=format&fit=crop&q=80',
                    'admission_number' => $s->admission_number,
                    'gender' => ucfirst($s->gender),
                    'level' => $level,
                    'class_name' => $enrollment?->section?->schoolClass?->name ?? 'Unassigned',
                    'section_name' => $enrollment?->section?->name ?? 'A',
                    'roll_number' => $enrollment?->roll_number ?? '-',
                    'program' => $s->shsDetail?->program?->name ?? null,
                    'residency' => $s->shsDetail?->residency_type ?? 'DAY',
                    'house' => $s->shsDetail?->house?->name ?? null,
                    'emergency_contact' => $s->emergency_contact ?? '+233 24 100 0000',
                    'status' => $enrollment?->status ?? 'active',
                ];
            });

        return Inertia::render('Students/Index', [
            'students' => $students,
            'schoolLevels' => $schoolLevels,
            'classes' => $classes,
            'programs' => $programs,
        ]);
    }
}
