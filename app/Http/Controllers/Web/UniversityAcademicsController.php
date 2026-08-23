<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\AcademicYear;
use App\Models\Course;
use App\Models\CourseRegistration;
use App\Models\Department;
use App\Models\Faculty;
use App\Models\SchoolLevel;
use App\Models\StudentCgpaRecord;
use App\Models\StudentProfile;
use App\Models\Term;
use App\Models\UniversityProgram;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Inertia\Response;

class UniversityAcademicsController extends Controller
{
    /**
     * Display the Tertiary & University Academic Management Hub.
     */
    public function index(Request $request): Response
    {
        $currentYear = AcademicYear::where('is_current', true)->first();
        $currentTerm = Term::where('is_current', true)->first();
        $tertiaryLevel = SchoolLevel::where('code', 'TERTIARY')->first();

        // 1. Faculties with Departments and Programs
        $faculties = Faculty::with(['departments.programs'])
            ->where('is_active', true)
            ->get();

        // 2. Course Catalog with filters
        $coursesQuery = Course::with(['department.faculty', 'program'])
            ->where('is_active', true);

        if ($request->filled('level')) {
            $coursesQuery->where('level', $request->integer('level'));
        }

        if ($request->filled('semester')) {
            $coursesQuery->where('semester', $request->integer('semester'));
        }

        if ($request->filled('department_id')) {
            $coursesQuery->where('department_id', $request->integer('department_id'));
        }

        if ($request->filled('search')) {
            $search = $request->string('search')->trim();
            $coursesQuery->where(function ($q) use ($search) {
                $q->where('course_code', 'ilike', "%{$search}%")
                    ->orWhere('title', 'ilike', "%{$search}%")
                    ->orWhere('lecturer_name', 'ilike', "%{$search}%");
            });
        }

        $courses = $coursesQuery->orderBy('level')->orderBy('course_code')->get();

        // 3. Demo Undergrad Student Context (Nana Kwesi Frimpong)
        $studentProfile = StudentProfile::with(['user', 'courseRegistrations.course', 'cgpaRecords'])
            ->where('admission_number', 'UG-2023-CS-0419')
            ->first() ?? StudentProfile::with(['user', 'courseRegistrations.course', 'cgpaRecords'])->first();

        $activeRegistrations = [];
        $cgpaRecord = null;

        if ($studentProfile) {
            $activeRegistrations = CourseRegistration::with('course.department')
                ->where('student_id', $studentProfile->id)
                ->where('academic_year_id', $currentYear?->id)
                ->where('term_id', $currentTerm?->id)
                ->get();

            $cgpaRecord = StudentCgpaRecord::where('student_id', $studentProfile->id)
                ->latest()
                ->first();
        }

        // Summary Stats
        $stats = [
            'total_faculties' => Faculty::count(),
            'total_departments' => Department::count(),
            'total_programs' => UniversityProgram::count(),
            'total_courses' => Course::count(),
            'total_undergrads' => StudentProfile::whereHas('user', fn ($q) => $q->where('school_level_id', $tertiaryLevel?->id))->count() ?: 1250,
            'current_semester' => 'Semester 1 (Level 300)',
            'max_credit_hours' => 21,
            'registered_credit_hours' => $activeRegistrations ? $activeRegistrations->sum(fn ($r) => $r->course?->credit_hours ?? 0) : 0,
        ];

        return Inertia::render('Tertiary/Index', [
            'faculties' => $faculties,
            'courses' => $courses,
            'studentProfile' => $studentProfile,
            'activeRegistrations' => $activeRegistrations,
            'cgpaRecord' => $cgpaRecord,
            'stats' => $stats,
            'filters' => $request->only(['level', 'semester', 'department_id', 'search']),
        ]);
    }

    /**
     * Add or Drop a course for semester registration.
     */
    public function toggleRegistration(Request $request): RedirectResponse
    {
        $validated = $request->validate([
            'course_id' => 'required|exists:courses,id',
            'student_id' => 'required|exists:student_profiles,id',
            'action' => 'required|in:register,drop',
        ]);

        $currentYear = AcademicYear::where('is_current', true)->first();
        $currentTerm = Term::where('is_current', true)->first();
        $course = Course::findOrFail($validated['course_id']);
        $student = StudentProfile::findOrFail($validated['student_id']);

        if ($validated['action'] === 'register') {
            // Check Credit Limit (Max 21 Credits)
            $currentCredits = CourseRegistration::where('student_id', $student->id)
                ->where('academic_year_id', $currentYear->id)
                ->where('term_id', $currentTerm->id)
                ->with('course')
                ->get()
                ->sum(fn ($r) => $r->course?->credit_hours ?? 0);

            if (($currentCredits + $course->credit_hours) > 21) {
                return redirect()->back()->withErrors([
                    'credit_limit' => "Cannot register {$course->course_code}. Exceeds maximum semester limit of 21 credit hours (Currently: {$currentCredits} Cr).",
                ]);
            }

            CourseRegistration::firstOrCreate(
                [
                    'student_id' => $student->id,
                    'course_id' => $course->id,
                    'academic_year_id' => $currentYear->id,
                    'term_id' => $currentTerm->id,
                ],
                [
                    'status' => 'registered',
                    'continuous_assessment_score' => null,
                    'exam_score' => null,
                    'total_score' => null,
                    'grade_point' => null,
                    'letter_grade' => null,
                ]
            );

            return redirect()->back()->with('success', "Course {$course->course_code} ({$course->credit_hours} Credits) registered successfully!");
        }

        // Drop Course
        CourseRegistration::where('student_id', $student->id)
            ->where('course_id', $course->id)
            ->where('academic_year_id', $currentYear->id)
            ->where('term_id', $currentTerm->id)
            ->delete();

        return redirect()->back()->with('success', "Course {$course->course_code} dropped from semester registration.");
    }
}
