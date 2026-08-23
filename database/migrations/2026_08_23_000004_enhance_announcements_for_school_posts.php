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
        Schema::table('announcements', function (Blueprint $table) {
            $table->string('category', 40)->default('announcement')->after('content'); // announcement, achievement, homework, sports, general
            $table->unsignedInteger('likes_count')->default(0)->after('is_pinned');
            $table->json('comments_data')->nullable()->after('likes_count');
            $table->string('image_url')->nullable()->after('comments_data');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('announcements', function (Blueprint $table) {
            $table->dropColumn(['category', 'likes_count', 'comments_data', 'image_url']);
        });
    }
};
