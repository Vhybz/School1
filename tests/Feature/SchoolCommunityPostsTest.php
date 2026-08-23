<?php

use App\Models\Announcement;
use Database\Seeders\ComprehensiveAcademicSeeder;
use Database\Seeders\SchoolSeeder;
use Database\Seeders\TenantSeeder;
use Inertia\Testing\AssertableInertia as Assert;

beforeEach(function () {
    (new SchoolSeeder)->run();
    (new ComprehensiveAcademicSeeder)->run();
    (new TenantSeeder)->run();
});

test('community posts and noticeboard renders successfully with school posts', function () {
    $response = $this->get('/announcements');

    $response->assertStatus(200);
    $response->assertInertia(fn (Assert $page) => $page
        ->component('Announcements/Index')
        ->has('announcements')
        ->has('schoolLevels')
    );
});

test('users can publish a new school community post', function () {
    $response = $this->post('/announcements', [
        'title' => '🎉 Mmeredane Robotics Club Qualifies for Finals',
        'content' => 'Our basic school robotics team built an automated solar irrigation model that qualified for the national finals.',
        'category' => 'achievement',
        'audience_type' => 'ALL',
        'is_pinned' => true,
        'author_name' => 'Emmanuel Osei',
        'author_role' => 'Science Master',
    ]);

    $response->assertRedirect();
    $this->assertDatabaseHas('announcements', [
        'title' => '🎉 Mmeredane Robotics Club Qualifies for Finals',
        'category' => 'achievement',
        'is_pinned' => true,
    ]);
});

test('users can like a community post', function () {
    $post = Announcement::first();
    $initialLikes = $post->likes_count;

    $response = $this->post("/announcements/{$post->id}/like");

    $response->assertRedirect();
    $this->assertDatabaseHas('announcements', [
        'id' => $post->id,
        'likes_count' => $initialLikes + 1,
    ]);
});

test('teachers and staff can publish special photo moments for all school users to see', function () {
    $response = $this->post('/announcements', [
        'title' => '📸 JHS 3 Science Lab Chemistry Practicals',
        'content' => 'Students completing acid-base titrations with great accuracy in Lab 2 today.',
        'category' => 'moment',
        'audience_type' => 'ALL',
        'image_url' => 'https://images.unsplash.com/photo-1577896851231-70ef18881754?w=900&auto=format&fit=crop&q=80',
        'is_pinned' => false,
        'author_name' => 'Emmanuel Osei',
        'author_role' => 'Science Master',
    ]);

    $response->assertRedirect();
    $this->assertDatabaseHas('announcements', [
        'title' => '📸 JHS 3 Science Lab Chemistry Practicals',
        'category' => 'moment',
        'image_url' => 'https://images.unsplash.com/photo-1577896851231-70ef18881754?w=900&auto=format&fit=crop&q=80',
    ]);
});

test('only school administrators and headmasters are permitted to upload video clips', function () {
    // Admin upload succeeds
    $adminResponse = $this->post('/announcements', [
        'title' => '🎥 Science Lab Titration Video Clip',
        'content' => 'Watch our students perform the chemistry titration live.',
        'category' => 'moment',
        'audience_type' => 'ALL',
        'video_url' => 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
        'image_url' => 'https://images.unsplash.com/photo-1581092160607-ee22621dd758?w=900&auto=format&fit=crop&q=80',
        'is_pinned' => false,
        'author_name' => 'Dr. Michael Sterling',
        'author_role' => 'Headmaster',
    ]);

    $adminResponse->assertRedirect();
    $this->assertDatabaseHas('announcements', [
        'title' => '🎥 Science Lab Titration Video Clip',
        'video_url' => 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
    ]);

    // Non-admin upload is blocked
    $nonAdminResponse = $this->post('/announcements', [
        'title' => '🎥 Unapproved Student Reel',
        'content' => 'Student video.',
        'category' => 'moment',
        'audience_type' => 'ALL',
        'video_url' => 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4',
        'author_name' => 'Kofi Annan Jr.',
        'author_role' => 'Student',
    ]);

    $nonAdminResponse->assertSessionHasErrors(['video_url']);
    $this->assertDatabaseMissing('announcements', [
        'title' => '🎥 Unapproved Student Reel',
    ]);
});
