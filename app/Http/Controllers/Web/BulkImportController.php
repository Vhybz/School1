<?php

namespace App\Http\Controllers\Web;

use App\Enums\UserRole;
use App\Http\Controllers\Controller;
use App\Models\AcademicYear;
use App\Models\Enrollment;
use App\Models\SchoolClass;
use App\Models\SchoolLevel;
use App\Models\Section;
use App\Models\StudentProfile;
use App\Models\TeacherProfile;
use App\Models\User;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Inertia\Inertia;
use Inertia\Response;
use Symfony\Component\HttpFoundation\StreamedResponse;

class BulkImportController extends Controller
{
    /**
     * Display the Bulk CSV/Excel Importer page.
     */
    public function index(Request $request): Response
    {
        $schoolLevels = SchoolLevel::where('is_active', true)->orderBy('display_order')->get();
        $classes = SchoolClass::with('sections')->get();

        return Inertia::render('BulkImport/Index', [
            'schoolLevels' => $schoolLevels,
            'classes' => $classes,
            'stats' => [
                'total_students' => StudentProfile::count(),
                'total_teachers' => TeacherProfile::count(),
            ],
        ]);
    }

    /**
     * Process bulk student batch enrollment from parsed CSV/JSON rows.
     */
    public function importStudents(Request $request): RedirectResponse
    {
        $validated = $request->validate([
            'students' => 'required|array|min:1',
            'students.*.name' => 'required|string|max:100',
            'students.*.gender' => 'required|string|in:male,female,other',
            'students.*.admission_number' => 'required|string|max:40',
            'students.*.class_code' => 'nullable|string|max:20',
            'students.*.parent_phone' => 'nullable|string|max:30',
            'students.*.parent_name' => 'nullable|string|max:80',
        ]);

        $defaultPassword = Hash::make('password123');
        $academicYear = AcademicYear::where('is_current', true)->first() ?? AcademicYear::first();
        $defaultSection = Section::first();

        $importedCount = 0;

        DB::transaction(function () use ($validated, $defaultPassword, $academicYear, $defaultSection, &$importedCount) {
            foreach ($validated['students'] as $row) {
                $email = strtolower(str_replace(' ', '.', trim($row['name'])).'.'.rand(100, 999).'@mmeredane.edu.gh');

                $user = User::create([
                    'name' => $row['name'],
                    'email' => $email,
                    'password' => $defaultPassword,
                    'role' => UserRole::Student,
                    'status' => 'active',
                    'avatar_url' => 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=150&auto=format&fit=crop&q=80',
                ]);

                $profile = StudentProfile::create([
                    'user_id' => $user->id,
                    'admission_number' => $row['admission_number'],
                    'gender' => $row['gender'],
                    'date_of_birth' => '2012-05-15',
                    'emergency_contact' => $row['parent_phone'] ?? '+233 24 000 0000',
                    'address' => 'Mmeredane Estate, Kumasi',
                ]);

                // Find matching section by class_code or fallback
                $section = null;
                if (! empty($row['class_code'])) {
                    $class = SchoolClass::where('code', strtoupper($row['class_code']))->first();
                    $section = $class?->sections()->first();
                }
                $section = $section ?? $defaultSection;

                if ($section && $academicYear) {
                    Enrollment::create([
                        'student_id' => $profile->id,
                        'section_id' => $section->id,
                        'academic_year_id' => $academicYear->id,
                        'roll_number' => 'R-'.rand(10, 99),
                        'status' => 'active',
                    ]);
                }

                $importedCount++;
            }
        });

        return redirect()->back()->with('success', "Successfully imported and enrolled {$importedCount} students into the school database!");
    }

    /**
     * Process bulk teacher & faculty batch onboarding.
     */
    public function importTeachers(Request $request): RedirectResponse
    {
        $validated = $request->validate([
            'teachers' => 'required|array|min:1',
            'teachers.*.name' => 'required|string|max:100',
            'teachers.*.email' => 'required|string|email|max:120',
            'teachers.*.employee_code' => 'required|string|max:40',
            'teachers.*.designation' => 'required|string|max:100',
            'teachers.*.specialization' => 'nullable|string|max:100',
            'teachers.*.phone' => 'nullable|string|max:30',
        ]);

        $defaultPassword = Hash::make('password123');
        $importedCount = 0;

        DB::transaction(function () use ($validated, $defaultPassword, &$importedCount) {
            foreach ($validated['teachers'] as $row) {
                $user = User::create([
                    'name' => $row['name'],
                    'email' => strtolower($row['email']),
                    'password' => $defaultPassword,
                    'role' => UserRole::Teacher,
                    'status' => 'active',
                    'phone' => $row['phone'] ?? null,
                    'avatar_url' => 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150&auto=format&fit=crop&q=80',
                ]);

                TeacherProfile::create([
                    'user_id' => $user->id,
                    'employee_code' => $row['employee_code'],
                    'designation' => $row['designation'],
                    'qualification' => 'B.Ed Education / Specialist Degree',
                    'specialization' => $row['specialization'] ?? 'General Education',
                    'joining_date' => now()->toDateString(),
                ]);

                $importedCount++;
            }
        });

        return redirect()->back()->with('success', "Successfully registered and provisioned {$importedCount} teachers & faculty members!");
    }

    /**
     * Download sample CSV templates for students or teachers.
     */
    public function downloadTemplate(string $type): StreamedResponse
    {
        $headers = [
            'Content-Type' => 'text/csv',
            'Content-Disposition' => 'attachment; filename="'.($type === 'teachers' ? 'teachers_template.csv' : 'students_template.csv').'"',
        ];

        $callback = function () use ($type) {
            $handle = fopen('php://output', 'w');

            if ($type === 'teachers') {
                fputcsv($handle, ['Full Name', 'Email Address', 'Employee Code', 'Designation', 'Specialization', 'Phone Number']);
                fputcsv($handle, ['Kwabena Antwi', 'k.antwi@mmeredane.edu.gh', 'TCH-2026-042', 'Senior Mathematics Master', 'Elective & Core Mathematics', '+233 24 555 1010']);
                fputcsv($handle, ['Abena Osei', 'a.osei@mmeredane.edu.gh', 'TCH-2026-043', 'Primary Head Teacher', 'Early Childhood & Literacy', '+233 24 555 1020']);
            } else {
                fputcsv($handle, ['Full Name', 'Gender (male/female)', 'Admission Number', 'Class Code', 'Parent Name', 'Parent Phone']);
                fputcsv($handle, ['Samuel Mensah', 'male', 'STU-2026-0901', 'P4', 'Francis Mensah', '+233 24 777 8899']);
                fputcsv($handle, ['Eunice Asante', 'female', 'STU-2026-0902', 'JHS2', 'Mary Asante', '+233 27 123 4567']);
                fputcsv($handle, ['Kwame Darko', 'male', 'STU-2026-0903', 'SHS1', 'Dr. Darko', '+233 20 999 0000']);
            }

            fclose($handle);
        };

        return response()->stream($callback, 200, $headers);
    }
}
