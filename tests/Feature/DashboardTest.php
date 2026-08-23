<?php

use Database\Seeders\SchoolSeeder;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Inertia\Testing\AssertableInertia as Assert;

uses(RefreshDatabase::class);

beforeEach(function () {
    $this->seed(SchoolSeeder::class);
});

test('dashboard page renders with multi-level school structure and telemetry', function () {
    $response = $this->get(route('dashboard'));

    $response->assertOk();
    $response->assertInertia(fn (Assert $page) => $page
        ->component('Dashboard/Index')
        ->has('currentYear')
        ->has('schoolLevels', 4)
        ->has('metrics')
        ->has('attendanceTrends')
        ->has('levelBreakdown')
        ->where('schoolLevels.0.code', 'PRIMARY')
        ->where('schoolLevels.1.code', 'JHS')
        ->where('schoolLevels.2.code', 'SHS')
        ->where('schoolLevels.3.code', 'TERTIARY')
    );
});
