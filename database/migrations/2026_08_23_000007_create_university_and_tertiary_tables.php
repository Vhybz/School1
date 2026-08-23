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
        // 1. Faculties / Colleges
        Schema::create('faculties', function (Blueprint $table) {
            $table->id();
            $table->string('name');
            $table->string('code', 20)->unique();
            $table->string('dean_name')->nullable();
            $table->string('dean_email')->nullable();
            $table->text('description')->nullable();
            $table->boolean('is_active')->default(true);
            $table->timestamps();
        });

        // 2. Departments
        Schema::create('departments', function (Blueprint $table) {
            $table->id();
            $table->foreignId('faculty_id')->constrained('faculties')->cascadeOnDelete();
            $table->string('name');
            $table->string('code', 20)->unique();
            $table->string('hod_name')->nullable();
            $table->string('hod_email')->nullable();
            $table->text('description')->nullable();
            $table->boolean('is_active')->default(true);
            $table->timestamps();
        });

        // 3. Degree / Diploma Programs
        Schema::create('university_programs', function (Blueprint $table) {
            $table->id();
            $table->foreignId('department_id')->constrained('departments')->cascadeOnDelete();
            $table->string('name');
            $table->string('code', 20)->unique();
            $table->string('degree_type', 30)->default('BSc'); // BSc, BA, BEd, LLB, Diploma, MSc, PhD
            $table->unsignedTinyInteger('duration_years')->default(4);
            $table->unsignedSmallInteger('total_credits_required')->default(120);
            $table->text('description')->nullable();
            $table->boolean('is_active')->default(true);
            $table->timestamps();
        });

        // 4. Courses (Credit-Hour Curriculum)
        Schema::create('courses', function (Blueprint $table) {
            $table->id();
            $table->foreignId('department_id')->constrained('departments')->cascadeOnDelete();
            $table->foreignId('program_id')->nullable()->constrained('university_programs')->nullOnDelete();
            $table->string('course_code', 20)->index();
            $table->string('title');
            $table->unsignedTinyInteger('credit_hours')->default(3);
            $table->unsignedSmallInteger('level')->default(100); // 100, 200, 300, 400
            $table->unsignedTinyInteger('semester')->default(1); // 1 or 2
            $table->boolean('is_elective')->default(false);
            $table->string('prerequisite_course_code', 20)->nullable();
            $table->string('lecturer_name')->nullable();
            $table->string('lecturer_email')->nullable();
            $table->string('lecture_venue')->nullable();
            $table->text('description')->nullable();
            $table->boolean('is_active')->default(true);
            $table->timestamps();
        });

        // 5. Course Registrations
        Schema::create('course_registrations', function (Blueprint $table) {
            $table->id();
            $table->foreignId('student_id')->constrained('student_profiles')->cascadeOnDelete();
            $table->foreignId('course_id')->constrained('courses')->cascadeOnDelete();
            $table->foreignId('academic_year_id')->constrained('academic_years')->cascadeOnDelete();
            $table->foreignId('term_id')->constrained('terms')->cascadeOnDelete();
            $table->string('status', 20)->default('registered'); // registered, approved, dropped, completed
            $table->decimal('continuous_assessment_score', 5, 2)->nullable(); // 0-40
            $table->decimal('exam_score', 5, 2)->nullable(); // 0-60
            $table->decimal('total_score', 5, 2)->nullable(); // 0-100
            $table->string('letter_grade', 5)->nullable(); // A, B+, B, C+, C, D+, D, E, F
            $table->decimal('grade_point', 4, 2)->nullable(); // 4.00, 3.50, etc.
            $table->string('remarks')->nullable();
            $table->timestamps();

            $table->unique(['student_id', 'course_id', 'academic_year_id', 'term_id'], 'uq_student_course_semester');
        });

        // 6. Student CGPA / GPA Records
        Schema::create('student_cgpa_records', function (Blueprint $table) {
            $table->id();
            $table->foreignId('student_id')->constrained('student_profiles')->cascadeOnDelete();
            $table->foreignId('academic_year_id')->constrained('academic_years')->cascadeOnDelete();
            $table->foreignId('term_id')->constrained('terms')->cascadeOnDelete();
            $table->unsignedSmallInteger('level')->default(100);
            $table->unsignedTinyInteger('semester')->default(1);
            $table->unsignedTinyInteger('semester_credits_registered')->default(0);
            $table->unsignedTinyInteger('semester_credits_earned')->default(0);
            $table->decimal('semester_grade_points', 6, 2)->default(0);
            $table->decimal('semester_gpa', 4, 2)->default(0);
            $table->unsignedSmallInteger('cumulative_credits_earned')->default(0);
            $table->decimal('cumulative_grade_points', 7, 2)->default(0);
            $table->decimal('cumulative_cgpa', 4, 2)->default(0);
            $table->string('class_honours', 60)->nullable(); // First Class Honours, Second Class Upper, etc.
            $table->string('academic_standing', 40)->default('Good Standing'); // Good Standing, Dean's List, On Probation
            $table->timestamps();

            $table->unique(['student_id', 'academic_year_id', 'term_id'], 'uq_student_semester_gpa');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('student_cgpa_records');
        Schema::dropIfExists('course_registrations');
        Schema::dropIfExists('courses');
        Schema::dropIfExists('university_programs');
        Schema::dropIfExists('departments');
        Schema::dropIfExists('faculties');
    }
};
