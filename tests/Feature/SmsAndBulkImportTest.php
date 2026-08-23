<?php

use App\Models\FeeInvoice;
use App\Models\Payment;
use App\Models\StudentProfile;
use App\Models\TeacherProfile;
use Database\Seeders\ComprehensiveAcademicSeeder;
use Database\Seeders\SchoolSeeder;
use Database\Seeders\TenantSeeder;
use Inertia\Testing\AssertableInertia as Assert;

beforeEach(function () {
    (new SchoolSeeder)->run();
    (new ComprehensiveAcademicSeeder)->run();
    (new TenantSeeder)->run();
});

test('sms broadcast gateway page renders successfully with delivery logs', function () {
    $response = $this->get('/sms-broadcasts');

    $response->assertStatus(200);
    $response->assertInertia(fn (Assert $page) => $page
        ->component('SMS/Index')
        ->has('logs')
        ->has('metrics')
        ->has('schoolLevels')
    );
});

test('administrators can dispatch instant sms broadcast to parents', function () {
    $response = $this->post('/sms-broadcasts/send', [
        'recipient_group' => 'ALL_PARENTS',
        'message_type' => 'broadcast',
        'message' => 'Term 2 PTA General Assembly will convene this Saturday at 9:00 AM in the School Main Hall.',
    ]);

    $response->assertRedirect();
    $this->assertDatabaseHas('sms_broadcast_logs', [
        'sender_id' => 'MMEREDANE',
        'message_type' => 'broadcast',
        'status' => 'delivered',
    ]);
});

test('momo payment simulation completes payment and auto-dispatches sms receipt', function () {
    $invoice = FeeInvoice::first();
    $initialPaid = (float) $invoice->paid_amount;

    $response = $this->post('/fees/simulate-payment', [
        'fee_invoice_id' => $invoice->id,
        'network' => 'MTN',
        'phone_number' => '+233 24 100 0006',
        'payer_name' => 'David Annan',
        'amount' => 350.00,
    ]);

    $response->assertRedirect();

    // Check payment recorded
    $this->assertDatabaseHas('payments', [
        'fee_invoice_id' => $invoice->id,
        'amount' => 350.00,
        'payment_method' => 'momo_mtn',
        'status' => 'completed',
    ]);

    // Check invoice paid amount incremented
    $invoice->refresh();
    expect((float) $invoice->paid_amount)->toBe($initialPaid + 350.00);

    // Check SMS receipt logged
    $this->assertDatabaseHas('sms_broadcast_logs', [
        'phone_number' => '+233 24 100 0006',
        'message_type' => 'payment_receipt',
        'status' => 'delivered',
    ]);
});

test('bulk student importer page renders successfully', function () {
    $response = $this->get('/bulk-import');

    $response->assertStatus(200);
    $response->assertInertia(fn (Assert $page) => $page
        ->component('BulkImport/Index')
        ->has('schoolLevels')
        ->has('classes')
        ->has('stats')
    );
});

test('bulk student batch ingestion creates users, student profiles, and enrollments', function () {
    $initialCount = StudentProfile::count();

    $response = $this->post('/bulk-import/students', [
        'students' => [
            [
                'name' => 'Kofi Mensah Boateng',
                'gender' => 'male',
                'admission_number' => 'STU-2026-9901',
                'class_code' => 'P4',
                'parent_name' => 'Kwame Boateng',
                'parent_phone' => '+233 24 111 2233',
            ],
            [
                'name' => 'Eunice Akoto Serwaa',
                'gender' => 'female',
                'admission_number' => 'STU-2026-9902',
                'class_code' => 'JHS2',
                'parent_name' => 'Mary Akoto',
                'parent_phone' => '+233 24 444 5566',
            ],
        ],
    ]);

    $response->assertRedirect();
    expect(StudentProfile::count())->toBe($initialCount + 2);

    $this->assertDatabaseHas('student_profiles', [
        'admission_number' => 'STU-2026-9901',
        'gender' => 'male',
    ]);
    $this->assertDatabaseHas('student_profiles', [
        'admission_number' => 'STU-2026-9902',
        'gender' => 'female',
    ]);
});

test('bulk teacher batch ingestion provisions users and teacher profiles', function () {
    $initialCount = TeacherProfile::count();

    $response = $this->post('/bulk-import/teachers', [
        'teachers' => [
            [
                'name' => 'Kwabena Antwi Darko',
                'email' => 'k.antwi.test@mmeredane.edu.gh',
                'employee_code' => 'TCH-2026-9901',
                'designation' => 'Senior Mathematics Master',
                'specialization' => 'Elective & Core Mathematics',
                'phone' => '+233 24 555 1010',
            ],
        ],
    ]);

    $response->assertRedirect();
    expect(TeacherProfile::count())->toBe($initialCount + 1);

    $this->assertDatabaseHas('teacher_profiles', [
        'employee_code' => 'TCH-2026-9901',
        'designation' => 'Senior Mathematics Master',
    ]);
    $this->assertDatabaseHas('users', [
        'email' => 'k.antwi.test@mmeredane.edu.gh',
        'role' => 'teacher',
    ]);
});

test('sample csv templates can be downloaded for students and teachers', function () {
    $studentTemplate = $this->get('/bulk-import/template/students');
    $studentTemplate->assertStatus(200);
    $studentTemplate->assertHeader('Content-Type', 'text/csv; charset=UTF-8');

    $teacherTemplate = $this->get('/bulk-import/template/teachers');
    $teacherTemplate->assertStatus(200);
    $teacherTemplate->assertHeader('Content-Type', 'text/csv; charset=UTF-8');
});
