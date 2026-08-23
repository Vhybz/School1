<?php

namespace Database\Seeders;

use App\Models\Tenant;
use App\Models\TenantPlan;
use App\Models\TenantSubscription;
use Carbon\Carbon;
use Illuminate\Database\Seeder;

class TenantSeeder extends Seeder
{
    public function run(): void
    {
        // 1. SaaS Pricing Plans (Ghana Cedis)
        $starterPlan = TenantPlan::updateOrCreate(
            ['code' => 'starter'],
            [
                'name' => 'Starter Basic',
                'price_monthly' => 250.00,
                'price_annual' => 2500.00,
                'currency' => 'GHS',
                'max_students' => 250,
                'max_staff' => 15,
                'features' => [
                    'Primary School Roll Call & Attendance',
                    'Standard Terminal Report Cards',
                    'Single Campus Support',
                    'Basic Invoicing & PDF Receipts',
                    'Email Support',
                ],
                'is_active' => true,
                'display_order' => 1,
            ]
        );

        $growthPlan = TenantPlan::updateOrCreate(
            ['code' => 'growth'],
            [
                'name' => 'Growth Standard',
                'price_monthly' => 650.00,
                'price_annual' => 6500.00,
                'currency' => 'GHS',
                'max_students' => 750,
                'max_staff' => 45,
                'features' => [
                    'Primary & JHS Combined Division',
                    'BECE Stanine & SBA Continuous Assessment',
                    'MoMo & Automated Tuition Reconciliation',
                    'SMS Broadcast Alerts (Attendance & Fees)',
                    'Custom School Watermarked Reports',
                    'Priority Phone & Chat Support',
                ],
                'is_active' => true,
                'display_order' => 2,
            ]
        );

        $enterprisePlan = TenantPlan::updateOrCreate(
            ['code' => 'enterprise'],
            [
                'name' => 'Enterprise Pro',
                'price_monthly' => 1200.00,
                'price_annual' => 12000.00,
                'currency' => 'GHS',
                'max_students' => 3000,
                'max_staff' => 150,
                'features' => [
                    'Full K-12: Primary, JHS, SHS & Boarding',
                    'WASSCE 9-Point Scale & Academic Tracks',
                    'Residential House & Bed Allocation',
                    'Direct MTN MoMo & Telecel Payment Integration',
                    'Custom Domain (e.g. portal.school.edu.gh)',
                    'Dedicated Account Manager & Training',
                ],
                'is_active' => true,
                'display_order' => 3,
            ]
        );

        // 2. Initial Tenant Schools
        // Tenant 1: Mmeredane Estate JHS and Primary (Flagship Tenant)
        $mmeredane = Tenant::updateOrCreate(
            ['slug' => 'mmeredane'],
            [
                'name' => 'Mmeredane Estate JHS and Primary',
                'subdomain' => 'mmeredane',
                'plan_id' => $growthPlan->id,
                'status' => 'active',
                'trial_ends_at' => null,
                'subscription_expires_at' => Carbon::now()->addMonths(8),
                'mrr_amount' => 650.00,
                'student_count' => 450,
                'staff_count' => 24,
                'contact_email' => 'admin@mmeredane.edu.gh',
                'contact_phone' => '+233 24 412 3456',
                'address' => 'Mmeredane Estate Campus, Ghana',
                'motto' => 'Knowledge, Integrity & Excellence',
                'theme_color' => 'indigo',
                'levels_active' => ['PRIMARY', 'JHS'],
                'settings' => [
                    'enable_sms_alerts' => true,
                    'momo_active' => true,
                    'currency' => 'GHS',
                ],
            ]
        );

        // Tenant 2: Achimota Preparatory & Basic School
        $achimota = Tenant::updateOrCreate(
            ['slug' => 'achimota-basic'],
            [
                'name' => 'Achimota Preparatory & Basic School',
                'subdomain' => 'achimota',
                'plan_id' => $starterPlan->id,
                'status' => 'active',
                'trial_ends_at' => null,
                'subscription_expires_at' => Carbon::now()->addMonths(5),
                'mrr_amount' => 250.00,
                'student_count' => 220,
                'staff_count' => 12,
                'contact_email' => 'headmaster@achimotaprep.edu.gh',
                'contact_phone' => '+233 20 882 1144',
                'address' => 'Achimota Eco Park Zone, Accra',
                'motto' => 'Discipline & High Achievement',
                'theme_color' => 'emerald',
                'levels_active' => ['PRIMARY'],
                'settings' => ['enable_sms_alerts' => true],
            ]
        );

        // Tenant 3: St. Augustine International Academy
        $stAugustine = Tenant::updateOrCreate(
            ['slug' => 'st-augustine-academy'],
            [
                'name' => 'St. Augustine International Academy',
                'subdomain' => 'staugustine',
                'plan_id' => $enterprisePlan->id,
                'status' => 'active',
                'trial_ends_at' => null,
                'subscription_expires_at' => Carbon::now()->addMonths(11),
                'mrr_amount' => 1200.00,
                'student_count' => 890,
                'staff_count' => 65,
                'contact_email' => 'rector@staugustine.edu.gh',
                'contact_phone' => '+233 27 554 9900',
                'address' => 'Cape Coast Educational Ridge, Ghana',
                'motto' => 'Omnia Vincit Labor',
                'theme_color' => 'purple',
                'levels_active' => ['PRIMARY', 'JHS', 'SHS'],
                'settings' => ['enable_sms_alerts' => true, 'boarding_active' => true],
            ]
        );

        // Tenant 4: Ridge Royal Academy (Trialing Tenant)
        Tenant::updateOrCreate(
            ['slug' => 'ridge-royal'],
            [
                'name' => 'Ridge Royal Montessori & JHS',
                'subdomain' => 'ridgeroyal',
                'plan_id' => $growthPlan->id,
                'status' => 'trial',
                'trial_ends_at' => Carbon::now()->addDays(68), // Full Academic Term Free Trial
                'subscription_expires_at' => null,
                'mrr_amount' => 0.00,
                'student_count' => 160,
                'staff_count' => 14,
                'contact_email' => 'info@ridgeroyalschool.com',
                'contact_phone' => '+233 50 123 7890',
                'address' => 'Ridge Residential Area, Kumasi',
                'motto' => 'Nurturing Future Leaders',
                'theme_color' => 'amber',
                'levels_active' => ['PRIMARY', 'JHS'],
            ]
        );

        // Subscriptions
        TenantSubscription::firstOrCreate(
            ['tenant_id' => $mmeredane->id, 'plan_id' => $growthPlan->id],
            [
                'amount' => 650.00,
                'currency' => 'GHS',
                'billing_cycle' => 'monthly',
                'status' => 'active',
                'payment_method' => 'momo',
                'started_at' => Carbon::now()->subMonths(4),
                'expires_at' => Carbon::now()->addMonths(8),
            ]
        );

        TenantSubscription::firstOrCreate(
            ['tenant_id' => $achimota->id, 'plan_id' => $starterPlan->id],
            [
                'amount' => 250.00,
                'currency' => 'GHS',
                'billing_cycle' => 'monthly',
                'status' => 'active',
                'payment_method' => 'card',
                'started_at' => Carbon::now()->subMonths(7),
                'expires_at' => Carbon::now()->addMonths(5),
            ]
        );

        TenantSubscription::firstOrCreate(
            ['tenant_id' => $stAugustine->id, 'plan_id' => $enterprisePlan->id],
            [
                'amount' => 1200.00,
                'currency' => 'GHS',
                'billing_cycle' => 'monthly',
                'status' => 'active',
                'payment_method' => 'bank_transfer',
                'started_at' => Carbon::now()->subMonths(1),
                'expires_at' => Carbon::now()->addMonths(11),
            ]
        );
    }
}
