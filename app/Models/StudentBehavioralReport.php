<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class StudentBehavioralReport extends Model
{
    use HasFactory;

    protected $fillable = [
        'student_id',
        'term_id',
        'conduct',
        'punctuality',
        'neatness',
        'attitude',
        'remarks',
    ];

    public function student(): BelongsTo
    {
        return $this->belongsTo(StudentProfile::class, 'student_id');
    }
}
