<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class StudentCgpaRecord extends Model
{
    use HasFactory;

    protected $fillable = [
        'student_id',
        'academic_year_id',
        'term_id',
        'level',
        'semester',
        'semester_credits_registered',
        'semester_credits_earned',
        'semester_grade_points',
        'semester_gpa',
        'cumulative_credits_earned',
        'cumulative_grade_points',
        'cumulative_cgpa',
        'class_honours',
        'academic_standing',
    ];

    protected $casts = [
        'level' => 'integer',
        'semester' => 'integer',
        'semester_credits_registered' => 'integer',
        'semester_credits_earned' => 'integer',
        'semester_grade_points' => 'decimal:2',
        'semester_gpa' => 'decimal:2',
        'cumulative_credits_earned' => 'integer',
        'cumulative_grade_points' => 'decimal:2',
        'cumulative_cgpa' => 'decimal:2',
    ];

    /**
     * Get the student profile.
     */
    public function student(): BelongsTo
    {
        return $this->belongsTo(StudentProfile::class, 'student_id');
    }

    /**
     * Get the academic year.
     */
    public function academicYear(): BelongsTo
    {
        return $this->belongsTo(AcademicYear::class);
    }

    /**
     * Get the semester/term.
     */
    public function term(): BelongsTo
    {
        return $this->belongsTo(Term::class);
    }
}
