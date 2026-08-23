<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\SchoolClass;
use App\Models\Section;
use App\Models\TimetableSlot;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Inertia\Response;

class TimetableController extends Controller
{
    public function index(Request $request): Response
    {
        $classes = SchoolClass::with('sections')->get();
        $selectedSection = Section::where('name', 'Stream A')->first();

        $slots = TimetableSlot::with(['subject', 'teacher'])
            ->get()
            ->map(function ($s) {
                return [
                    'id' => $s->id,
                    'day' => $s->day_of_week, // 1 = Mon, 5 = Fri
                    'start_time' => $s->start_time,
                    'end_time' => $s->end_time,
                    'subject' => $s->subject?->name ?? 'Subject',
                    'subject_code' => $s->subject?->code ?? '-',
                    'teacher' => $s->teacher?->name ?? 'Faculty',
                    'room' => $s->room_number ?? 'Room 101',
                ];
            });

        return Inertia::render('Timetable/Index', [
            'classes' => $classes,
            'slots' => $slots,
            'currentSection' => $selectedSection,
        ]);
    }
}
