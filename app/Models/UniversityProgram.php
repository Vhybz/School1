<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class UniversityProgram extends Model
{
    use HasFactory;

    protected $fillable = [
        'department_id',
        'name',
        'code',
        'degree_type',
        'duration_years',
        'total_credits_required',
        'description',
        'is_active',
    ];

    protected $casts = [
        'duration_years' => 'integer',
        'total_credits_required' => 'integer',
        'is_active' => 'boolean',
    ];

    /**
     * Get the department offering this program.
     */
    public function department(): BelongsTo
    {
        return $this->belongsTo(Department::class);
    }

    /**
     * Get the courses linked directly to this program curriculum.
     */
    public function courses(): HasMany
    {
        return $this->hasMany(Course::class, 'program_id');
    }
}
