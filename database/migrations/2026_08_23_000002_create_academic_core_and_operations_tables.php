<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        // 1. Classes & Sections
        Schema::create('classes', function (Blueprint $table) {
            $table->id();
            $table->foreignId('school_level_id')->constrained('school_levels')->cascadeOnDelete();
            $table->string('name');
            $table->string('code', 20)->unique();
            $table->unsignedSmallInteger('numeric_level')->default(1);
            $table->string('department')->nullable();
            $table->timestamps();
        });

        Schema::create('sections', function (Blueprint $table) {
            $table->id();
            $table->foreignId('class_id')->constrained('classes')->cascadeOnDelete();
            $table->string('name');
            $table->unsignedSmallInteger('capacity')->default(35);
            $table->string('room_number', 30)->nullable();
            $table->foreignId('class_teacher_id')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();
        });

        // 2. SHS Programs & Boarding Houses
        Schema::create('shs_programs', function (Blueprint $table) {
            $table->id();
            $table->string('name');
            $table->string('code', 20)->unique();
            $table->text('description')->nullable();
            $table->timestamps();
        });

        Schema::create('houses', function (Blueprint $table) {
            $table->id();
            $table->string('name');
            $table->string('gender', 20)->default('MIXED');
            $table->foreignId('house_master_id')->nullable()->constrained('users')->nullOnDelete();
            $table->unsignedSmallInteger('capacity')->default(100);
            $table->timestamps();
        });

        // 3. Subjects & Program Mappings
        Schema::create('subjects', function (Blueprint $table) {
            $table->id();
            $table->foreignId('school_level_id')->nullable()->constrained('school_levels')->nullOnDelete();
            $table->string('name');
            $table->string('code', 20)->unique();
            $table->string('type', 20)->default('core'); // core, elective, general
            $table->unsignedTinyInteger('credit_units')->default(3);
            $table->timestamps();
        });

        Schema::create('shs_program_subjects', function (Blueprint $table) {
            $table->id();
            $table->foreignId('shs_program_id')->constrained('shs_programs')->cascadeOnDelete();
            $table->foreignId('subject_id')->constrained('subjects')->cascadeOnDelete();
            $table->boolean('is_core')->default(true);
            $table->timestamps();
        });

        // 4. Profiles (Students, Teachers, Parents)
        Schema::create('student_profiles', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained('users')->cascadeOnDelete();
            $table->string('admission_number', 30)->unique();
            $table->string('gender', 10)->default('male');
            $table->date('date_of_birth')->nullable();
            $table->string('blood_group', 10)->nullable();
            $table->string('emergency_contact', 50)->nullable();
            $table->text('medical_notes')->nullable();
            $table->text('address')->nullable();
            $table->timestamps();
        });

        Schema::create('shs_student_details', function (Blueprint $table) {
            $table->id();
            $table->foreignId('student_id')->constrained('student_profiles')->cascadeOnDelete();
            $table->foreignId('shs_program_id')->nullable()->constrained('shs_programs')->nullOnDelete();
            $table->string('residency_type', 20)->default('DAY'); // DAY, BOARDER
            $table->foreignId('house_id')->nullable()->constrained('houses')->nullOnDelete();
            $table->string('room_number', 30)->nullable();
            $table->timestamps();
        });

        Schema::create('teacher_profiles', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained('users')->cascadeOnDelete();
            $table->string('employee_code', 30)->unique();
            $table->string('designation')->default('Teacher');
            $table->string('qualification')->nullable();
            $table->date('joining_date')->nullable();
            $table->string('specialization')->nullable();
            $table->timestamps();
        });

        Schema::create('parent_profiles', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained('users')->cascadeOnDelete();
            $table->string('occupation')->nullable();
            $table->string('relationship_type', 30)->default('Father');
            $table->text('address')->nullable();
            $table->timestamps();
        });

        Schema::create('parent_student', function (Blueprint $table) {
            $table->id();
            $table->foreignId('parent_id')->constrained('parent_profiles')->cascadeOnDelete();
            $table->foreignId('student_id')->constrained('student_profiles')->cascadeOnDelete();
            $table->boolean('is_primary_contact')->default(true);
            $table->timestamps();
        });

        Schema::create('enrollments', function (Blueprint $table) {
            $table->id();
            $table->foreignId('student_id')->constrained('student_profiles')->cascadeOnDelete();
            $table->foreignId('section_id')->constrained('sections')->cascadeOnDelete();
            $table->foreignId('academic_year_id')->constrained('academic_years')->cascadeOnDelete();
            $table->string('roll_number', 20)->nullable();
            $table->string('status', 20)->default('active'); // active, promoted, graduated, transferred
            $table->timestamps();
        });

        Schema::create('class_subject_teacher', function (Blueprint $table) {
            $table->id();
            $table->foreignId('section_id')->constrained('sections')->cascadeOnDelete();
            $table->foreignId('subject_id')->constrained('subjects')->cascadeOnDelete();
            $table->foreignId('teacher_id')->constrained('users')->cascadeOnDelete();
            $table->foreignId('academic_year_id')->constrained('academic_years')->cascadeOnDelete();
            $table->timestamps();
        });

        // 5. Attendance & Timetable
        Schema::create('attendances', function (Blueprint $table) {
            $table->id();
            $table->foreignId('student_id')->constrained('student_profiles')->cascadeOnDelete();
            $table->foreignId('section_id')->constrained('sections')->cascadeOnDelete();
            $table->foreignId('academic_year_id')->constrained('academic_years')->cascadeOnDelete();
            $table->foreignId('term_id')->constrained('terms')->cascadeOnDelete();
            $table->date('date');
            $table->string('status', 20)->default('present'); // present, absent, late, excused
            $table->string('remark')->nullable();
            $table->foreignId('recorded_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();
        });

        Schema::create('timetable_slots', function (Blueprint $table) {
            $table->id();
            $table->foreignId('section_id')->constrained('sections')->cascadeOnDelete();
            $table->foreignId('subject_id')->constrained('subjects')->cascadeOnDelete();
            $table->foreignId('teacher_id')->nullable()->constrained('users')->nullOnDelete();
            $table->unsignedTinyInteger('day_of_week')->default(1); // 1 = Mon, 5 = Fri
            $table->string('start_time', 10);
            $table->string('end_time', 10);
            $table->string('room_number', 30)->nullable();
            $table->timestamps();
        });

        // 6. Examinations, Marks & Reports
        Schema::create('exams', function (Blueprint $table) {
            $table->id();
            $table->foreignId('term_id')->constrained('terms')->cascadeOnDelete();
            $table->foreignId('school_level_id')->nullable()->constrained('school_levels')->nullOnDelete();
            $table->string('name');
            $table->date('start_date');
            $table->date('end_date');
            $table->timestamps();
        });

        Schema::create('exam_records', function (Blueprint $table) {
            $table->id();
            $table->foreignId('exam_id')->constrained('exams')->cascadeOnDelete();
            $table->foreignId('student_id')->constrained('student_profiles')->cascadeOnDelete();
            $table->foreignId('subject_id')->constrained('subjects')->cascadeOnDelete();
            $table->decimal('class_score', 5, 2)->default(0); // SBA / Continuous assessment
            $table->decimal('exam_score', 5, 2)->default(0);
            $table->decimal('total_score', 5, 2)->default(0);
            $table->string('grade', 10)->nullable();
            $table->string('remarks')->nullable();
            $table->timestamps();
        });

        Schema::create('report_cards', function (Blueprint $table) {
            $table->id();
            $table->foreignId('student_id')->constrained('student_profiles')->cascadeOnDelete();
            $table->foreignId('term_id')->constrained('terms')->cascadeOnDelete();
            $table->foreignId('academic_year_id')->constrained('academic_years')->cascadeOnDelete();
            $table->decimal('total_marks', 6, 2)->default(0);
            $table->decimal('average_score', 5, 2)->default(0);
            $table->decimal('gpa_score', 4, 2)->nullable();
            $table->string('position', 20)->nullable();
            $table->decimal('attendance_percentage', 5, 2)->default(0);
            $table->text('teacher_remarks')->nullable();
            $table->text('principal_remarks')->nullable();
            $table->string('status', 20)->default('published');
            $table->timestamps();
        });

        Schema::create('student_behavioral_reports', function (Blueprint $table) {
            $table->id();
            $table->foreignId('student_id')->constrained('student_profiles')->cascadeOnDelete();
            $table->foreignId('term_id')->constrained('terms')->cascadeOnDelete();
            $table->string('conduct', 30)->default('Good');
            $table->string('punctuality', 30)->default('Good');
            $table->string('neatness', 30)->default('Good');
            $table->string('attitude', 30)->default('Good');
            $table->text('remarks')->nullable();
            $table->timestamps();
        });

        // 7. Fees, Invoices & Payments
        Schema::create('fee_categories', function (Blueprint $table) {
            $table->id();
            $table->string('name');
            $table->text('description')->nullable();
            $table->timestamps();
        });

        Schema::create('fee_structures', function (Blueprint $table) {
            $table->id();
            $table->foreignId('academic_year_id')->constrained('academic_years')->cascadeOnDelete();
            $table->foreignId('term_id')->constrained('terms')->cascadeOnDelete();
            $table->foreignId('school_level_id')->nullable()->constrained('school_levels')->nullOnDelete();
            $table->foreignId('class_id')->nullable()->constrained('classes')->nullOnDelete();
            $table->foreignId('fee_category_id')->constrained('fee_categories')->cascadeOnDelete();
            $table->decimal('amount', 10, 2);
            $table->date('due_date')->nullable();
            $table->timestamps();
        });

        Schema::create('fee_invoices', function (Blueprint $table) {
            $table->id();
            $table->string('invoice_number', 40)->unique();
            $table->foreignId('student_id')->constrained('student_profiles')->cascadeOnDelete();
            $table->foreignId('academic_year_id')->constrained('academic_years')->cascadeOnDelete();
            $table->foreignId('term_id')->constrained('terms')->cascadeOnDelete();
            $table->decimal('total_amount', 10, 2);
            $table->decimal('discount_amount', 10, 2)->default(0);
            $table->decimal('paid_amount', 10, 2)->default(0);
            $table->string('status', 20)->default('unpaid'); // unpaid, partially_paid, paid, overdue
            $table->date('due_date')->nullable();
            $table->timestamps();
        });

        Schema::create('payments', function (Blueprint $table) {
            $table->id();
            $table->foreignId('fee_invoice_id')->constrained('fee_invoices')->cascadeOnDelete();
            $table->string('transaction_ref', 40)->unique();
            $table->decimal('amount', 10, 2);
            $table->string('payment_method', 40)->default('Cash');
            $table->date('payment_date');
            $table->foreignId('received_by')->nullable()->constrained('users')->nullOnDelete();
            $table->string('status', 20)->default('successful');
            $table->text('notes')->nullable();
            $table->timestamps();
        });

        // 8. Announcements & Settings
        Schema::create('announcements', function (Blueprint $table) {
            $table->id();
            $table->string('title');
            $table->text('content');
            $table->string('audience_type', 30)->default('ALL'); // ALL, PRIMARY, JHS, SHS, TEACHERS, PARENTS
            $table->foreignId('school_level_id')->nullable()->constrained('school_levels')->nullOnDelete();
            $table->timestamp('published_at')->nullable();
            $table->timestamp('expires_at')->nullable();
            $table->boolean('is_pinned')->default(false);
            $table->foreignId('created_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();
        });

        Schema::create('school_settings', function (Blueprint $table) {
            $table->id();
            $table->string('key', 50)->unique();
            $table->jsonb('value')->nullable();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('school_settings');
        Schema::dropIfExists('announcements');
        Schema::dropIfExists('payments');
        Schema::dropIfExists('fee_invoices');
        Schema::dropIfExists('fee_structures');
        Schema::dropIfExists('fee_categories');
        Schema::dropIfExists('student_behavioral_reports');
        Schema::dropIfExists('report_cards');
        Schema::dropIfExists('exam_records');
        Schema::dropIfExists('exams');
        Schema::dropIfExists('timetable_slots');
        Schema::dropIfExists('attendances');
        Schema::dropIfExists('class_subject_teacher');
        Schema::dropIfExists('enrollments');
        Schema::dropIfExists('parent_student');
        Schema::dropIfExists('parent_profiles');
        Schema::dropIfExists('teacher_profiles');
        Schema::dropIfExists('shs_student_details');
        Schema::dropIfExists('student_profiles');
        Schema::dropIfExists('shs_program_subjects');
        Schema::dropIfExists('subjects');
        Schema::dropIfExists('houses');
        Schema::dropIfExists('shs_programs');
        Schema::dropIfExists('sections');
        Schema::dropIfExists('classes');
    }
};
