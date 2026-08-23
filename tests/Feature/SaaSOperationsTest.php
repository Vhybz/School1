<?php

use App\Models\TenantPlan;
use Database\Seeders\TenantSeeder;
use Inertia\Testing\AssertableInertia as Assert;

beforeEach(function () {
    (new TenantSeeder)->run();
});

test('saas master dashboard renders successfully with metrics and tenants', function () {
    $response = $this->get('/saas/dashboard');

    $response->assertStatus(200);
    $response->assertInertia(fn (Assert $page) => $page
        ->component('SaaS/Dashboard')
        ->has('metrics')
        ->has('tenants')
        ->has('plans')
        ->has('recentTransactions')
    );
});

test('public school registration wizard renders with saas pricing plans', function () {
    $response = $this->get('/register-school');

    $response->assertStatus(200);
    $response->assertInertia(fn (Assert $page) => $page
        ->component('SaaS/RegisterSchool')
        ->has('plans')
    );
});

test('saas master admin can provision a new tenant school workspace', function () {
    $plan = TenantPlan::first();

    $response = $this->post('/saas/tenants', [
        'name' => 'Legacy Christian Academy',
        'slug' => 'legacy-christian-'.uniqid(),
        'plan_id' => $plan->id,
        'contact_email' => 'admin@legacychristian.edu.gh',
        'contact_phone' => '+233 24 555 1234',
        'student_count' => 320,
        'address' => 'East Legon, Accra',
    ]);

    $response->assertRedirect();
    $this->assertDatabaseHas('tenants', [
        'name' => 'Legacy Christian Academy',
        'contact_email' => 'admin@legacychristian.edu.gh',
    ]);
});

test('school owner can register for a 1 full academic term free trial on cliff schools', function () {
    $uniqueSlug = 'golden-sun-'.uniqid();
    $uniqueEmail = 'principal@'.$uniqueSlug.'.edu.gh';

    $response = $this->post('/register-school', [
        'school_name' => 'Golden Sun Academy',
        'slug' => $uniqueSlug,
        'plan_code' => 'growth',
        'headmaster_name' => 'Rev. Dr. Samuel Quaye',
        'email' => $uniqueEmail,
        'phone' => '+233 24 777 8899',
        'password' => 'password123',
        'password_confirmation' => 'password123',
        'levels' => ['PRIMARY', 'JHS'],
        'estimated_students' => 500,
    ]);

    $response->assertRedirect(route('dashboard'));
    $this->assertDatabaseHas('tenants', [
        'name' => 'Golden Sun Academy',
        'slug' => $uniqueSlug,
        'status' => 'trial',
    ]);
    $this->assertDatabaseHas('users', [
        'email' => $uniqueEmail,
    ]);
});
