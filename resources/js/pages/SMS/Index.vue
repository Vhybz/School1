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
    MessageSquare,
    Send,
    Radio,
    CheckCircle2,
    Clock,
    AlertCircle,
    Search,
    SlidersHorizontal,
    Plus,
    CreditCard,
    DollarSign,
    Users,
    Sparkles,
} from 'lucide-vue-next';

interface SmsLogItem {
    id: number;
    sender_id: string;
    recipient_name: string;
    phone_number: string;
    message_type: string;
    message: string;
    status: string;
    cost_pesewas: number;
    sent_at: string;
    sender_name: string;
}

interface Props {
    logs: SmsLogItem[];
    metrics: {
        total_sent: number;
        credits_remaining: number;
        cost_ghc: string;
        sender_id: string;
        delivery_rate: string;
    };
    schoolLevels: any[];
}

const props = defineProps<Props>();

const searchQuery = ref('');
const filterType = ref('ALL');
const isComposeModalOpen = ref(false);

const composeForm = ref({
    recipient_group: 'ALL_PARENTS',
    phone_number: '',
    recipient_name: '',
    message_type: 'broadcast',
    message: '',
});

const isSendingSms = ref(false);
const toastMessage = ref('');
const showToast = ref(false);

const triggerToast = (msg: string) => {
    toastMessage.value = msg;
    showToast.value = true;
    setTimeout(() => (showToast.value = false), 4000);
};

const handleSendSms = () => {
    isSendingSms.value = true;
    router.post('/sms-broadcasts/send', composeForm.value, {
        onSuccess: () => {
            isSendingSms.value = false;
            isComposeModalOpen.value = false;
            triggerToast('SMS Broadcast dispatched successfully!');
            composeForm.value = {
                recipient_group: 'ALL_PARENTS',
                phone_number: '',
                recipient_name: '',
                message_type: 'broadcast',
                message: '',
            };
        },
        onError: () => {
            isSendingSms.value = false;
        },
    });
};

const characterCount = computed(() => composeForm.value.message.length);
const smsUnits = computed(() => Math.ceil((characterCount.value || 1) / 160));

const recipientCountEstimate = computed(() => {
    switch (composeForm.value.recipient_group) {
        case 'ALL_PARENTS':
            return 542;
        case 'JHS_PARENTS':
            return 180;
        case 'PRIMARY_PARENTS':
            return 362;
        case 'ALL_STAFF':
            return 45;
        default:
            return 1;
    }
});

const totalCreditsCost = computed(() => recipientCountEstimate.value * smsUnits.value);

const filteredLogs = computed(() => {
    return props.logs.filter((log) => {
        const matchesSearch =
            log.recipient_name.toLowerCase().includes(searchQuery.value.toLowerCase()) ||
            log.phone_number.toLowerCase().includes(searchQuery.value.toLowerCase()) ||
            log.message.toLowerCase().includes(searchQuery.value.toLowerCase());
        const matchesType = filterType.value === 'ALL' || log.message_type === filterType.value;
        return matchesSearch && matchesType;
    });
});

const messageTypeBadge = (type: string) => {
    switch (type) {
        case 'payment_receipt':
            return { label: '💳 Payment Receipt', variant: 'success' as const };
        case 'attendance_alert':
            return { label: '🕒 Roll Call Alert', variant: 'primary' as const };
        case 'fee_reminder':
            return { label: '⚠️ Fee Reminder', variant: 'warning' as const };
        default:
            return { label: '📢 General Broadcast', variant: 'purple' as const };
    }
};
</script>

