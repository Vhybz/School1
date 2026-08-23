<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\Announcement;
use App\Models\SchoolLevel;
use App\Models\User;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Inertia\Response;

class AnnouncementController extends Controller
{
    /**
     * Display the school community feed and posts noticeboard.
     */
    public function index(Request $request): Response
    {
        $schoolLevels = SchoolLevel::where('is_active', true)->orderBy('display_order')->get();

        $announcements = Announcement::with(['author', 'schoolLevel'])
            ->orderByDesc('is_pinned')
            ->orderByDesc('created_at')
            ->get()
            ->map(function ($a) {
                return [
                    'id' => $a->id,
                    'title' => $a->title,
                    'content' => $a->content,
                    'category' => $a->category ?? 'announcement',
                    'audience' => $a->audience_type,
                    'level' => $a->schoolLevel?->code ?? 'ALL',
                    'is_pinned' => (bool) $a->is_pinned,
                    'likes_count' => (int) ($a->likes_count ?? 0),
                    'comments' => $a->comments_data ?? [],
                    'image_url' => $a->image_url,
                    'video_url' => $a->video_url,
                    'date' => $a->created_at->format('M d, Y • h:i A'),
                    'author' => [
                        'name' => $a->author?->name ?? 'Mmeredane Administration',
                        'role' => $a->author?->role ?? 'admin',
                        'avatar_url' => $a->author?->avatar_url ?? 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150&auto=format&fit=crop&q=80',
                    ],
                ];
            });

        return Inertia::render('Announcements/Index', [
            'announcements' => $announcements,
            'schoolLevels' => $schoolLevels,
        ]);
    }

    /**
     * Store a new school post / community bulletin.
     */
    public function store(Request $request): RedirectResponse
    {
        $validated = $request->validate([
            'title' => 'required|string|max:150',
            'content' => 'required|string|min:5|max:2000',
            'category' => 'required|string|in:announcement,achievement,homework,sports,moment,general',
            'audience_type' => 'required|string|in:ALL,PRIMARY,JHS,SHS,TEACHERS,PARENTS',
            'image_url' => 'nullable|string|max:500',
            'video_url' => 'nullable|string|max:500',
            'is_pinned' => 'nullable|boolean',
            'author_name' => 'nullable|string|max:80',
            'author_role' => 'nullable|string|max:40',
            'author_avatar' => 'nullable|string|max:255',
        ]);

        if (! empty($validated['video_url'])) {
            $role = strtolower($validated['author_role'] ?? 'teacher');
            $isAdmin = in_array($role, ['super_admin', 'admin', 'principal', 'headmaster'])
                || (auth()->check() && in_array(auth()->user()->role?->value, ['super_admin', 'admin', 'principal']));

            if (! $isAdmin) {
                return redirect()->back()->withErrors(['video_url' => 'Only school administrators and headmasters are authorized to upload video clips.']);
            }
        }

        $adminUser = User::first();

        Announcement::create([
            'title' => $validated['title'],
            'content' => $validated['content'],
            'category' => $validated['category'],
            'audience_type' => $validated['audience_type'],
            'image_url' => $validated['image_url'] ?? null,
            'video_url' => $validated['video_url'] ?? null,
            'is_pinned' => $validated['is_pinned'] ?? false,
            'likes_count' => 1,
            'comments_data' => [],
            'published_at' => now(),
            'created_by' => $adminUser?->id,
        ]);

        return redirect()->back()->with('success', 'Post published to school community feed!');
    }

    /**
     * Like a post.
     */
    public function like(Announcement $announcement): RedirectResponse
    {
        $announcement->increment('likes_count');

        return redirect()->back();
    }

    /**
     * Comment on a school post.
     */
    public function comment(Request $request, Announcement $announcement): RedirectResponse
    {
        $validated = $request->validate([
            'text' => 'required|string|min:1|max:500',
            'user_name' => 'required|string|max:80',
            'role' => 'nullable|string|max:40',
            'avatar_url' => 'nullable|string|max:255',
        ]);

        $comments = $announcement->comments_data ?? [];
        $newComment = [
            'id' => count($comments) + 1,
            'user_name' => $validated['user_name'],
            'role' => $validated['role'] ?? 'Member',
            'avatar_url' => $validated['avatar_url'] ?? 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150&auto=format&fit=crop&q=80',
            'text' => $validated['text'],
            'created_at' => 'Just now',
        ];

        $comments[] = $newComment;
        $announcement->comments_data = $comments;
        $announcement->save();

        return redirect()->back()->with('success', 'Comment added.');
    }
}
