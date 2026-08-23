<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\AcademicYear;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Inertia\Response;

class AcademicCycleController extends Controller
{
    public function index(Request $request): Response
    {
        $years = AcademicYear::with('terms')->orderByDesc('start_date')->get();

        return Inertia::render('AcademicCycles/Index', [
            'academicYears' => $years,
        ]);
    }
}
