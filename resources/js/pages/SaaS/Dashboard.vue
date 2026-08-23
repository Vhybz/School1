<script setup lang="ts">
import { ref } from 'vue';
import { Head, Link, router } from '@inertiajs/vue3';
import AppLayout from '@/layouts/AppLayout.vue';
import Card from '@/components/ui/Card.vue';
import Badge from '@/components/ui/Badge.vue';
import Button from '@/components/ui/Button.vue';
import Modal from '@/components/ui/Modal.vue';
import Input from '@/components/ui/Input.vue';
import Select from '@/components/ui/Select.vue';
import {
    Building2,
    DollarSign,
    Users,
    GraduationCap,
    TrendingUp,
    Plus,
    ExternalLink,
    ShieldCheck,
    Calendar,
    Search,
    CreditCard,
    CheckCircle2,
    Clock,
    AlertCircle,
    Sliders,
} from 'lucide-vue-next';

interface TenantItem {
    id: number;
    name: string;
    slug: string;
    subdomain: string;
    plan_id: number;
    status: 'trial' | 'active' | 'suspended' | 'cancelled';
    trial_ends_at: string | null;
    subscription_expires_at: string | null;
    mrr_amount: number;
    student_count: number;
    staff_count: number;
    contact_email: string;
    contact_phone: string;
    theme_color: string;
    plan?: { id: number; name: string; code: string; price_monthly: number; max_students: number };
}

interface Props {
    metrics: {
        total_mrr_formatted: string;
        arr_formatted: string;
        active_schools: number;
        trial_schools: number;
        total_schools: number;
        total_students: number;
        total_staff: number;
        avg_revenue_per_school: string;
        retention_rate: string;
    };
    tenants: TenantItem[];
    plans: any[];
    recentTransactions: any[];
}

const props = defineProps<Props>();

const searchQuery = ref('');
const filterStatus = ref('ALL');
const isCreateModalOpen = ref(false);
const isStatusModalOpen = ref(false);
const selectedTenant = ref<TenantItem | null>(null);

const newSchool = ref({
    name: '',
    slug: '',
    plan_id: props.plans[1]?.id || 1,
    contact_email: '',
    contact_phone: '',
    student_count: 250,
    address: 'Accra, Ghana',
});

const statusForm = ref({
    status: 'active',
    extend_days: 30,
});

const toastMessage = ref('');
const showToast = ref(false);

const triggerToast = (msg: string) => {
    toastMessage.value = msg;
    showToast.value = true;
    setTimeout(() => (showToast.value = false), 3500);
};

const handleCreateSchool = () => {
    router.post('/saas/tenants', newSchool.value, {
        onSuccess: () => {
            isCreateModalOpen.value = false;
            triggerToast(`School workspace "${newSchool.value.name}" provisioned successfully!`);
            newSchool.value = {
                name: '',
                slug: '',
                plan_id: props.plans[1]?.id || 1,
                contact_email: '',
                contact_phone: '',
                student_count: 250,
                address: 'Accra, Ghana',
            };
        },
    });
};

const openStatusModal = (tenant: TenantItem) => {
    selectedTenant.value = tenant;
    statusForm.value.status = tenant.status;
    isStatusModalOpen.value = true;
};

const handleStatusUpdate = () => {
    if (!selectedTenant.value) return;
    router.post(`/saas/tenants/${selectedTenant.value.id}/status`, statusForm.value, {
        onSuccess: () => {
            isStatusModalOpen.value = false;
            triggerToast(`Subscription status updated for ${selectedTenant.value?.name}!`);
        },
    });
};

const filteredTenants = computed(() => {
    return props.tenants.filter((t) => {
        const matchesSearch =
            t.name.toLowerCase().includes(searchQuery.value.toLowerCase()) ||
            t.slug.toLowerCase().includes(searchQuery.value.toLowerCase()) ||
            t.contact_email.toLowerCase().includes(searchQuery.value.toLowerCase());
        const matchesStatus = filterStatus.value === 'ALL' || t.status === filterStatus.value;
        return matchesSearch && matchesStatus;
    });
});
</script>

