<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\SchoolLevel;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Inertia\Response;

class AnalyticsController extends Controller
{
    public function index(Request $request): Response
    {
        $schoolLevels = SchoolLevel::where('is_active', true)->orderBy('display_order')->get();

        $stats = [
            'total_students' => 1248,
            'avg_attendance' => 96.4,
            'total_revenue' => 142850,
            'outstanding_debt' => 26150,
            'pass_rate' => 94.2,
        ];

        return Inertia::render('Reports/Index', [
            'schoolLevels' => $schoolLevels,
            'stats' => $stats,
        ]);
    }
}
