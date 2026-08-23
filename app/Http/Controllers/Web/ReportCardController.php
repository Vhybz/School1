<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\AcademicYear;
use App\Models\ReportCard;
use App\Models\SchoolLevel;
use App\Models\Term;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Inertia\Response;

class ReportCardController extends Controller
{
    public function index(Request $request): Response
    {
        $schoolLevels = SchoolLevel::where('is_active', true)->orderBy('display_order')->get();
        $academicYear = AcademicYear::where('is_current', true)->first();
        $currentTerm = Term::where('is_current', true)->first();

        $reportCards = ReportCard::with([
            'student.user',
            'student.latestEnrollment.section.schoolClass.schoolLevel',
            'student.shsDetail.program',
            'student.shsDetail.house',
            'term',
        ])
            ->get()
            ->map(function ($rc) {
                $student = $rc->student;
                $level = $student->latestEnrollment?->section?->schoolClass?->schoolLevel?->code ?? 'SHS';

                return [
                    'id' => $rc->id,
                    'student_name' => $student->user->name,
                    'admission_no' => $student->admission_number,
                    'level' => $level,
                    'class_name' => $student->latestEnrollment?->section?->schoolClass?->name ?? 'SHS 2',
                    'program' => $student->shsDetail?->program?->name ?? null,
                    'house' => $student->shsDetail?->house?->name ?? 'Aggrey House',
                    'total_marks' => (float) $rc->total_marks,
                    'average_score' => (float) $rc->average_score,
                    'gpa_score' => (float) $rc->gpa_score,
                    'position' => $rc->position ?? '3rd of 35',
                    'attendance_percentage' => (float) $rc->attendance_percentage,
                    'teacher_remarks' => $rc->teacher_remarks,
                    'principal_remarks' => $rc->principal_remarks,
                    'status' => $rc->status,
                    'subjects' => [
                        ['name' => 'Core Mathematics', 'class_score' => 28, 'exam_score' => 58, 'total' => 86, 'grade' => 'A1', 'remarks' => 'Excellent'],
                        ['name' => 'Physics', 'class_score' => 27, 'exam_score' => 54, 'total' => 81, 'grade' => 'A1', 'remarks' => 'Superb'],
                        ['name' => 'Chemistry', 'class_score' => 25, 'exam_score' => 50, 'total' => 75, 'grade' => 'B2', 'remarks' => 'Very Good'],
                        ['name' => 'Elective Mathematics', 'class_score' => 26, 'exam_score' => 52, 'total' => 78, 'grade' => 'B2', 'remarks' => 'Strong'],
                        ['name' => 'English Language', 'class_score' => 24, 'exam_score' => 48, 'total' => 72, 'grade' => 'B3', 'remarks' => 'Good'],
                        ['name' => 'Social Studies', 'class_score' => 28, 'exam_score' => 60, 'total' => 88, 'grade' => 'A1', 'remarks' => 'Distinction'],
                    ],
                    'traits' => [
                        'Conduct' => 'Exemplary',
                        'Punctuality' => 'Very Good',
                        'Neatness' => 'Impeccable',
                        'Attitude to Work' => 'Enthusiastic & Diligent',
                    ],
                ];
            });

        return Inertia::render('ReportCards/Index', [
            'reportCards' => $reportCards,
            'schoolLevels' => $schoolLevels,
            'academicYear' => $academicYear,
            'currentTerm' => $currentTerm,
        ]);
    }
}
