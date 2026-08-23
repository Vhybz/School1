<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\ParentProfile;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Inertia\Response;

class ParentController extends Controller
{
    public function index(Request $request): Response
    {
        $parents = ParentProfile::with(['user', 'students.user', 'students.latestEnrollment.section.schoolClass'])
            ->get()
            ->map(function ($p) {
                return [
                    'id' => $p->id,
                    'name' => $p->user->name,
                    'email' => $p->user->email,
                    'phone' => $p->user->phone ?? '+233 24 100 0006',
                    'avatar' => $p->user->avatar_url ?? 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=150&auto=format&fit=crop&q=80',
                    'relationship' => $p->relationship_type,
                    'occupation' => $p->occupation ?? 'Parent',
                    'address' => $p->address ?? 'Accra, Ghana',
                    'wards' => $p->students->map(fn ($s) => [
                        'name' => $s->user->name,
                        'admission_no' => $s->admission_number,
                        'class' => $s->latestEnrollment?->section?->schoolClass?->name ?? 'SHS 2',
                    ]),
                ];
            });

        return Inertia::render('Parents/Index', [
            'parents' => $parents,
        ]);
    }
}
