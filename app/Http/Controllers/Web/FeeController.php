<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\FeeCategory;
use App\Models\FeeInvoice;
use App\Models\Payment;
use App\Models\SchoolLevel;
use App\Models\SmsBroadcastLog;
use App\Models\User;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Inertia\Response;

class FeeController extends Controller
{
    /**
     * Display fee structures, student invoices, and payment simulator.
     */
    public function index(Request $request): Response
    {
        $schoolLevels = SchoolLevel::where('is_active', true)->orderBy('display_order')->get();
        $categories = FeeCategory::all();

        $invoices = FeeInvoice::with(['student.user', 'student.latestEnrollment.section.schoolClass', 'payments'])
            ->get()
            ->map(function ($inv) {
                return [
                    'id' => $inv->id,
                    'invoice_number' => $inv->invoice_number,
                    'student_name' => $inv->student->user->name,
                    'admission_no' => $inv->student->admission_number,
                    'class_name' => $inv->student->latestEnrollment?->section?->schoolClass?->name ?? 'SHS 2',
                    'total_amount' => (float) $inv->total_amount,
                    'discount_amount' => (float) $inv->discount_amount,
                    'paid_amount' => (float) $inv->paid_amount,
                    'balance_due' => max(0, (float) ($inv->total_amount - $inv->discount_amount - $inv->paid_amount)),
                    'status' => $inv->status,
                    'due_date' => $inv->due_date?->format('M d, Y') ?? 'Mar 31, 2026',
                    'payments' => $inv->payments->map(fn ($p) => [
                        'id' => $p->id,
                        'ref' => $p->transaction_ref,
                        'amount' => (float) $p->amount,
                        'method' => $p->payment_method,
                        'date' => $p->payment_date->format('M d, Y'),
                    ]),
                ];
            });

        return Inertia::render('Fees/Index', [
            'invoices' => $invoices,
            'categories' => $categories,
            'schoolLevels' => $schoolLevels,
        ]);
    }

    /**
     * Simulate a Mobile Money (MTN MoMo / Telecel Cash) or Card payment.
     */
    public function simulatePayment(Request $request): RedirectResponse
    {
        $validated = $request->validate([
            'fee_invoice_id' => 'required|exists:fee_invoices,id',
            'amount' => 'required|numeric|min:1',
            'network' => 'required|string|in:MTN,TELECEL,AT_MONEY,CARD',
            'phone_number' => 'required|string|min:9|max:25',
            'payer_name' => 'required|string|max:80',
        ]);

        $invoice = FeeInvoice::with('student.user')->findOrFail($validated['fee_invoice_id']);
        $studentName = $invoice->student->user->name;
        $admNo = $invoice->student->admission_number;

        $txRef = 'MOMO-GH-2026-'.rand(1000, 9999);
        $method = match ($validated['network']) {
            'MTN' => 'momo_mtn',
            'TELECEL' => 'momo_telecel',
            'AT_MONEY' => 'momo_at',
            default => 'card',
        };

        $adminUser = User::first();

        Payment::create([
            'fee_invoice_id' => $invoice->id,
            'transaction_ref' => $txRef,
            'amount' => $validated['amount'],
            'payment_method' => $method,
            'payment_date' => now(),
            'received_by' => $adminUser?->id,
            'status' => 'completed',
            'notes' => "Instant Mobile Money payment via {$validated['network']} by {$validated['payer_name']} ({$validated['phone_number']})",
        ]);

        $newPaid = (float) $invoice->paid_amount + (float) $validated['amount'];
        $invoice->paid_amount = $newPaid;
        $invoice->status = $newPaid >= ((float) $invoice->total_amount - (float) $invoice->discount_amount) ? 'paid' : 'partially_paid';
        $invoice->save();

        // Automatically record SMS receipt in broadcast logs
        SmsBroadcastLog::create([
            'sender_id' => 'MMEREDANE',
            'recipient_name' => "{$validated['payer_name']} (Payer)",
            'phone_number' => $validated['phone_number'],
            'message_type' => 'payment_receipt',
            'message' => 'MMEREDANE ESTATE: Payment of GH₵'.number_format($validated['amount'], 2)." received via {$validated['network']} MoMo for {$studentName} ({$admNo}). Ref: {$txRef}. Thank you!",
            'status' => 'delivered',
            'cost_pesewas' => 4,
            'sent_by' => $adminUser?->id,
            'sent_at' => now(),
        ]);

        return redirect()->back()->with('success', 'Payment of GH₵'.number_format($validated['amount'], 2)." confirmed via {$validated['network']}! Instant SMS receipt dispatched.");
    }
}