<template>
    <AppLayout title="SMS Broadcast Gateway & Logs">
        <Head title="SMS Broadcast Gateway - Mmeredane Estate JHS & Primary" />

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
                        <span class="inline-flex items-center px-2.5 py-0.5 text-xs font-semibold bg-purple-100 text-purple-800 dark:bg-purple-950/60 dark:text-purple-300 border border-purple-200 dark:border-purple-800">
                            Ghana SMS Gateway
                        </span>
                        <span class="text-xs text-slate-400 font-mono">SENDER ID: {{ metrics.sender_id }}</span>
                    </div>
                    <h1 class="text-2xl sm:text-3xl font-bold tracking-tight text-slate-900 dark:text-white font-display">
                        SMS Broadcast Gateway & Delivery Logs
                    </h1>
                    <p class="text-xs sm:text-sm text-slate-500 dark:text-slate-400 mt-0.5">
                        Instant SMS notifications for fee payment receipts, morning roll call attendance, PTA meetings, and debt reminders.
                    </p>
                </div>

                <Button variant="primary" size="sm" class="rounded-none shadow-xs shrink-0" @click="isComposeModalOpen = true">
                    <template #prefix><Send class="w-4 h-4" /></template>
                    Compose SMS Broadcast
                </Button>
            </div>

            <!-- Top Telemetry (4 Cards) -->
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-5">
                <!-- Total SMS Sent -->
                <Card hoverable class="relative overflow-hidden group">
                    <div class="flex items-start justify-between">
                        <div>
                            <p class="text-xs font-semibold text-slate-500 uppercase tracking-wider">
                                Total SMS Dispatched
                            </p>
                            <h3 class="text-2xl sm:text-3xl font-bold font-display text-slate-900 dark:text-white mt-1.5 tabular-nums">
                                {{ metrics.total_sent.toLocaleString() }}
                            </h3>
                        </div>
                        <div class="w-12 h-12 rounded-none bg-purple-50 dark:bg-purple-950/60 text-purple-600 flex items-center justify-center transition-transform group-hover:scale-110 shadow-xs">
                            <MessageSquare class="w-6 h-6" />
                        </div>
                    </div>
                    <div class="mt-4 pt-3 border-t border-slate-100 dark:border-slate-800 flex items-center justify-between text-xs text-slate-400">
                        <span>All Channels</span>
                        <Badge variant="purple" size="sm">Active</Badge>
                    </div>
                </Card>

                <!-- SMS Credits Balance -->
                <Card hoverable class="relative overflow-hidden group">
                    <div class="flex items-start justify-between">
                        <div>
                            <p class="text-xs font-semibold text-slate-500 uppercase tracking-wider">
                                SMS Credits Balance
                            </p>
                            <h3 class="text-2xl sm:text-3xl font-bold font-display text-emerald-600 dark:text-emerald-400 mt-1.5 tabular-nums">
                                {{ metrics.credits_remaining.toLocaleString() }}
                            </h3>
                        </div>
                        <div class="w-12 h-12 rounded-none bg-emerald-50 dark:bg-emerald-950/60 text-emerald-600 flex items-center justify-center transition-transform group-hover:scale-110 shadow-xs">
                            <Radio class="w-6 h-6" />
                        </div>
                    </div>
                    <div class="mt-4 pt-3 border-t border-slate-100 dark:border-slate-800 flex items-center justify-between text-xs">
                        <span class="text-emerald-600 font-semibold">Ready for broadcasts</span>
                        <span class="text-slate-400 font-mono text-[11px]">4 Pesewas/SMS</span>
                    </div>
                </Card>

                <!-- Delivery Rate -->
                <Card hoverable class="relative overflow-hidden group">
                    <div class="flex items-start justify-between">
                        <div>
                            <p class="text-xs font-semibold text-slate-500 uppercase tracking-wider">
                                Delivery Success Rate
                            </p>
                            <h3 class="text-2xl sm:text-3xl font-bold font-display text-indigo-600 dark:text-indigo-400 mt-1.5 tabular-nums">
                                {{ metrics.delivery_rate }}
                            </h3>
                        </div>
                        <div class="w-12 h-12 rounded-none bg-indigo-50 dark:bg-indigo-950/60 text-indigo-600 flex items-center justify-center transition-transform group-hover:scale-110 shadow-xs">
                            <CheckCircle2 class="w-6 h-6" />
                        </div>
                    </div>
                    <div class="mt-4 pt-3 border-t border-slate-100 dark:border-slate-800 flex items-center justify-between text-xs text-slate-400">
                        <span>MTN, Telecel & AT</span>
                        <Badge variant="success" size="sm">High Speed</Badge>
                    </div>
                </Card>

                <!-- Sender ID Registered -->
                <Card hoverable class="relative overflow-hidden group">
                    <div class="flex items-start justify-between">
                        <div>
                            <p class="text-xs font-semibold text-slate-500 uppercase tracking-wider">
                                Official Sender ID
                            </p>
                            <h3 class="text-2xl sm:text-3xl font-bold font-display text-slate-900 dark:text-white mt-1.5 font-mono">
                                {{ metrics.sender_id }}
                            </h3>
                        </div>
                        <div class="w-12 h-12 rounded-none bg-amber-50 dark:bg-amber-950/60 text-amber-600 flex items-center justify-center transition-transform group-hover:scale-110 shadow-xs">
                            <Sparkles class="w-6 h-6" />
                        </div>
                    </div>
                    <div class="mt-4 pt-3 border-t border-slate-100 dark:border-slate-800 flex items-center justify-between text-xs text-slate-400">
                        <span>NCA Registered</span>
                        <Badge variant="primary" size="sm">Verified</Badge>
                    </div>
                </Card>
            </div>

            <!-- SMS Logs Table & Filters -->
            <Card class="!p-0 overflow-hidden">
                <!-- Search & Filters -->
                <div class="p-4 border-b border-slate-200 dark:border-slate-800 flex flex-col sm:flex-row sm:items-center justify-between gap-3 bg-slate-50/50 dark:bg-slate-900/50">
                    <div class="relative flex-1 max-w-sm">
                        <Search class="w-4 h-4 text-slate-400 absolute left-3 top-1/2 -translate-y-1/2" />
                        <input
                            v-model="searchQuery"
                            type="text"
                            placeholder="Search recipient, phone or SMS content..."
                            class="w-full pl-9 pr-4 py-2 text-xs rounded-none border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 text-slate-800 dark:text-slate-100 focus:outline-none focus:ring-1 focus:ring-indigo-500"
                        />
                    </div>

                    <div class="flex items-center gap-2">
                        <select
                            v-model="filterType"
                            class="px-3 py-2 text-xs rounded-none border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 text-slate-800 dark:text-slate-100 font-medium"
                        >
                            <option value="ALL">All Message Types</option>
                            <option value="payment_receipt">Payment Receipts</option>
                            <option value="attendance_alert">Roll Call Attendance</option>
                            <option value="fee_reminder">Fee Reminders</option>
                            <option value="broadcast">General Broadcasts</option>
                        </select>
                    </div>
                </div>

                <div class="overflow-x-auto">
                    <table class="w-full text-left text-xs sm:text-sm">
                        <thead class="bg-slate-50 dark:bg-slate-800/80 border-b border-slate-200 dark:border-slate-800 text-[11px] font-bold text-slate-500 uppercase tracking-wider">
                            <tr>
                                <th class="py-3.5 px-6">Recipient & Contact</th>
                                <th class="py-3.5 px-4">Message Category</th>
                                <th class="py-3.5 px-4">SMS Content Dispatched</th>
                                <th class="py-3.5 px-4">Status</th>
                                <th class="py-3.5 px-4">Cost</th>
                                <th class="py-3.5 px-6 text-right">Timestamp</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-slate-100 dark:divide-slate-800">
                            <tr v-for="log in filteredLogs" :key="log.id" class="hover:bg-slate-50/50">
                                <td class="py-4 px-6">
                                    <p class="font-bold text-slate-900 dark:text-white">{{ log.recipient_name }}</p>
                                    <span class="text-[11px] text-indigo-600 dark:text-indigo-400 font-mono">{{ log.phone_number }}</span>
                                </td>
                                <td class="py-4 px-4">
                                    <Badge :variant="messageTypeBadge(log.message_type).variant" size="sm">
                                        {{ messageTypeBadge(log.message_type).label }}
                                    </Badge>
                                </td>
                                <td class="py-4 px-4 max-w-md">
                                    <p class="text-xs text-slate-700 dark:text-slate-300 leading-relaxed font-sans line-clamp-2">
                                        {{ log.message }}
                                    </p>
                                </td>
                                <td class="py-4 px-4">
                                    <Badge :variant="log.status === 'delivered' ? 'success' : 'warning'" size="xs">
                                        {{ log.status.toUpperCase() }}
                                    </Badge>
                                </td>
                                <td class="py-4 px-4 font-mono font-bold text-slate-900 dark:text-white">
                                    {{ log.cost_pesewas }}p
                                </td>
                                <td class="py-4 px-6 text-right text-xs text-slate-400 font-mono">
                                    {{ log.sent_at }}
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </Card>

            <!-- Modal: Compose SMS Broadcast -->
            <Modal
                :show="isComposeModalOpen"
                title="📢 Compose SMS Broadcast"
                description="Send immediate SMS notices, payment alerts, or reminders to parents and staff"
                max-width="lg"
                @close="isComposeModalOpen = false"
            >
                <form class="space-y-4" @submit.prevent="handleSendSms">
                    <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                        <Select
                            v-model="composeForm.recipient_group"
                            label="Target Recipients"
                            :options="[
                                { value: 'ALL_PARENTS', label: 'All Parents & Guardians (542 recipients)' },
                                { value: 'JHS_PARENTS', label: 'JHS Division Guardians (180 recipients)' },
                                { value: 'PRIMARY_PARENTS', label: 'Primary Division Guardians (362 recipients)' },
                                { value: 'ALL_STAFF', label: 'All Teachers & Staff (45 recipients)' },
                                { value: 'INDIVIDUAL', label: 'Single Custom Number' },
                            ]"
                            required
                        />

                        <Select
                            v-model="composeForm.message_type"
                            label="Message Category"
                            :options="[
                                { value: 'broadcast', label: '📢 General Announcement' },
                                { value: 'fee_reminder', label: '⚠️ Fee Overdue Reminder' },
                                { value: 'attendance_alert', label: '🕒 Attendance Alert' },
                                { value: 'emergency', label: '🚨 Urgent Notice' },
                            ]"
                            required
                        />
                    </div>

                    <div v-if="composeForm.recipient_group === 'INDIVIDUAL'" class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                        <Input
                            v-model="composeForm.recipient_name"
                            label="Recipient Name"
                            placeholder="e.g. David Annan"
                            type="text"
                            required
                        />
                        <Input
                            v-model="composeForm.phone_number"
                            label="Phone Number"
                            placeholder="+233 24 100 0006"
                            type="text"
                            required
                        />
                    </div>

                    <div class="space-y-1">
                        <div class="flex items-center justify-between">
                            <label class="block text-xs font-bold uppercase tracking-wider text-slate-700 dark:text-slate-300">
                                SMS Text Content
                            </label>
                            <span class="text-[11px] font-mono text-slate-400">
                                {{ characterCount }} chars ({{ smsUnits }} SMS unit)
                            </span>
                        </div>
                        <textarea
                            v-model="composeForm.message"
                            rows="4"
                            placeholder="Type your message here. The sender ID 'MMEREDANE' will be prefixed automatically..."
                            class="w-full px-3 py-2 text-xs sm:text-sm rounded-none border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-900 text-slate-900 dark:text-white focus:outline-none focus:ring-1 focus:ring-indigo-500 leading-relaxed"
                            required
                        />
                    </div>

                    <!-- Cost Estimate Box -->
                    <div class="p-3 bg-purple-50 dark:bg-purple-950/40 border border-purple-200 dark:border-purple-800 text-xs space-y-1 flex items-center justify-between">
                        <div>
                            <span class="font-bold text-purple-900 dark:text-purple-200">Estimated Dispatch Cost:</span>
                            <p class="text-[11px] text-purple-800 dark:text-purple-300">
                                {{ recipientCountEstimate }} recipients × {{ smsUnits }} SMS unit = <strong>{{ totalCreditsCost }} Credits (GH₵{{ (totalCreditsCost * 0.04).toFixed(2) }})</strong>
                            </p>
                        </div>
                        <Badge variant="purple" size="sm">Sender: MMEREDANE</Badge>
                    </div>
                </form>

                <template #footer>
                    <Button variant="ghost" size="sm" @click="isComposeModalOpen = false">Cancel</Button>
                    <Button variant="primary" size="sm" :loading="isSendingSms" @click="handleSendSms">
                        <template #prefix><Send class="w-3.5 h-3.5" /></template>
                        Dispatch Broadcast
                    </Button>
                </template>
            </Modal>
        </div>
    </AppLayout>
</template>