<script lang="ts">
import { computed } from 'vue';
</script>

<template>
    <AppLayout title="SaaS Platform Admin">
        <Head title="SaaS Master Platform Dashboard - EduPulse SMS" />

        <!-- Toast Alert -->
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
                class="fixed bottom-6 right-6 z-50 flex items-center gap-3 bg-slate-900 text-white px-5 py-3.5 rounded-none shadow-xl border border-slate-700"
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
                            Super Platform Master Panel
                        </span>
                        <span class="text-xs text-slate-400 font-mono">MULTI-TENANT SAAS</span>
                    </div>
                    <h1 class="text-2xl sm:text-3xl font-bold tracking-tight text-slate-900 dark:text-white">
                        SaaS Executive Operations & Tenants
                    </h1>
                    <p class="text-xs sm:text-sm text-slate-500 dark:text-slate-400 mt-0.5">
                        Manage school tenant workspaces, Monthly Recurring Revenue (MRR in GH₵), and onboarding pipelines.
                    </p>
                </div>

                <div class="flex items-center gap-2.5">
                    <Link href="/register-school" target="_blank">
                        <Button variant="outline" size="sm" class="rounded-none">
                            <template #prefix><ExternalLink class="w-4 h-4" /></template>
                            Public Signup Page
                        </Button>
                    </Link>
                    <Button variant="primary" size="sm" class="rounded-none shadow-xs" @click="isCreateModalOpen = true">
                        <template #prefix><Plus class="w-4 h-4" /></template>
                        Provision School
                    </Button>
                </div>
            </div>

            <!-- Top SaaS Financial & Population Telemetry (4 Cards) -->
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-5">
                <!-- Total MRR -->
                <Card hoverable class="relative overflow-hidden group">
                    <div class="flex items-start justify-between">
                        <div>
                            <p class="text-xs font-semibold text-slate-500 uppercase tracking-wider">
                                Monthly Recurring (MRR)
                            </p>
                            <h3 class="text-2xl sm:text-3xl font-bold font-display text-slate-900 dark:text-white mt-1.5 tabular-nums">
                                {{ metrics.total_mrr_formatted }}
                            </h3>
                        </div>
                        <div class="w-12 h-12 rounded-none bg-emerald-50 dark:bg-emerald-950/60 text-emerald-600 flex items-center justify-center transition-transform group-hover:scale-110 shadow-xs">
                            <DollarSign class="w-6 h-6" />
                        </div>
                    </div>
                    <div class="mt-4 pt-3 border-t border-slate-100 dark:border-slate-800 flex items-center justify-between text-xs">
                        <span class="text-emerald-600 font-semibold flex items-center gap-1">
                            <TrendingUp class="w-3.5 h-3.5" />
                            ARR: {{ metrics.arr_formatted }}
                        </span>
                        <span class="text-slate-400">{{ metrics.retention_rate }} Retention</span>
                    </div>
                </Card>

                <!-- Active Subscribed Schools -->
                <Card hoverable class="relative overflow-hidden group">
                    <div class="flex items-start justify-between">
                        <div>
                            <p class="text-xs font-semibold text-slate-500 uppercase tracking-wider">
                                Subscribed Schools
                            </p>
                            <h3 class="text-2xl sm:text-3xl font-bold font-display text-slate-900 dark:text-white mt-1.5 tabular-nums">
                                {{ metrics.active_schools }} <span class="text-xs text-slate-400 font-normal">/ {{ metrics.total_schools }} total</span>
                            </h3>
                        </div>
                        <div class="w-12 h-12 rounded-none bg-indigo-50 dark:bg-indigo-950/60 text-indigo-600 flex items-center justify-center transition-transform group-hover:scale-110 shadow-xs">
                            <Building2 class="w-6 h-6" />
                        </div>
                    </div>
                    <div class="mt-4 pt-3 border-t border-slate-100 dark:border-slate-800 flex items-center justify-between text-xs">
                        <span class="text-amber-600 font-medium flex items-center gap-1">
                            <Clock class="w-3.5 h-3.5" />
                            {{ metrics.trial_schools }} Term Free Trials
                        </span>
                        <Badge variant="primary" size="sm">Active</Badge>
                    </div>
                </Card>

                <!-- Total Platform Students -->
                <Card hoverable class="relative overflow-hidden group">
                    <div class="flex items-start justify-between">
                        <div>
                            <p class="text-xs font-semibold text-slate-500 uppercase tracking-wider">
                                Total Active Students
                            </p>
                            <h3 class="text-2xl sm:text-3xl font-bold font-display text-slate-900 dark:text-white mt-1.5 tabular-nums">
                                {{ metrics.total_students.toLocaleString() }}
                            </h3>
                        </div>
                        <div class="w-12 h-12 rounded-none bg-purple-50 dark:bg-purple-950/60 text-purple-600 flex items-center justify-center transition-transform group-hover:scale-110 shadow-xs">
                            <GraduationCap class="w-6 h-6" />
                        </div>
                    </div>
                    <div class="mt-4 pt-3 border-t border-slate-100 dark:border-slate-800 flex items-center justify-between text-xs">
                        <span class="text-slate-600 dark:text-slate-300 font-medium">
                            {{ metrics.total_staff }} Faculty & Teachers
                        </span>
                        <span class="text-purple-600 font-mono text-[11px]">SaaS Data Scoped</span>
                    </div>
                </Card>

                <!-- Average Revenue Per School (ARPU) -->
                <Card hoverable class="relative overflow-hidden group">
                    <div class="flex items-start justify-between">
                        <div>
                            <p class="text-xs font-semibold text-slate-500 uppercase tracking-wider">
                                Avg. School Revenue
                            </p>
                            <h3 class="text-2xl sm:text-3xl font-bold font-display text-slate-900 dark:text-white mt-1.5 tabular-nums">
                                {{ metrics.avg_revenue_per_school }}
                            </h3>
                        </div>
                        <div class="w-12 h-12 rounded-none bg-amber-50 dark:bg-amber-950/60 text-amber-600 flex items-center justify-center transition-transform group-hover:scale-110 shadow-xs">
                            <CreditCard class="w-6 h-6" />
                        </div>
                    </div>
                    <div class="mt-4 pt-3 border-t border-slate-100 dark:border-slate-800 flex items-center justify-between text-xs">
                        <span class="text-emerald-600 font-medium">Auto-renew MoMo</span>
                        <Badge variant="success" size="sm">Healthy</Badge>
                    </div>
                </Card>
            </div>

            <!-- School Tenants Table & Filters -->
            <Card class="!p-0 overflow-hidden">
                <!-- Search & Filters -->
                <div class="p-4 border-b border-slate-200 dark:border-slate-800 flex flex-col sm:flex-row sm:items-center justify-between gap-3 bg-slate-50/50 dark:bg-slate-900/50">
                    <div class="relative flex-1 max-w-sm">
                        <Search class="w-4 h-4 text-slate-400 absolute left-3 top-1/2 -translate-y-1/2" />
                        <input
                            v-model="searchQuery"
                            type="text"
                            placeholder="Search by school name, slug, email..."
                            class="w-full pl-9 pr-4 py-2 text-xs rounded-none border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 text-slate-800 dark:text-slate-100 focus:outline-none focus:ring-1 focus:ring-indigo-500"
                        />
                    </div>

                    <div class="flex items-center gap-2">
                        <select
                            v-model="filterStatus"
                            class="px-3 py-2 text-xs rounded-none border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 text-slate-800 dark:text-slate-100 font-medium"
                        >
                            <option value="ALL">All Statuses</option>
                            <option value="active">Active Subscribed</option>
                            <option value="trial">Free Term Trialing</option>
                            <option value="suspended">Suspended</option>
                        </select>
                    </div>
                </div>

                <div class="overflow-x-auto">
                    <table class="w-full text-left text-xs sm:text-sm">
                        <thead class="bg-slate-50 dark:bg-slate-800/80 border-b border-slate-200 dark:border-slate-800 text-[11px] font-bold text-slate-500 uppercase tracking-wider">
                            <tr>
                                <th class="py-3.5 px-6">School Tenant Workspace</th>
                                <th class="py-3.5 px-4">Plan & MRR</th>
                                <th class="py-3.5 px-4">Enrollment Size</th>
                                <th class="py-3.5 px-4">Subscription Status</th>
                                <th class="py-3.5 px-4">Contact</th>
                                <th class="py-3.5 px-6 text-right">Actions</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-slate-100 dark:divide-slate-800">
                            <tr v-for="tenant in filteredTenants" :key="tenant.id" class="hover:bg-slate-50/50">
                                <td class="py-4 px-6">
                                    <div class="flex items-center gap-3">
                                        <div class="w-9 h-9 rounded-none bg-indigo-50 dark:bg-indigo-950/60 text-indigo-600 flex items-center justify-center font-bold text-sm">
                                            {{ tenant.name.charAt(0) }}
                                        </div>
                                        <div>
                                            <p class="font-bold text-slate-900 dark:text-white">{{ tenant.name }}</p>
                                            <span class="text-[11px] font-mono text-indigo-600 dark:text-indigo-400">
                                                {{ tenant.subdomain }}.cliffschools.app
                                            </span>
                                        </div>
                                    </div>
                                </td>
                                <td class="py-4 px-4">
                                    <Badge :variant="tenant.plan?.code === 'enterprise' ? 'purple' : tenant.plan?.code === 'growth' ? 'primary' : 'success'" size="sm">
                                        {{ tenant.plan?.name || 'Standard' }}
                                    </Badge>
                                    <p class="text-xs font-mono font-bold text-slate-900 dark:text-white mt-1">
                                        GH₵{{ Number(tenant.mrr_amount).toFixed(2) }}/mo
                                    </p>
                                </td>
                                <td class="py-4 px-4">
                                    <p class="font-bold text-slate-900 dark:text-white tabular-nums">
                                        {{ tenant.student_count }} Students
                                    </p>
                                    <span class="text-[10px] text-slate-400">{{ tenant.staff_count }} Staff Members</span>
                                </td>
                                <td class="py-4 px-4">
                                    <Badge :variant="tenant.status === 'active' ? 'success' : tenant.status === 'trial' ? 'warning' : 'danger'" size="sm">
                                        {{ tenant.status === 'trial' ? '1 Term Free' : tenant.status.toUpperCase() }}
                                    </Badge>
                                    <p v-if="tenant.status === 'trial' && tenant.trial_ends_at" class="text-[10px] text-amber-600 dark:text-amber-400 mt-1 font-mono">
                                        Term ends: {{ new Date(tenant.trial_ends_at).toLocaleDateString() }}
                                    </p>
                                    <p v-else-if="tenant.subscription_expires_at" class="text-[10px] text-slate-400 mt-1 font-mono">
                                        Renews: {{ new Date(tenant.subscription_expires_at).toLocaleDateString() }}
                                    </p>
                                </td>
                                <td class="py-4 px-4 text-xs text-slate-600 dark:text-slate-300">
                                    <p class="truncate max-w-[180px]">{{ tenant.contact_email }}</p>
                                    <p class="text-slate-400 font-mono text-[11px]">{{ tenant.contact_phone }}</p>
                                </td>
                                <td class="py-4 px-6 text-right space-x-2">
                                    <Button variant="outline" size="xs" class="rounded-none" @click="openStatusModal(tenant)">
                                        <template #prefix><Sliders class="w-3.5 h-3.5" /></template>
                                        Plan & Status
                                    </Button>
                                    <Link href="/">
                                        <Button variant="primary" size="xs" class="rounded-none">
                                            <template #prefix><ExternalLink class="w-3.5 h-3.5" /></template>
                                            Enter Workspace
                                        </Button>
                                    </Link>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </Card>

            <!-- Modal: Provision New School -->
            <Modal
                :show="isCreateModalOpen"
                title="Provision New School Workspace"
                description="Instant multi-tenant onboarding for a new Ghanaian basic or secondary school"
                max-width="lg"
                @close="isCreateModalOpen = false"
            >
                <form class="space-y-4" @submit.prevent="handleCreateSchool">
                    <Input
                        v-model="newSchool.name"
                        label="Official School Name"
                        placeholder="e.g. Mmeredane Estate JHS and Primary"
                        type="text"
                        :maxlength="100"
                        :minlength="3"
                        required
                    />

                    <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                        <Input
                            v-model="newSchool.slug"
                            label="Subdomain / Slug"
                            placeholder="e.g. mmeredane"
                            type="text"
                            :no-whitespace="true"
                            :maxlength="40"
                            required
                        />

                        <Select
                            v-model="newSchool.plan_id"
                            label="SaaS Plan (GH₵)"
                            :options="plans.map(p => ({ value: p.id, label: `${p.name} (GH₵${p.price_monthly}/mo)` }))"
                            required
                        />
                    </div>

                    <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                        <Input
                            v-model="newSchool.contact_email"
                            label="Headmaster / Admin Email"
                            placeholder="admin@school.edu.gh"
                            type="email"
                            :no-whitespace="true"
                            required
                        />

                        <Input
                            v-model="newSchool.contact_phone"
                            label="Main Contact Phone"
                            placeholder="+233 24 000 0000"
                            type="tel"
                            :no-whitespace="true"
                            required
                        />
                    </div>

                    <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                        <Input
                            v-model="newSchool.student_count"
                            label="Initial Student Capacity"
                            type="number"
                            min="1"
                            max="5000"
                            required
                        />

                        <Input
                            v-model="newSchool.address"
                            label="Campus Location"
                            placeholder="e.g. Kumasi, Ghana"
                            type="text"
                            :maxlength="100"
                        />
                    </div>
                </form>

                <template #footer>
                    <Button variant="ghost" size="sm" @click="isCreateModalOpen = false">Cancel</Button>
                    <Button variant="primary" size="sm" @click="handleCreateSchool">Provision Workspace</Button>
                </template>
            </Modal>

            <!-- Modal: Plan & Status Management -->
            <Modal
                :show="isStatusModalOpen"
                :title="`Manage Subscription: ${selectedTenant?.name}`"
                description="Update tenant subscription status, extend trial period, or adjust billing"
                max-width="md"
                @close="isStatusModalOpen = false"
            >
                <div class="space-y-4">
                    <Select
                        v-model="statusForm.status"
                        label="Tenant Account Status"
                        :options="[
                            { value: 'active', label: 'Active (Subscription Valid)' },
                            { value: 'trial', label: '14-Day Free Trial' },
                            { value: 'suspended', label: 'Suspended (Overdue Payment)' },
                            { value: 'cancelled', label: 'Cancelled' },
                        ]"
                    />

                    <Input
                        v-model="statusForm.extend_days"
                        label="Extend Subscription / Trial by (Days)"
                        type="number"
                        min="1"
                        max="365"
                    />
                </div>

                <template #footer>
                    <Button variant="ghost" size="sm" @click="isStatusModalOpen = false">Cancel</Button>
                    <Button variant="primary" size="sm" @click="handleStatusUpdate">Save Changes</Button>
                </template>
            </Modal>
        </div>
    </AppLayout>
</template>
