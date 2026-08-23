<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\House;
use App\Models\SchoolLevel;
use App\Models\ShsProgram;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Inertia\Response;

class SettingsController extends Controller
{
    public function index(Request $request): Response
    {
        $schoolLevels = SchoolLevel::orderBy('display_order')->get();
        $programs = ShsProgram::with('subjects')->get();
        $houses = House::with('houseMaster')->get();

        $institution = [
            'name' => 'Mmeredane Estate JHS and Primary',
            'motto' => 'Knowledge, Integrity & Excellence',
            'email' => 'admin@mmeredane.edu.gh',
            'phone' => '+233 24 412 3456',
            'address' => 'Mmeredane Estate, Ghana',
            'levels_active' => ['Kindergarten & Primary (KG 1 - Basic 6)', 'Junior High School (JHS 1 - JHS 3)'],
            'grading_system' => 'BECE Stanine & GES Continuous Assessment (SBA)',
        ];

        return Inertia::render('Settings/Index', [
            'institution' => $institution,
            'schoolLevels' => $schoolLevels,
            'programs' => $programs,
            'houses' => $houses,
        ]);
    }
}
