<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\SchoolClass;
use App\Models\SchoolLevel;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Inertia\Response;

class ClassController extends Controller
{
    public function index(Request $request): Response
    {
        $schoolLevels = SchoolLevel::where('is_active', true)->orderBy('display_order')->get();

        $classes = SchoolClass::with(['schoolLevel', 'sections.classTeacher', 'sections.enrollments'])
            ->orderBy('numeric_level')
            ->get()
            ->map(function ($c) {
                return [
                    'id' => $c->id,
                    'name' => $c->name,
                    'code' => $c->code,
                    'level' => $c->schoolLevel->code,
                    'level_name' => $c->schoolLevel->name,
                    'sections_count' => $c->sections->count(),
                    'total_students' => $c->sections->sum(fn ($s) => $s->enrollments->count()),
                    'sections' => $c->sections->map(fn ($s) => [
                        'id' => $s->id,
                        'name' => $s->name,
                        'capacity' => $s->capacity,
                        'enrolled' => $s->enrollments->count(),
                        'room' => $s->room_number ?? 'TBD',
                        'teacher' => $s->classTeacher?->name ?? 'Unassigned',
                    ]),
                ];
            });

        return Inertia::render('Classes/Index', [
            'classes' => $classes,
            'schoolLevels' => $schoolLevels,
        ]);
    }
}
