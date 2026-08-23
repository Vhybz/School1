<?php

use Database\Seeders\ComprehensiveAcademicSeeder;
use Database\Seeders\SchoolSeeder;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Inertia\Testing\AssertableInertia as Assert;

uses(RefreshDatabase::class);

beforeEach(function () {
    $this->seed(SchoolSeeder::class);
    $this->seed(ComprehensiveAcademicSeeder::class);
});

test('all 14 core school management modules render successfully with inertia', function (string $route, string $component) {
    $response = $this->get(route($route));

    $response->assertOk();
    $response->assertInertia(fn (Assert $page) => $page->component($component));
})->with([
    ['home', 'Dashboard/Index'],
    ['dashboard', 'Dashboard/Index'],
    ['students.index', 'Students/Index'],
    ['teachers.index', 'Teachers/Index'],
    ['parents.index', 'Parents/Index'],
    ['classes.index', 'Classes/Index'],
    ['subjects.index', 'Subjects/Index'],
    ['timetable.index', 'Timetable/Index'],
    ['attendance.index', 'Attendance/Index'],
    ['exams.index', 'Exams/Index'],
    ['report-cards.index', 'ReportCards/Index'],
    ['fees.index', 'Fees/Index'],
    ['announcements.index', 'Announcements/Index'],
    ['academic-years.index', 'AcademicCycles/Index'],
    ['reports.index', 'Reports/Index'],
    ['settings.index', 'Settings/Index'],
]);
