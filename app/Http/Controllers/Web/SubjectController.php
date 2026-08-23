<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\SchoolLevel;
use App\Models\Subject;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Inertia\Response;

class SubjectController extends Controller
{
    public function index(Request $request): Response
    {
        $schoolLevels = SchoolLevel::where('is_active', true)->orderBy('display_order')->get();

        $subjects = Subject::with('schoolLevel')
            ->orderBy('code')
            ->get()
            ->map(function ($s) {
                return [
                    'id' => $s->id,
                    'name' => $s->name,
                    'code' => $s->code,
                    'type' => $s->type,
                    'credit_units' => $s->credit_units,
                    'level' => $s->schoolLevel?->code ?? 'ALL',
                    'level_name' => $s->schoolLevel?->name ?? 'General',
                ];
            });

        return Inertia::render('Subjects/Index', [
            'subjects' => $subjects,
            'schoolLevels' => $schoolLevels,
        ]);
    }
}
