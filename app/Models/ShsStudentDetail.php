<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class ShsStudentDetail extends Model
{
    use HasFactory;

    protected $fillable = [
        'student_id',
        'shs_program_id',
        'residency_type',
        'house_id',
        'room_number',
    ];

    public function student(): BelongsTo
    {
        return $this->belongsTo(StudentProfile::class, 'student_id');
    }

    public function program(): BelongsTo
    {
        return $this->belongsTo(ShsProgram::class, 'shs_program_id');
    }

    public function house(): BelongsTo
    {
        return $this->belongsTo(House::class);
    }
}
