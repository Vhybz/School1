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
        Schema::create('sms_broadcast_logs', function (Blueprint $table) {
            $table->id();
            $table->string('sender_id', 20)->default('MMEREDANE');
            $table->string('recipient_name', 100);
            $table->string('phone_number', 30);
            $table->string('message_type', 40)->default('broadcast'); // payment_receipt, fee_reminder, attendance_alert, broadcast
            $table->text('message');
            $table->string('status', 20)->default('delivered'); // delivered, pending, failed
            $table->unsignedInteger('cost_pesewas')->default(4); // 4 pesewas per SMS
            $table->foreignId('sent_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamp('sent_at')->nullable();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('sms_broadcast_logs');
    }
};
