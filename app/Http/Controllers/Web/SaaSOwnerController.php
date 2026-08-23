<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\Tenant;
use App\Models\TenantPlan;
use App\Models\TenantSubscription;
use Carbon\Carbon;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Inertia\Response;

class SaaSOwnerController extends Controller
{
    /**
     * Display the Master SaaS Platform Owner Dashboard.
     */
    public function index(Request $request): Response
    {
        $tenants = Tenant::with(['plan', 'subscriptions' => fn ($q) => $q->latest()->limit(1)])
            ->orderBy('created_at', 'desc')
            ->get();

        $plans = TenantPlan::where('is_active', true)->orderBy('display_order')->get();

        // Calculate SaaS Metrics
        $totalMrr = $tenants->where('status', 'active')->sum('mrr_amount');
        $activeSchools = $tenants->where('status', 'active')->count();
        $trialSchools = $tenants->where('status', 'trial')->count();
        $totalStudents = $tenants->sum('student_count');
        $totalStaff = $tenants->sum('staff_count');

        $metrics = [
            'total_mrr_formatted' => 'GH₵'.number_format($totalMrr, 2),
            'arr_formatted' => 'GH₵'.number_format($totalMrr * 12, 2),
            'active_schools' => $activeSchools,
            'trial_schools' => $trialSchools,
            'total_schools' => $tenants->count(),
            'total_students' => $totalStudents,
            'total_staff' => $totalStaff,
            'avg_revenue_per_school' => $activeSchools > 0 ? 'GH₵'.number_format($totalMrr / $activeSchools, 2) : 'GH₵0.00',
            'retention_rate' => '98.4%',
        ];

        // Recent Subscription Transactions
        $recentTransactions = TenantSubscription::with(['tenant', 'plan'])
            ->latest()
            ->limit(8)
            ->get();

        return Inertia::render('SaaS/Dashboard', [
            'metrics' => $metrics,
            'tenants' => $tenants,
            'plans' => $plans,
            'recentTransactions' => $recentTransactions,
        ]);
    }

    /**
     * Provision a new school workspace from the SaaS Admin Panel.
     */
    public function storeTenant(Request $request): RedirectResponse
    {
        $validated = $request->validate([
            'name' => 'required|string|max:120',
            'slug' => 'required|string|max:60|unique:tenants,slug',
            'plan_id' => 'required|exists:tenant_plans,id',
            'contact_email' => 'required|email|max:100',
            'contact_phone' => 'required|string|max:30',
            'address' => 'nullable|string|max:150',
            'motto' => 'nullable|string|max:150',
            'theme_color' => 'nullable|string|max:30',
            'student_count' => 'nullable|integer|min:0',
        ]);

        $plan = TenantPlan::findOrFail($validated['plan_id']);

        $tenant = Tenant::create([
            'name' => $validated['name'],
            'slug' => $validated['slug'],
            'subdomain' => $validated['slug'],
            'plan_id' => $plan->id,
            'status' => 'active',
            'mrr_amount' => $plan->price_monthly,
            'subscription_expires_at' => Carbon::now()->addYear(),
            'student_count' => $validated['student_count'] ?? 150,
            'staff_count' => 12,
            'contact_email' => $validated['contact_email'],
            'contact_phone' => $validated['contact_phone'],
            'address' => $validated['address'] ?? 'Ghana Campus',
            'motto' => $validated['motto'] ?? 'Excellence & Integrity',
            'theme_color' => $validated['theme_color'] ?? 'indigo',
            'levels_active' => ['PRIMARY', 'JHS'],
        ]);

        TenantSubscription::create([
            'tenant_id' => $tenant->id,
            'plan_id' => $plan->id,
            'amount' => $plan->price_monthly,
            'currency' => 'GHS',
            'billing_cycle' => 'monthly',
            'status' => 'active',
            'payment_method' => 'momo',
            'started_at' => Carbon::now(),
            'expires_at' => Carbon::now()->addYear(),
        ]);

        return redirect()->back()->with('success', "School workspace \"{$tenant->name}\" provisioned successfully!");
    }

    /**
     * Update tenant subscription status (activate, suspend, extend trial).
     */
    public function updateStatus(Request $request, Tenant $tenant): RedirectResponse
    {
        $validated = $request->validate([
            'status' => 'required|in:active,trial,suspended,cancelled',
            'extend_days' => 'nullable|integer|min:1|max:365',
        ]);

        $tenant->status = $validated['status'];

        if (! empty($validated['extend_days'])) {
            if ($tenant->status === 'trial') {
                $tenant->trial_ends_at = Carbon::now()->addDays($validated['extend_days']);
            } else {
                $currentExpiry = $tenant->subscription_expires_at ?? Carbon::now();
                $tenant->subscription_expires_at = $currentExpiry->addDays($validated['extend_days']);
            }
        }

        $tenant->save();

        return redirect()->back()->with('success', "Status updated for {$tenant->name}.");
    }
}
