<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\AcademicYear;
use App\Models\SchoolLevel;
use App\Models\StudentProfile;
use App\Models\Term;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Inertia\Response;

class AttendanceController extends Controller
{
    public function index(Request $request): Response
    {
        $schoolLevels = SchoolLevel::where('is_active', true)->orderBy('display_order')->get();
        $academicYear = AcademicYear::where('is_current', true)->first();
        $currentTerm = Term::where('is_current', true)->first();

        $students = StudentProfile::with(['user', 'latestEnrollment.section.schoolClass.schoolLevel'])
            ->get()
            ->map(function ($s) {
                return [
                    'id' => $s->id,
                    'name' => $s->user->name,
                    'admission_no' => $s->admission_number,
                    'avatar' => $s->user->avatar_url ?? 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150&auto=format&fit=crop&q=80',
                    'class_name' => $s->latestEnrollment?->section?->schoolClass?->name ?? 'SHS 2',
                    'level' => $s->latestEnrollment?->section?->schoolClass?->schoolLevel?->code ?? 'SHS',
                    'status' => 'present', // default
                    'monthly_rate' => 97.5,
                ];
            });

        return Inertia::render('Attendance/Index', [
            'students' => $students,
            'schoolLevels' => $schoolLevels,
            'currentDate' => now()->format('Y-m-d'),
            'currentTerm' => $currentTerm,
        ]);
    }
}
