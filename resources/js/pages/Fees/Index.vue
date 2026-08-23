<script setup lang="ts">
import { ref, computed } from 'vue';
import { Head, router } from '@inertiajs/vue3';
import AppLayout from '@/layouts/AppLayout.vue';
import Card from '@/components/ui/Card.vue';
import Badge from '@/components/ui/Badge.vue';
import Button from '@/components/ui/Button.vue';
import Input from '@/components/ui/Input.vue';
import Modal from '@/components/ui/Modal.vue';
import Select from '@/components/ui/Select.vue';
import {
    CreditCard,
    DollarSign,
    Plus,
    Receipt,
    Download,
    CheckCircle2,
    Smartphone,
    ArrowUpRight,
    TrendingUp,
    ShieldCheck,
    Search,
    SlidersHorizontal,
    Send,
    MessageSquare,
    Clock,
    RefreshCw,
} from 'lucide-vue-next';

interface InvoiceItem {
    id: number;
    invoice_number: string;
    student_name: string;
    admission_no: string;
    class_name: string;
    total_amount: number;
    discount_amount: number;
    paid_amount: number;
    balance_due: number;
    status: string;
    due_date: string;
    payments: { id: number; ref: string; amount: number; method: string; date: string }[];
}

interface Props {
    invoices: InvoiceItem[];
    categories: any[];
    schoolLevels: any[];
}

const props = defineProps<Props>();

const searchQuery = ref('');
const filterStatus = ref('ALL');
const isMomoModalOpen = ref(false);
const selectedInvoice = ref<InvoiceItem | null>(null);

const momoForm = ref({
    fee_invoice_id: 0,
    network: 'MTN',
    phone_number: '+233 24 100 0006',
    payer_name: 'David Annan',
    amount: 0,
});

const isProcessingMomo = ref(false);
const momoSuccessStep = ref(false);
const lastTransactionRef = ref('');

const toastMessage = ref('');
const showToast = ref(false);

const triggerToast = (msg: string) => {
    toastMessage.value = msg;
    showToast.value = true;
    setTimeout(() => (showToast.value = false), 4000);
};

const openMomoPayment = (inv?: InvoiceItem) => {
    const target = inv || props.invoices.find((i) => i.balance_due > 0) || props.invoices[0];
    if (target) {
        selectedInvoice.value = target;
        momoForm.value.fee_invoice_id = target.id;
        momoForm.value.amount = target.balance_due > 0 ? target.balance_due : 250;
        momoForm.value.payer_name = target.student_name.split(' ')[0] + ' Guardian';
    }
    momoSuccessStep.value = false;
    isMomoModalOpen.value = true;
};

const executeMomoPayment = () => {
    isProcessingMomo.value = true;
    setTimeout(() => {
        router.post('/fees/simulate-payment', {
            fee_invoice_id: momoForm.value.fee_invoice_id,
            network: momoForm.value.network,
            phone_number: momoForm.value.phone_number,
            payer_name: momoForm.value.payer_name,
            amount: momoForm.value.amount,
        }, {
            onSuccess: () => {
                isProcessingMomo.value = false;
                lastTransactionRef.value = 'MOMO-GH-2026-' + Math.floor(1000 + Math.random() * 9000);
                momoSuccessStep.value = true;
                triggerToast(`GH₵${momoForm.value.amount} MoMo payment processed! Instant SMS receipt sent.`);
            },
            onError: () => {
                isProcessingMomo.value = false;
            },
        });
    }, 1200);
};

const filteredInvoices = computed(() => {
    return props.invoices.filter((inv) => {
        const matchesSearch =
            inv.student_name.toLowerCase().includes(searchQuery.value.toLowerCase()) ||
            inv.admission_no.toLowerCase().includes(searchQuery.value.toLowerCase()) ||
            inv.invoice_number.toLowerCase().includes(searchQuery.value.toLowerCase());
        const matchesStatus = filterStatus.value === 'ALL' || inv.status === filterStatus.value;
        return matchesSearch && matchesStatus;
    });
});

const totalBilled = computed(() => props.invoices.reduce((sum, i) => sum + i.total_amount, 0));
const totalCollected = computed(() => props.invoices.reduce((sum, i) => sum + i.paid_amount, 0));
const totalOutstanding = computed(() => props.invoices.reduce((sum, i) => sum + i.balance_due, 0));
const recoveryRate = computed(() => (totalBilled.value > 0 ? ((totalCollected.value / totalBilled.value) * 100).toFixed(1) : '0'));
</script>

