<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\Exam;
use App\Models\SchoolLevel;
use App\Models\Term;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Inertia\Response;

class ExamController extends Controller
{
    public function index(Request $request): Response
    {
        $schoolLevels = SchoolLevel::where('is_active', true)->orderBy('display_order')->get();
        $currentTerm = Term::where('is_current', true)->first();

        $exams = Exam::with(['schoolLevel', 'records.subject', 'records.student.user'])
            ->get()
            ->map(function ($e) {
                return [
                    'id' => $e->id,
                    'name' => $e->name,
                    'level' => $e->schoolLevel?->code ?? 'SHS',
                    'start_date' => $e->start_date->format('M d, Y'),
                    'end_date' => $e->end_date->format('M d, Y'),
                    'records_count' => $e->records->count(),
                    'records' => $e->records->map(fn ($r) => [
                        'id' => $r->id,
                        'student' => $r->student?->user?->name ?? 'Student',
                        'subject' => $r->subject?->name ?? 'Subject',
                        'class_score' => (float) $r->class_score,
                        'exam_score' => (float) $r->exam_score,
                        'total_score' => (float) $r->total_score,
                        'grade' => $r->grade ?? 'A1',
                        'remarks' => $r->remarks ?? 'Pass',
                    ]),
                ];
            });

        return Inertia::render('Exams/Index', [
            'exams' => $exams,
            'schoolLevels' => $schoolLevels,
            'currentTerm' => $currentTerm,
        ]);
    }
}
