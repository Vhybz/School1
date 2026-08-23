<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Tenant extends Model
{
    use HasFactory;

    protected $fillable = [
        'name',
        'slug',
        'subdomain',
        'custom_domain',
        'plan_id',
        'status',
        'trial_ends_at',
        'subscription_expires_at',
        'mrr_amount',
        'student_count',
        'staff_count',
        'contact_email',
        'contact_phone',
        'address',
        'motto',
        'theme_color',
        'levels_active',
        'logo_url',
        'settings',
    ];

    protected function casts(): array
    {
        return [
            'trial_ends_at' => 'datetime',
            'subscription_expires_at' => 'datetime',
            'mrr_amount' => 'decimal:2',
            'student_count' => 'integer',
            'staff_count' => 'integer',
            'levels_active' => 'array',
            'settings' => 'array',
        ];
    }

    public function plan(): BelongsTo
    {
        return $this->belongsTo(TenantPlan::class, 'plan_id');
    }

    public function subscriptions(): HasMany
    {
        return $this->hasMany(TenantSubscription::class, 'tenant_id');
    }

    public function isTrialing(): bool
    {
        return $this->status === 'trial' && $this->trial_ends_at && $this->trial_ends_at->isFuture();
    }

    public function isActive(): bool
    {
        return $this->status === 'active' || $this->isTrialing();
    }
}
