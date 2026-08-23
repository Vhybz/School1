<?php

namespace App\Http\Controllers\Web;

use App\Enums\UserRole;
use App\Http\Controllers\Controller;
use App\Models\Tenant;
use App\Models\TenantPlan;
use App\Models\User;
use Carbon\Carbon;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;
use Inertia\Inertia;
use Inertia\Response;

class TenantOnboardingController extends Controller
{
    /**
     * Display the self-service 14-day free trial registration wizard.
     */
    public function showRegister(Request $request): Response
    {
        $plans = TenantPlan::where('is_active', true)->orderBy('display_order')->get();

        return Inertia::render('SaaS/RegisterSchool', [
            'plans' => $plans,
            'selectedPlanCode' => $request->query('plan', 'growth'),
        ]);
    }

    /**
     * Process school self-service registration.
     */
    public function register(Request $request): RedirectResponse
    {
        $validated = $request->validate([
            'school_name' => 'required|string|max:120',
            'slug' => 'required|string|max:60|unique:tenants,slug',
            'plan_code' => 'required|exists:tenant_plans,code',
            'headmaster_name' => 'required|string|max:80',
            'email' => 'required|email|max:100|unique:users,email',
            'phone' => 'required|string|max:30',
            'password' => 'required|string|min:8',
            'levels' => 'required|array|min:1',
            'estimated_students' => 'nullable|integer|min:1',
        ]);

        $plan = TenantPlan::where('code', $validated['plan_code'])->firstOrFail();

        // 1. Create Tenant Record
        $tenant = Tenant::create([
            'name' => $validated['school_name'],
            'slug' => Str::slug($validated['slug']),
            'subdomain' => Str::slug($validated['slug']),
            'plan_id' => $plan->id,
            'status' => 'trial',
            'trial_ends_at' => Carbon::now()->addDays(90), // 1 Full Academic Term (approx. 90 Days / 3 Months Free)
            'subscription_expires_at' => null,
            'mrr_amount' => $plan->price_monthly,
            'student_count' => $validated['estimated_students'] ?? 100,
            'staff_count' => 8,
            'contact_email' => $validated['email'],
            'contact_phone' => $validated['phone'],
            'motto' => 'Excellence, Knowledge & Integrity',
            'theme_color' => 'indigo',
            'levels_active' => $validated['levels'],
        ]);

        // 2. Create Headmaster SuperAdmin Account
        User::create([
            'name' => $validated['headmaster_name'],
            'email' => $validated['email'],
            'password' => Hash::make($validated['password']),
            'role' => UserRole::SuperAdmin,
            'phone' => $validated['phone'],
            'status' => 'active',
        ]);

        return redirect()->route('dashboard')->with('success', "Welcome to {$tenant->name}! Your 1 Full Academic Term (90 Days) free trial is now active. You can choose to subscribe monthly anytime.");
    }
}
