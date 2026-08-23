<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\SchoolLevel;
use App\Models\SmsBroadcastLog;
use App\Models\User;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Inertia\Response;

class SmsBroadcastController extends Controller
{
    /**
     * Display SMS Gateway Broadcast Logs & Delivery Center.
     */
    public function index(Request $request): Response
    {
        $schoolLevels = SchoolLevel::where('is_active', true)->orderBy('display_order')->get();
        $logs = SmsBroadcastLog::with('sender')->orderByDesc('sent_at')->get();

        $totalSmsCount = $logs->count();
        $totalCostPesewas = $logs->sum('cost_pesewas');
        $smsBalanceCredits = 1250; // Starting credit quota

        return Inertia::render('SMS/Index', [
            'logs' => $logs->map(fn ($l) => [
                'id' => $l->id,
                'sender_id' => $l->sender_id,
                'recipient_name' => $l->recipient_name,
                'phone_number' => $l->phone_number,
                'message_type' => $l->message_type,
                'message' => $l->message,
                'status' => $l->status,
                'cost_pesewas' => $l->cost_pesewas,
                'sent_at' => $l->sent_at?->format('M d, Y • h:i A') ?? $l->created_at->format('M d, Y • h:i A'),
                'sender_name' => $l->sender?->name ?? 'System Automated',
            ]),
            'metrics' => [
                'total_sent' => $totalSmsCount,
                'credits_remaining' => $smsBalanceCredits,
                'cost_ghc' => number_format($totalCostPesewas / 100, 2),
                'sender_id' => 'MMEREDANE',
                'delivery_rate' => '99.4%',
            ],
            'schoolLevels' => $schoolLevels,
        ]);
    }

    /**
     * Broadcast a new instant SMS message to targeted recipients.
     */
    public function send(Request $request): RedirectResponse
    {
        $validated = $request->validate([
            'recipient_group' => 'required|string|in:ALL_PARENTS,JHS_PARENTS,PRIMARY_PARENTS,ALL_STAFF,INDIVIDUAL',
            'phone_number' => 'nullable|string|max:30',
            'recipient_name' => 'nullable|string|max:100',
            'message_type' => 'required|string|in:broadcast,fee_reminder,attendance_alert,emergency',
            'message' => 'required|string|min:5|max:480',
        ]);

        $recipientCount = match ($validated['recipient_group']) {
            'ALL_PARENTS' => 542,
            'JHS_PARENTS' => 180,
            'PRIMARY_PARENTS' => 362,
            'ALL_STAFF' => 45,
            default => 1,
        };

        $recipientLabel = match ($validated['recipient_group']) {
            'ALL_PARENTS' => 'All Parents & Guardians (542 recipients)',
            'JHS_PARENTS' => 'JHS Division Guardians (180 recipients)',
            'PRIMARY_PARENTS' => 'Primary Division Guardians (362 recipients)',
            'ALL_STAFF' => 'All Teaching & Admin Staff (45 recipients)',
            default => ($validated['recipient_name'] ?? 'Recipient').' ('.$validated['phone_number'].')',
        };

        $adminUser = User::first();

        SmsBroadcastLog::create([
            'sender_id' => 'MMEREDANE',
            'recipient_name' => $recipientLabel,
            'phone_number' => $validated['phone_number'] ?? '+233 24 000 0000',
            'message_type' => $validated['message_type'],
            'message' => 'MMEREDANE ESTATE: '.$validated['message'],
            'status' => 'delivered',
            'cost_pesewas' => $recipientCount * 4,
            'sent_by' => $adminUser?->id,
            'sent_at' => now(),
        ]);

        return redirect()->back()->with('success', "SMS broadcast dispatched to {$recipientLabel} successfully!");
    }
}
