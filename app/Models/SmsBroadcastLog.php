<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class SmsBroadcastLog extends Model
{
    use HasFactory;

    protected $fillable = [
        'sender_id',
        'recipient_name',
        'phone_number',
        'message_type',
        'message',
        'status',
        'cost_pesewas',
        'sent_by',
        'sent_at',
    ];

    protected function casts(): array
    {
        return [
            'sent_at' => 'datetime',
            'cost_pesewas' => 'integer',
        ];
    }

    public function sender(): BelongsTo
    {
        return $this->belongsTo(User::class, 'sent_by');
    }
}
