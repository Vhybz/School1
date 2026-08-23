<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\AcademicYear;
use App\Models\SchoolLevel;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Inertia\Response;

class DashboardController extends Controller
{
    /**
     * Display the main enterprise school management dashboard.
     */
    public function index(Request $request): Response
    {
        $currentYear = AcademicYear::with(['terms' => fn ($query) => $query->orderBy('term_number')])
            ->where('is_current', true)
            ->first();

        $schoolLevels = SchoolLevel::where('is_active', true)
            ->orderBy('display_order')
            ->get();

        // Sample aggregated metrics structured by level (Primary, JHS, SHS)
        $metrics = [
            'total_students' => 1248,
            'students_growth' => '+4.8%',
            'primary_students' => 450,
            'jhs_students' => 380,
            'shs_students' => 418,
            'total_teachers' => 64,
            'attendance_rate_today' => 96.4,
            'attendance_delta' => '+1.2%',
            'fee_collection_rate' => 84.5,
            'fee_collected_formatted' => 'GH₵142,850',
            'fee_pending_formatted' => 'GH₵26,150',
            'active_classes_count' => 36,
            'average_gpa' => '3.62',
            'gpa_growth' => '+0.18',
            'distinction_rate' => '42.8%',
        ];

        // Weekly attendance trends data
        $attendanceTrends = [
            'labels' => ['Mon', 'Tue', 'Wed', 'Thu', 'Fri'],
            'primary' => [98, 97, 96, 99, 95],
            'jhs' => [95, 96, 94, 97, 93],
            'shs' => [96, 98, 97, 95, 97],
            'overall' => [96.3, 97.0, 95.7, 97.0, 95.0],
        ];

        // Academic performance & term progression trends
        $academicTrends = [
            'terms' => ['Term 1 (Sep)', 'Term 1 Mid', 'Term 1 Finals', 'Term 2 (Jan)', 'Term 2 Mid', 'Term 2 (Current)'],
            'primary_gpa' => [3.45, 3.52, 3.60, 3.65, 3.72, 3.78],
            'jhs_gpa' => [3.20, 3.28, 3.42, 3.48, 3.55, 3.60],
            'shs_gpa' => [3.15, 3.24, 3.38, 3.45, 3.50, 3.58],
            'pass_rates' => [88.5, 90.2, 92.8, 94.0, 95.6, 97.2],
        ];

        // Total Demographics & Program distribution data
        $distributionData = [
            'levels' => [
                ['name' => 'Primary School (KG - Basic 6)', 'count' => 450, 'pct' => 36.1, 'color' => 'bg-emerald-500', 'text_color' => 'text-emerald-600'],
                ['name' => 'Senior High School (SHS 1 - 3)', 'count' => 418, 'pct' => 33.5, 'color' => 'bg-purple-500', 'text_color' => 'text-purple-600'],
                ['name' => 'Junior High School (JHS 1 - 3)', 'count' => 380, 'pct' => 30.4, 'color' => 'bg-indigo-500', 'text_color' => 'text-indigo-600'],
            ],
            'residency' => [
                'day' => ['count' => 848, 'pct' => 67.9],
                'boarding' => ['count' => 400, 'pct' => 32.1],
            ],
            'gender' => [
                'female' => ['count' => 649, 'pct' => 52.0],
                'male' => ['count' => 599, 'pct' => 48.0],
            ],
            'shs_programs' => [
                ['name' => 'General Science', 'students' => 158, 'pct' => 37.8, 'color' => 'bg-blue-500'],
                ['name' => 'Business Accounting', 'students' => 117, 'pct' => 28.0, 'color' => 'bg-emerald-500'],
                ['name' => 'General Arts', 'students' => 92, 'pct' => 22.0, 'color' => 'bg-purple-500'],
                ['name' => 'Visual Arts & Design', 'students' => 51, 'pct' => 12.2, 'color' => 'bg-amber-500'],
            ],
        ];

        // Live recent activities
        $recentActivities = [
            [
                'id' => 1,
                'user' => 'Emmanuel Osei (Teacher)',
                'avatar' => 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150&auto=format&fit=crop&q=80',
                'action' => 'Submitted Term 2 Mid-term marks for SHS 2 General Science (Physics).',
                'time' => '12 mins ago',
                'type' => 'grade',
                'level' => 'SHS',
            ],
            [
                'id' => 2,
                'user' => 'Patricia Mensah (Bursar)',
                'avatar' => 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=150&auto=format&fit=crop&q=80',
                'action' => 'Verified tuition fee payment of GH₵450 for Kofi Annan Jr. (SHS 3 Business).',
                'time' => '35 mins ago',
                'type' => 'payment',
                'level' => 'SHS',
            ],
            [
                'id' => 3,
                'user' => 'Abena Osei (Class Teacher)',
                'avatar' => 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=150&auto=format&fit=crop&q=80',
                'action' => 'Marked 100% daily roll call for Primary 4-B.',
                'time' => '1 hour ago',
                'type' => 'attendance',
                'level' => 'PRIMARY',
            ],
            [
                'id' => 4,
                'user' => 'Dr. Michael Sterling (Admin)',
                'avatar' => 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150&auto=format&fit=crop&q=80',
                'action' => 'Published 2026 BECE Mock Examination Timetable for JHS 3 candidates.',
                'time' => '3 hours ago',
                'type' => 'exam',
                'level' => 'JHS',
            ],
        ];

        // Level-specific program & class breakdown
        $levelBreakdown = [
            'PRIMARY' => [
                'name' => 'Kindergarten & Primary',
                'classes' => 'KG 1 to Basic 6 (14 Classrooms)',
                'students' => 450,
                'teachers' => 18,
                'attendance_today' => 97.2,
                'fee_collected_pct' => 88.0,
                'badge_variant' => 'emerald',
            ],
            'JHS' => [
                'name' => 'Junior High School',
                'classes' => 'JHS 1 to JHS 3 (9 Classrooms)',
                'students' => 380,
                'teachers' => 16,
                'attendance_today' => 95.8,
                'fee_collected_pct' => 82.5,
                'badge_variant' => 'indigo',
            ],
            'SHS' => [
                'name' => 'Senior High School',
                'classes' => 'SHS 1 to SHS 3 (13 Streams: Science, Business, Arts)',
                'students' => 418,
                'teachers' => 30,
                'attendance_today' => 96.5,
                'fee_collected_pct' => 84.0,
                'badge_variant' => 'purple',
            ],
        ];

        return Inertia::render('Dashboard/Index', [
            'currentYear' => $currentYear,
            'schoolLevels' => $schoolLevels,
            'metrics' => $metrics,
            'attendanceTrends' => $attendanceTrends,
            'academicTrends' => $academicTrends,
            'distributionData' => $distributionData,
            'recentActivities' => $recentActivities,
            'levelBreakdown' => $levelBreakdown,
        ]);
    }
}
