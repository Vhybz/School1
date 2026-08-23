<?php

use App\Http\Controllers\Web\AcademicCycleController;
use App\Http\Controllers\Web\AnalyticsController;
use App\Http\Controllers\Web\AnnouncementController;
use App\Http\Controllers\Web\AttendanceController;
use App\Http\Controllers\Web\BulkImportController;
use App\Http\Controllers\Web\ClassController;
use App\Http\Controllers\Web\DashboardController;
use App\Http\Controllers\Web\ExamController;
use App\Http\Controllers\Web\FeeController;
use App\Http\Controllers\Web\ParentController;
use App\Http\Controllers\Web\ReportCardController;
use App\Http\Controllers\Web\SaaSOwnerController;
use App\Http\Controllers\Web\SettingsController;
use App\Http\Controllers\Web\SmsBroadcastController;
use App\Http\Controllers\Web\StudentController;
use App\Http\Controllers\Web\SubjectController;
use App\Http\Controllers\Web\TeacherController;
use App\Http\Controllers\Web\TenantOnboardingController;
use App\Http\Controllers\Web\TimetableController;
use App\Http\Controllers\Web\UniversityAcademicsController;
use Illuminate\Support\Facades\Route;

// Overview
Route::get('/', [DashboardController::class, 'index'])->name('home');
Route::get('/dashboard', [DashboardController::class, 'index'])->name('dashboard');

// School Community Posts, Photos & Video Reels
Route::get('/announcements', [AnnouncementController::class, 'index'])->name('announcements.index');
Route::post('/announcements', [AnnouncementController::class, 'store'])->name('announcements.store');
Route::post('/announcements/{announcement}/like', [AnnouncementController::class, 'like'])->name('announcements.like');
Route::post('/announcements/{announcement}/comment', [AnnouncementController::class, 'comment'])->name('announcements.comment');

// SMS Broadcast Gateway & Delivery Center
Route::get('/sms-broadcasts', [SmsBroadcastController::class, 'index'])->name('sms.index');
Route::post('/sms-broadcasts/send', [SmsBroadcastController::class, 'send'])->name('sms.send');

// Bulk CSV/Excel Importer Tools
Route::get('/bulk-import', [BulkImportController::class, 'index'])->name('bulk-import.index');
Route::post('/bulk-import/students', [BulkImportController::class, 'importStudents'])->name('bulk-import.students');
Route::post('/bulk-import/teachers', [BulkImportController::class, 'importTeachers'])->name('bulk-import.teachers');
Route::get('/bulk-import/template/{type}', [BulkImportController::class, 'downloadTemplate'])->name('bulk-import.template');

// Multi-Tenant SaaS Master Platform Routes
Route::prefix('saas')->name('saas.')->group(function () {
    Route::get('/dashboard', [SaaSOwnerController::class, 'index'])->name('dashboard');
    Route::post('/tenants', [SaaSOwnerController::class, 'storeTenant'])->name('tenants.store');
    Route::post('/tenants/{tenant}/status', [SaaSOwnerController::class, 'updateStatus'])->name('tenants.status');
});

// Self-Service School Onboarding & Pricing
Route::get('/register-school', [TenantOnboardingController::class, 'showRegister'])->name('saas.register');
Route::post('/register-school', [TenantOnboardingController::class, 'register'])->name('saas.register.submit');

// Academics
Route::get('/classes', [ClassController::class, 'index'])->name('classes.index');
Route::get('/subjects', [SubjectController::class, 'index'])->name('subjects.index');
Route::get('/tertiary', [UniversityAcademicsController::class, 'index'])->name('tertiary.index');
Route::post('/tertiary/registration', [UniversityAcademicsController::class, 'toggleRegistration'])->name('tertiary.registration');
Route::get('/timetable', [TimetableController::class, 'index'])->name('timetable.index');
Route::get('/academic-years', [AcademicCycleController::class, 'index'])->name('academic-years.index');

// People & Enrollment
Route::get('/students', [StudentController::class, 'index'])->name('students.index');
Route::get('/teachers', [TeacherController::class, 'index'])->name('teachers.index');
Route::get('/parents', [ParentController::class, 'index'])->name('parents.index');

// Daily Operations
Route::get('/attendance', [AttendanceController::class, 'index'])->name('attendance.index');

// Examinations & Performance
Route::get('/exams', [ExamController::class, 'index'])->name('exams.index');
Route::get('/report-cards', [ReportCardController::class, 'index'])->name('report-cards.index');

// Finance & Accounts
Route::get('/fees', [FeeController::class, 'index'])->name('fees.index');
Route::post('/fees/simulate-payment', [FeeController::class, 'simulatePayment'])->name('fees.simulate-payment');

// Insights & Administration
Route::get('/reports', [AnalyticsController::class, 'index'])->name('reports.index');
Route::get('/settings', [SettingsController::class, 'index'])->name('settings.index');
