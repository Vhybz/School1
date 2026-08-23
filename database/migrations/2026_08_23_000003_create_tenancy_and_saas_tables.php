<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('tenant_plans', function (Blueprint $table) {
            $table->id();
            $table->string('name');
            $table->string('code', 30)->unique();
            $table->decimal('price_monthly', 10, 2);
            $table->decimal('price_annual', 10, 2);
            $table->string('currency', 10)->default('GHS');
            $table->unsignedInteger('max_students')->default(250);
            $table->unsignedInteger('max_staff')->default(20);
            $table->json('features')->nullable();
            $table->boolean('is_active')->default(true);
            $table->unsignedInteger('display_order')->default(1);
            $table->timestamps();
        });

        Schema::create('tenants', function (Blueprint $table) {
            $table->id();
            $table->string('name');
            $table->string('slug', 60)->unique();
            $table->string('subdomain', 60)->nullable()->unique();
            $table->string('custom_domain')->nullable()->unique();
            $table->foreignId('plan_id')->nullable()->constrained('tenant_plans')->nullOnDelete();
            $table->string('status', 20)->default('trial'); // 'trial', 'active', 'suspended', 'cancelled'
            $table->timestamp('trial_ends_at')->nullable();
            $table->timestamp('subscription_expires_at')->nullable();
            $table->decimal('mrr_amount', 10, 2)->default(0.00);
            $table->unsignedInteger('student_count')->default(0);
            $table->unsignedInteger('staff_count')->default(0);
            $table->string('contact_email');
            $table->string('contact_phone')->nullable();
            $table->string('address')->nullable();
            $table->string('motto')->nullable();
            $table->string('theme_color', 30)->default('indigo');
            $table->json('levels_active')->nullable();
            $table->string('logo_url')->nullable();
            $table->json('settings')->nullable();
            $table->timestamps();
        });

        Schema::create('tenant_subscriptions', function (Blueprint $table) {
            $table->id();
            $table->foreignId('tenant_id')->constrained('tenants')->cascadeOnDelete();
            $table->foreignId('plan_id')->constrained('tenant_plans')->cascadeOnDelete();
            $table->decimal('amount', 10, 2);
            $table->string('currency', 10)->default('GHS');
            $table->string('billing_cycle', 20)->default('monthly'); // 'monthly', 'annual'
            $table->string('status', 20)->default('active'); // 'active', 'past_due', 'cancelled'
            $table->string('payment_method', 30)->default('momo'); // 'momo', 'card', 'bank_transfer'
            $table->timestamp('started_at');
            $table->timestamp('expires_at');
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('tenant_subscriptions');
        Schema::dropIfExists('tenants');
        Schema::dropIfExists('tenant_plans');
    }
};
