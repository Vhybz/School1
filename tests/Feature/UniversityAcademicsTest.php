<?php

use App\Models\Course;
use App\Models\StudentProfile;
use App\Services\GpaCalculationService;
use Database\Seeders\ComprehensiveAcademicSeeder;
use Database\Seeders\SchoolSeeder;
use Database\Seeders\TenantSeeder;
use Inertia\Testing\AssertableInertia as Assert;

beforeEach(function () {
    (new SchoolSeeder)->run();
    (new ComprehensiveAcademicSeeder)->run();
    (new TenantSeeder)->run();
});

test('tertiary academics page renders successfully with faculties, courses, and stats', function () {
    $response = $this->get('/tertiary');

    $response->assertStatus(200);
    $response->assertInertia(fn (Assert $page) => $page
        ->component('Tertiary/Index')
        ->has('faculties')
        ->has('courses')
        ->has('stats')
        ->has('activeRegistrations')
    );
});

test('gpa calculation service accurately computes 4.0 grade points and honours', function () {
    $aGrade = GpaCalculationService::calculateGradePoint(85.0);
    expect($aGrade['letter_grade'])->toBe('A');
    expect($aGrade['grade_point'])->toBe(4.00);

    $bPlusGrade = GpaCalculationService::calculateGradePoint(76.0);
    expect($bPlusGrade['letter_grade'])->toBe('B+');
    expect($bPlusGrade['grade_point'])->toBe(3.50);

    $firstClass = GpaCalculationService::determineClassHonours(3.84);
    expect($firstClass)->toBe('First Class Honours');

    $secondUpper = GpaCalculationService::determineClassHonours(3.25);
    expect($secondUpper)->toBe('Second Class Honours (Upper Division)');
});

test('students can register and drop semester credit-hour courses', function () {
    $student = StudentProfile::first();
    $course = Course::where('course_code', 'CSCD 101')->first();

    // 1. Register Course
    $response = $this->post('/tertiary/registration', [
        'student_id' => $student->id,
        'course_id' => $course->id,
        'action' => 'register',
    ]);

    $response->assertRedirect();
    $this->assertDatabaseHas('course_registrations', [
        'student_id' => $student->id,
        'course_id' => $course->id,
    ]);

    // 2. Drop Course
    $dropResponse = $this->post('/tertiary/registration', [
        'student_id' => $student->id,
        'course_id' => $course->id,
        'action' => 'drop',
    ]);

    $dropResponse->assertRedirect();
    $this->assertDatabaseMissing('course_registrations', [
        'student_id' => $student->id,
        'course_id' => $course->id,
    ]);
});
