<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class TenantPlan extends Model
{
    use HasFactory;

    protected $fillable = [
        'name',
        'code',
        'price_monthly',
        'price_annual',
        'currency',
        'max_students',
        'max_staff',
        'features',
        'is_active',
        'display_order',
    ];

    protected function casts(): array
    {
        return [
            'price_monthly' => 'decimal:2',
            'price_annual' => 'decimal:2',
            'max_students' => 'integer',
            'max_staff' => 'integer',
            'features' => 'array',
            'is_active' => 'boolean',
            'display_order' => 'integer',
        ];
    }

    public function tenants(): HasMany
    {
        return $this->hasMany(Tenant::class, 'plan_id');
    }

    public function subscriptions(): HasMany
    {
        return $this->hasMany(TenantSubscription::class, 'plan_id');
    }
}