<template>
    <AppLayout title="Fee Management & Billing Ledger">
        <Head title="Fees & Invoicing - Mmeredane Estate JHS & Primary" />

        <!-- Floating Toast -->
        <Transition
            enter-active-class="transition duration-200 ease-out"
            enter-from-class="transform translate-y-2 opacity-0"
            enter-to-class="transform translate-y-0 opacity-100"
            leave-active-class="transition duration-150 ease-in"
            leave-from-class="transform translate-y-0 opacity-100"
            leave-to-class="transform translate-y-2 opacity-0"
        >
            <div
                v-if="showToast"
                class="fixed bottom-6 right-6 z-50 flex items-center gap-3 bg-slate-900 text-white px-5 py-3.5 rounded-none shadow-2xl border border-slate-700"
            >
                <CheckCircle2 class="w-5 h-5 text-emerald-400 shrink-0" />
                <span class="text-xs sm:text-sm font-semibold">{{ toastMessage }}</span>
            </div>
        </Transition>

        <div class="max-w-7xl mx-auto space-y-6">
            <!-- Header Banner -->
            <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4 pb-2 border-b border-slate-200 dark:border-slate-800">
                <div>
                    <div class="flex items-center gap-2 mb-1">
                        <span class="inline-flex items-center px-2.5 py-0.5 text-xs font-semibold bg-emerald-100 text-emerald-800 dark:bg-emerald-950/60 dark:text-emerald-300 border border-emerald-200 dark:border-emerald-800">
                            Bursary & Accounts
                        </span>
                        <span class="text-xs text-slate-400 font-mono">TERM 2 BILLING</span>
                    </div>
                    <h1 class="text-2xl sm:text-3xl font-bold tracking-tight text-slate-900 dark:text-white font-display">
                        Fee Management & MoMo Payment Simulator
                    </h1>
                    <p class="text-xs sm:text-sm text-slate-500 dark:text-slate-400 mt-0.5">
                        Tuition structures, boarding levies, automated MTN MoMo & Telecel collections, and instant SMS receipts.
                    </p>
                </div>

                <div class="flex flex-wrap items-center gap-2.5 shrink-0">
                    <Button
                        variant="outline"
                        size="sm"
                        class="rounded-none shadow-xs border-amber-300 text-amber-800 dark:text-amber-300 bg-amber-50/50 dark:bg-amber-950/30"
                        @click="openMomoPayment()"
                    >
                        <template #prefix><Smartphone class="w-4 h-4 text-amber-600" /></template>
                        ⚡ Simulate MoMo Payment
                    </Button>
                    <Button variant="primary" size="sm" class="rounded-none shadow-xs">
                        <template #prefix><Plus class="w-4 h-4" /></template>
                        Create Invoice Batch
                    </Button>
                </div>
            </div>

            <!-- Financial Telemetry 4 Cards (in Ghana Cedis) -->
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-5">
                <!-- Total Invoiced -->
                <Card hoverable class="relative overflow-hidden group">
                    <div class="flex items-start justify-between">
                        <div>
                            <p class="text-xs font-semibold text-slate-500 uppercase tracking-wider">
                                Total Term Billed
                            </p>
                            <h3 class="text-2xl sm:text-3xl font-bold font-display text-slate-900 dark:text-white mt-1.5 tabular-nums">
                                GH₵{{ totalBilled.toLocaleString() }}
                            </h3>
                        </div>
                        <div class="w-12 h-12 rounded-none bg-indigo-50 dark:bg-indigo-950/60 text-indigo-600 flex items-center justify-center transition-transform group-hover:scale-110 shadow-xs">
                            <Receipt class="w-6 h-6" />
                        </div>
                    </div>
                    <div class="mt-4 pt-3 border-t border-slate-100 dark:border-slate-800 flex items-center justify-between text-xs text-slate-400">
                        <span>{{ invoices.length }} Active Invoices</span>
                        <span class="text-indigo-600 font-mono font-bold">100% Invoiced</span>
                    </div>
                </Card>

                <!-- Collected -->
                <Card hoverable class="relative overflow-hidden group">
                    <div class="flex items-start justify-between">
                        <div>
                            <p class="text-xs font-semibold text-slate-500 uppercase tracking-wider">
                                Total Recovered (Paid)
                            </p>
                            <h3 class="text-2xl sm:text-3xl font-bold font-display text-emerald-600 dark:text-emerald-400 mt-1.5 tabular-nums">
                                GH₵{{ totalCollected.toLocaleString() }}
                            </h3>
                        </div>
                        <div class="w-12 h-12 rounded-none bg-emerald-50 dark:bg-emerald-950/60 text-emerald-600 flex items-center justify-center transition-transform group-hover:scale-110 shadow-xs">
                            <CreditCard class="w-6 h-6" />
                        </div>
                    </div>
                    <div class="mt-4 pt-3 border-t border-slate-100 dark:border-slate-800 flex items-center justify-between text-xs">
                        <span class="text-emerald-600 font-bold flex items-center gap-1">
                            <TrendingUp class="w-3.5 h-3.5" />
                            {{ recoveryRate }}% Collected
                        </span>
                        <Badge variant="success" size="sm">Optimal</Badge>
                    </div>
                </Card>

                <!-- Outstanding Debt -->
                <Card hoverable class="relative overflow-hidden group">
                    <div class="flex items-start justify-between">
                        <div>
                            <p class="text-xs font-semibold text-slate-500 uppercase tracking-wider">
                                Outstanding Balance
                            </p>
                            <h3 class="text-2xl sm:text-3xl font-bold font-display text-rose-500 mt-1.5 tabular-nums">
                                GH₵{{ totalOutstanding.toLocaleString() }}
                            </h3>
                        </div>
                        <div class="w-12 h-12 rounded-none bg-rose-50 dark:bg-rose-950/60 text-rose-600 flex items-center justify-center transition-transform group-hover:scale-110 shadow-xs">
                            <DollarSign class="w-6 h-6" />
                        </div>
                    </div>
                    <div class="mt-4 pt-3 border-t border-slate-100 dark:border-slate-800 flex items-center justify-between text-xs text-slate-400">
                        <span class="text-rose-500 font-semibold">SMS Reminders Active</span>
                        <span class="text-slate-400">Due Mar 31</span>
                    </div>
                </Card>

                <!-- MoMo Gateway Health -->
                <Card hoverable class="relative overflow-hidden group">
                    <div class="flex items-start justify-between">
                        <div>
                            <p class="text-xs font-semibold text-slate-500 uppercase tracking-wider">
                                Mobile Money Gateway
                            </p>
                            <h3 class="text-2xl sm:text-3xl font-bold font-display text-slate-900 dark:text-white mt-1.5">
                                MTN & Telecel
                            </h3>
                        </div>
                        <div class="w-12 h-12 rounded-none bg-amber-50 dark:bg-amber-950/60 text-amber-600 flex items-center justify-center transition-transform group-hover:scale-110 shadow-xs">
                            <Smartphone class="w-6 h-6" />
                        </div>
                    </div>
                    <div class="mt-4 pt-3 border-t border-slate-100 dark:border-slate-800 flex items-center justify-between text-xs">
                        <span class="text-emerald-600 font-bold flex items-center gap-1">
                            <ShieldCheck class="w-3.5 h-3.5" />
                            Instant SMS Receipts
                        </span>
                        <span class="text-[10px] font-mono text-slate-400">4 Pesewas/SMS</span>
                    </div>
                </Card>
            </div>

            <!-- Invoices Table & Filters -->
            <Card class="!p-0 overflow-hidden">
                <!-- Search & Filters -->
                <div class="p-4 border-b border-slate-200 dark:border-slate-800 flex flex-col sm:flex-row sm:items-center justify-between gap-3 bg-slate-50/50 dark:bg-slate-900/50">
                    <div class="relative flex-1 max-w-sm">
                        <Search class="w-4 h-4 text-slate-400 absolute left-3 top-1/2 -translate-y-1/2" />
                        <input
                            v-model="searchQuery"
                            type="text"
                            placeholder="Search by student name, admission no, invoice..."
                            class="w-full pl-9 pr-4 py-2 text-xs rounded-none border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 text-slate-800 dark:text-slate-100 focus:outline-none focus:ring-1 focus:ring-indigo-500"
                        />
                    </div>

                    <div class="flex items-center gap-2">
                        <select
                            v-model="filterStatus"
                            class="px-3 py-2 text-xs rounded-none border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 text-slate-800 dark:text-slate-100 font-medium"
                        >
                            <option value="ALL">All Payment Statuses</option>
                            <option value="paid">Fully Paid</option>
                            <option value="partially_paid">Partially Paid</option>
                            <option value="unpaid">Unpaid / Overdue</option>
                        </select>
                    </div>
                </div>

                <div class="overflow-x-auto">
                    <table class="w-full text-left text-xs sm:text-sm">
                        <thead class="bg-slate-50 dark:bg-slate-800/80 border-b border-slate-200 dark:border-slate-800 text-[11px] font-bold text-slate-500 uppercase tracking-wider">
                            <tr>
                                <th class="py-3.5 px-6">Invoice #</th>
                                <th class="py-3.5 px-4">Student</th>
                                <th class="py-3.5 px-4">Class</th>
                                <th class="py-3.5 px-4">Total Amount</th>
                                <th class="py-3.5 px-4">Paid</th>
                                <th class="py-3.5 px-4">Balance Due</th>
                                <th class="py-3.5 px-4">Status</th>
                                <th class="py-3.5 px-6 text-right">Actions</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-slate-100 dark:divide-slate-800">
                            <tr v-for="inv in filteredInvoices" :key="inv.id" class="hover:bg-slate-50/50">
                                <td class="py-4 px-6 font-mono font-semibold text-indigo-600 dark:text-indigo-400">
                                    {{ inv.invoice_number }}
                                </td>
                                <td class="py-4 px-4">
                                    <p class="font-bold text-slate-900 dark:text-white">{{ inv.student_name }}</p>
                                    <span class="text-[11px] text-slate-400 font-mono">{{ inv.admission_no }}</span>
                                </td>
                                <td class="py-4 px-4 text-slate-600 dark:text-slate-300 font-medium">{{ inv.class_name }}</td>
                                <td class="py-4 px-4 font-mono font-bold text-slate-900 dark:text-white">
                                    GH₵{{ inv.total_amount.toLocaleString() }}
                                </td>
                                <td class="py-4 px-4 font-mono font-bold text-emerald-600">
                                    GH₵{{ inv.paid_amount.toLocaleString() }}
                                </td>
                                <td class="py-4 px-4 font-mono font-bold text-rose-500">
                                    GH₵{{ inv.balance_due.toLocaleString() }}
                                </td>
                                <td class="py-4 px-4">
                                    <Badge :variant="inv.status === 'paid' ? 'success' : inv.status === 'partially_paid' ? 'warning' : 'danger'" size="sm">
                                        {{ inv.status.replace('_', ' ').toUpperCase() }}
                                    </Badge>
                                </td>
                                <td class="py-4 px-6 text-right space-x-2">
                                    <Button
                                        v-if="inv.balance_due > 0"
                                        variant="outline"
                                        size="xs"
                                        class="rounded-none border-amber-300 text-amber-800 dark:text-amber-300 hover:bg-amber-50"
                                        @click="openMomoPayment(inv)"
                                    >
                                        <template #prefix><Smartphone class="w-3.5 h-3.5 text-amber-600" /></template>
                                        Pay MoMo
                                    </Button>
                                    <Button
                                        variant="ghost"
                                        size="xs"
                                        title="Print Official Digital Receipt"
                                        @click="triggerToast(`Receipt #${inv.invoice_number} generated for ${inv.student_name}`)"
                                    >
                                        <Receipt class="w-4 h-4 text-slate-500 hover:text-indigo-600" />
                                    </Button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </Card>

            <!-- Modal: Mobile Money (MoMo) Interactive Payment Simulator -->
            <Modal
                :show="isMomoModalOpen"
                title="⚡ Mobile Money (MoMo) Payment Simulator"
                description="Process simulated payments via MTN Mobile Money, Telecel Cash, or Card with instant SMS receipts"
                max-width="lg"
                @close="isMomoModalOpen = false"
            >
                <div v-if="momoSuccessStep" class="space-y-4 text-center py-4">
                    <div class="w-16 h-16 bg-emerald-100 dark:bg-emerald-950/80 text-emerald-600 rounded-none mx-auto flex items-center justify-center">
                        <CheckCircle2 class="w-8 h-8" />
                    </div>
                    <div class="space-y-1">
                        <h3 class="text-lg font-bold text-slate-900 dark:text-white">
                            Payment Confirmed Successfully!
                        </h3>
                        <p class="text-xs text-slate-500">
                            Transaction Reference: <span class="font-mono font-bold text-slate-900 dark:text-white">{{ lastTransactionRef }}</span>
                        </p>
                    </div>

                    <div class="p-3.5 bg-slate-50 dark:bg-slate-900 border border-slate-200 dark:border-slate-700 text-left space-y-2 text-xs">
                        <div class="flex items-center justify-between pb-1.5 border-b border-slate-200 dark:border-slate-800">
                            <span class="text-slate-500">Student:</span>
                            <span class="font-bold text-slate-900 dark:text-white">{{ selectedInvoice?.student_name }}</span>
                        </div>
                        <div class="flex items-center justify-between pb-1.5 border-b border-slate-200 dark:border-slate-800">
                            <span class="text-slate-500">Amount Paid:</span>
                            <span class="font-mono font-bold text-emerald-600">GH₵{{ momoForm.amount.toFixed(2) }}</span>
                        </div>
                        <div class="flex items-center justify-between">
                            <span class="text-slate-500">SMS Receipt Sent:</span>
                            <span class="font-mono font-semibold text-indigo-600">{{ momoForm.phone_number }}</span>
                        </div>
                    </div>
                </div>

                <form v-else class="space-y-4" @submit.prevent="executeMomoPayment">
                    <!-- Invoice Selector -->
                    <div class="space-y-1">
                        <label class="block text-xs font-bold uppercase tracking-wider text-slate-700 dark:text-slate-300">
                            Student Invoice
                        </label>
                        <select
                            v-model="momoForm.fee_invoice_id"
                            class="w-full px-3 py-2 text-xs sm:text-sm rounded-none border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-900 text-slate-900 dark:text-white"
                            required
                        >
                            <option v-for="inv in invoices" :key="inv.id" :value="inv.id">
                                {{ inv.student_name }} ({{ inv.admission_no }}) — Bal: GH₵{{ inv.balance_due.toLocaleString() }}
                            </option>
                        </select>
                    </div>

                    <!-- Mobile Money Network Selector -->
                    <div class="space-y-1.5">
                        <label class="block text-xs font-bold uppercase tracking-wider text-slate-700 dark:text-slate-300">
                            Select Payment Channel
                        </label>
                        <div class="grid grid-cols-4 gap-2">
                            <button
                                v-for="net in [
                                    { id: 'MTN', name: 'MTN MoMo', color: 'border-amber-400 bg-amber-50 text-amber-900' },
                                    { id: 'TELECEL', name: 'Telecel', color: 'border-rose-400 bg-rose-50 text-rose-900' },
                                    { id: 'AT_MONEY', name: 'AT Money', color: 'border-blue-400 bg-blue-50 text-blue-900' },
                                    { id: 'CARD', name: 'Bank Card', color: 'border-indigo-400 bg-indigo-50 text-indigo-900' },
                                ]"
                                :key="net.id"
                                type="button"
                                :class="[
                                    'p-2.5 text-center text-xs font-bold border transition-all rounded-none',
                                    momoForm.network === net.id
                                        ? `${net.color} ring-2 ring-indigo-500`
                                        : 'border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-900 text-slate-700 dark:text-slate-300',
                                ]"
                                @click="momoForm.network = net.id"
                            >
                                {{ net.name }}
                            </button>
                        </div>
                    </div>

                    <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                        <Input
                            v-model="momoForm.payer_name"
                            label="Payer / Guardian Name"
                            placeholder="e.g. David Annan"
                            type="text"
                            required
                        />

                        <Input
                            v-model="momoForm.phone_number"
                            label="MoMo Mobile Number"
                            placeholder="+233 24 100 0006"
                            type="text"
                            required
                        />
                    </div>

                    <Input
                        v-model="momoForm.amount"
                        label="Payment Amount (GH₵)"
                        type="number"
                        min="1"
                        step="0.5"
                        required
                    />

                    <!-- Simulated USSD Prompt Preview Box -->
                    <div class="p-3 bg-amber-50 dark:bg-amber-950/40 border border-amber-200 dark:border-amber-800 text-xs space-y-1">
                        <span class="font-bold text-amber-900 dark:text-amber-200 flex items-center gap-1">
                            <Smartphone class="w-3.5 h-3.5" />
                            Simulated Phone USSD Prompt Preview:
                        </span>
                        <p class="font-mono text-[11px] text-amber-800 dark:text-amber-300 bg-amber-100/70 dark:bg-amber-900/40 p-2 border border-amber-300 dark:border-amber-700">
                            "Authorize payment of GH₵{{ Number(momoForm.amount || 0).toFixed(2) }} to MMEREDANE ESTATE from {{ momoForm.phone_number }}? Enter MoMo PIN: ****"
                        </p>
                    </div>
                </form>

                <template #footer>
                    <div v-if="momoSuccessStep" class="w-full flex justify-end">
                        <Button variant="primary" size="sm" @click="isMomoModalOpen = false">Done</Button>
                    </div>
                    <div v-else class="flex items-center justify-end gap-2">
                        <Button variant="ghost" size="sm" @click="isMomoModalOpen = false">Cancel</Button>
                        <Button variant="primary" size="sm" :loading="isProcessingMomo" @click="executeMomoPayment">
                            <template #prefix><Smartphone class="w-4 h-4" /></template>
                            Confirm MoMo Payment
                        </Button>
                    </div>
                </template>
            </Modal>
        </div>
    </AppLayout>
</template>
