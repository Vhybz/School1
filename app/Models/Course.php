<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Course extends Model
{
    use HasFactory;

    protected $fillable = [
        'department_id',
        'program_id',
        'course_code',
        'title',
        'credit_hours',
        'level',
        'semester',
        'is_elective',
        'prerequisite_course_code',
        'lecturer_name',
        'lecturer_email',
        'lecture_venue',
        'description',
        'is_active',
    ];

    protected $casts = [
        'credit_hours' => 'integer',
        'level' => 'integer',
        'semester' => 'integer',
        'is_elective' => 'boolean',
        'is_active' => 'boolean',
    ];

    /**
     * Get the department offering this course.
     */
    public function department(): BelongsTo
    {
        return $this->belongsTo(Department::class);
    }

    /**
     * Get the program linked to this course.
     */
    public function program(): BelongsTo
    {
        return $this->belongsTo(UniversityProgram::class, 'program_id');
    }

    /**
     * Get the student registrations for this course.
     */
    public function registrations(): HasMany
    {
        return $this->hasMany(CourseRegistration::class);
    }
}
