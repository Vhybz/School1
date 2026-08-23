<script setup lang="ts">
import { ref, computed } from 'vue';
import { Head, Link, useForm } from '@inertiajs/vue3';
import Card from '@/components/ui/Card.vue';
import Badge from '@/components/ui/Badge.vue';
import Button from '@/components/ui/Button.vue';
import Input from '@/components/ui/Input.vue';
import Select from '@/components/ui/Select.vue';
import {
    School,
    ShieldCheck,
    CheckCircle2,
    ArrowRight,
    ArrowLeft,
    Sparkles,
    Building2,
    Lock,
    Check,
} from 'lucide-vue-next';

interface PlanItem {
    id: number;
    name: string;
    code: string;
    price_monthly: number;
    price_annual: number;
    currency: string;
    max_students: number;
    features: string[];
}

interface Props {
    plans: PlanItem[];
    selectedPlanCode?: string;
}

const props = withDefaults(defineProps<Props>(), {
    selectedPlanCode: 'growth',
});

const currentStep = ref(1);

const form = useForm({
    school_name: 'Mmeredane Estate JHS and Primary',
    slug: 'mmeredane',
    plan_code: props.selectedPlanCode,
    headmaster_name: 'Dr. Michael Sterling',
    email: 'admin@mmeredane.edu.gh',
    phone: '+233 24 412 3456',
    password: '',
    password_confirmation: '',
    levels: ['PRIMARY', 'JHS'],
    estimated_students: 450,
    address: 'Mmeredane Estate, Kumasi - Ghana',
});

const selectedPlan = computed(() => {
    return props.plans.find((p) => p.code === form.plan_code) || props.plans[0];
});

const toggleLevel = (lvl: string) => {
    if (form.levels.includes(lvl)) {
        if (form.levels.length > 1) {
            form.levels = form.levels.filter((l) => l !== lvl);
        }
    } else {
        form.levels.push(lvl);
    }
};

const submitRegistration = () => {
    form.post('/register-school');
};
</script>

<template>
    <div class="min-h-screen bg-slate-50/70 dark:bg-slate-950 font-sans text-slate-800 dark:text-slate-100 flex flex-col justify-between">
        <Head title="Start Your 1 Full Term Free School Trial - CLIFF SCHOOLS" />

        <!-- Header -->
        <header class="h-16 px-6 border-b border-slate-200 dark:border-slate-800 bg-white/90 dark:bg-slate-900/90 backdrop-blur-md flex items-center justify-between">
            <Link href="/" class="flex items-center gap-3">
                <div class="w-9 h-9 rounded-none bg-indigo-600 flex items-center justify-center text-white font-bold shadow-sm">
                    <School class="w-5 h-5" />
                </div>
                <div>
                    <span class="font-display font-black text-lg text-slate-900 dark:text-white tracking-tight block leading-tight">
                        CLIFF SCHOOLS
                    </span>
                    <span class="text-[10px] font-semibold text-indigo-600 dark:text-indigo-400 uppercase tracking-widest block">
                        Cloud SMS Platform
                    </span>
                </div>
            </Link>

            <div class="flex items-center gap-4 text-xs font-semibold">
                <span class="text-slate-500 hidden sm:inline">Already have a school portal?</span>
                <Link href="/dashboard">
                    <Button variant="outline" size="xs" class="rounded-none">
                        Sign In to Portal
                    </Button>
                </Link>
            </div>
        </header>

        <!-- Main Onboarding Body -->
        <main class="flex-1 max-w-4xl w-full mx-auto py-10 px-4 sm:px-6">
            <!-- Stepper Indicators -->
            <div class="mb-8">
                <div class="flex items-center justify-between max-w-md mx-auto relative">
                    <div class="absolute left-0 top-1/2 -translate-y-1/2 h-0.5 w-full bg-slate-200 dark:bg-slate-800 -z-0" />
                    
                    <!-- Step 1 Indicator -->
                    <div class="relative z-10 flex flex-col items-center gap-1.5">
                        <div
                            :class="[
                                'w-8 h-8 rounded-none flex items-center justify-center text-xs font-bold transition-all',
                                currentStep >= 1 ? 'bg-indigo-600 text-white' : 'bg-slate-200 text-slate-600',
                            ]"
                        >
                            1
                        </div>
                        <span class="text-[11px] font-semibold text-slate-600 dark:text-slate-400">School Profile</span>
                    </div>

                    <!-- Step 2 Indicator -->
                    <div class="relative z-10 flex flex-col items-center gap-1.5">
                        <div
                            :class="[
                                'w-8 h-8 rounded-none flex items-center justify-center text-xs font-bold transition-all',
                                currentStep >= 2 ? 'bg-indigo-600 text-white' : 'bg-slate-200 text-slate-600 dark:bg-slate-800 dark:text-slate-400',
                            ]"
                        >
                            2
                        </div>
                        <span class="text-[11px] font-semibold text-slate-600 dark:text-slate-400">Divisions & Setup</span>
                    </div>

                    <!-- Step 3 Indicator -->
                    <div class="relative z-10 flex flex-col items-center gap-1.5">
                        <div
                            :class="[
                                'w-8 h-8 rounded-none flex items-center justify-center text-xs font-bold transition-all',
                                currentStep >= 3 ? 'bg-indigo-600 text-white' : 'bg-slate-200 text-slate-600 dark:bg-slate-800 dark:text-slate-400',
                            ]"
                        >
                            3
                        </div>
                        <span class="text-[11px] font-semibold text-slate-600 dark:text-slate-400">Plan & Admin</span>
                    </div>
                </div>
            </div>

            <!-- Onboarding Card Form -->
            <Card class="p-6 sm:p-10 shadow-lg border border-slate-200 dark:border-slate-800">
                <!-- STEP 1: School Identity -->
                <div v-if="currentStep === 1" class="space-y-6">
                    <div>
                        <h2 class="text-xl sm:text-2xl font-bold font-display text-slate-900 dark:text-white">
                            Tell us about your institution
                        </h2>
                        <p class="text-xs sm:text-sm text-slate-500 mt-1">
                            We will create a dedicated cloud workspace for your school on CLIFF SCHOOLS.
                        </p>
                    </div>

                    <div class="space-y-4">
                        <Input
                            v-model="form.school_name"
                            label="Official Institution Name"
                            placeholder="e.g. Mmeredane Estate JHS and Primary"
                            type="text"
                            :maxlength="100"
                            :minlength="3"
                            :trim="true"
                            required
                        />

                        <div class="space-y-1">
                            <label class="block text-xs font-bold uppercase tracking-wider text-slate-700 dark:text-slate-300">
                                School Web Subdomain
                            </label>
                            <div class="flex items-center">
                                <input
                                    v-model="form.slug"
                                    type="text"
                                    placeholder="mmeredane"
                                    class="w-full px-3 py-2.5 text-xs font-mono rounded-none border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-900 text-slate-900 dark:text-white focus:outline-none focus:ring-1 focus:ring-indigo-500"
                                />
                                <span class="px-4 py-2.5 bg-slate-100 dark:bg-slate-800 border-y border-r border-slate-200 dark:border-slate-700 text-xs font-mono text-slate-500 shrink-0">
                                    .cliffschools.app
                                </span>
                            </div>
                            <p class="text-[11px] text-slate-400">
                                Your staff and parents will access your portal through this dedicated URL.
                            </p>
                        </div>

                        <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                            <Input
                                v-model="form.phone"
                                label="Official Phone Line"
                                placeholder="+233 24 000 0000"
                                type="tel"
                                :no-whitespace="true"
                                required
                            />
                            <Input
                                v-model="form.address"
                                label="Campus Location / City"
                                placeholder="e.g. Kumasi, Ghana"
                                type="text"
                                :maxlength="100"
                            />
                        </div>
                    </div>

                    <div class="pt-4 border-t border-slate-100 dark:border-slate-800 flex justify-end">
                        <Button variant="primary" size="md" class="rounded-none" @click="currentStep = 2">
                            Next: Educational Divisions
                            <template #suffix><ArrowRight class="w-4 h-4" /></template>
                        </Button>
                    </div>
                </div>

                <!-- STEP 2: School Divisions -->
                <div v-else-if="currentStep === 2" class="space-y-6">
                    <div>
                        <h2 class="text-xl sm:text-2xl font-bold font-display text-slate-900 dark:text-white">
                            Select active educational divisions
                        </h2>
                        <p class="text-xs sm:text-sm text-slate-500 mt-1">
                            Choose the levels operational at your school. We'll automatically provision the required classes and GES curriculum.
                        </p>
                    </div>

                    <div class="grid grid-cols-1 sm:grid-cols-3 gap-4">
                        <!-- Primary Level -->
                        <div
                            :class="[
                                'p-4 rounded-none border cursor-pointer transition-all relative',
                                form.levels.includes('PRIMARY')
                                    ? 'border-indigo-600 ring-2 ring-indigo-500/20 bg-indigo-50/40 dark:bg-indigo-950/30'
                                    : 'border-slate-200 dark:border-slate-800 hover:border-slate-300 dark:hover:border-slate-700 bg-white dark:bg-slate-900',
                            ]"
                            @click="toggleLevel('PRIMARY')"
                        >
                            <span v-if="form.levels.includes('PRIMARY')" class="absolute top-3 right-3 w-5 h-5 bg-indigo-600 text-white flex items-center justify-center text-xs">
                                ✓
                            </span>
                            <h4 class="font-bold text-sm text-slate-900 dark:text-white">Primary School</h4>
                            <p class="text-[11px] text-slate-500 mt-1">KG 1 through Basic 6 with continuous assessment.</p>
                            <Badge variant="success" size="sm" class="mt-3">GES Standards</Badge>
                        </div>

                        <!-- JHS Level -->
                        <div
                            :class="[
                                'p-4 rounded-none border cursor-pointer transition-all relative',
                                form.levels.includes('JHS')
                                    ? 'border-indigo-600 ring-2 ring-indigo-500/20 bg-indigo-50/40 dark:bg-indigo-950/30'
                                    : 'border-slate-200 dark:border-slate-800 hover:border-slate-300 dark:hover:border-slate-700 bg-white dark:bg-slate-900',
                            ]"
                            @click="toggleLevel('JHS')"
                        >
                            <span v-if="form.levels.includes('JHS')" class="absolute top-3 right-3 w-5 h-5 bg-indigo-600 text-white flex items-center justify-center text-xs">
                                ✓
                            </span>
                            <h4 class="font-bold text-sm text-slate-900 dark:text-white">Junior High (JHS)</h4>
                            <p class="text-[11px] text-slate-500 mt-1">JHS 1 to JHS 3 with BECE mock and Stanine tracking.</p>
                            <Badge variant="primary" size="sm" class="mt-3">BECE Scale</Badge>
                        </div>

                        <!-- SHS Level -->
                        <div
                            :class="[
                                'p-4 rounded-none border cursor-pointer transition-all relative',
                                form.levels.includes('SHS')
                                    ? 'border-indigo-600 ring-2 ring-indigo-500/20 bg-indigo-50/40 dark:bg-indigo-950/30'
                                    : 'border-slate-200 dark:border-slate-800 hover:border-slate-300 dark:hover:border-slate-700 bg-white dark:bg-slate-900',
                            ]"
                            @click="toggleLevel('SHS')"
                        >
                            <span v-if="form.levels.includes('SHS')" class="absolute top-3 right-3 w-5 h-5 bg-indigo-600 text-white flex items-center justify-center text-xs">
                                ✓
                            </span>
                            <h4 class="font-bold text-sm text-slate-900 dark:text-white">Senior High (SHS)</h4>
                            <p class="text-[11px] text-slate-500 mt-1">SHS 1 to 3, General Science, Business, Arts & Boarding.</p>
                            <Badge variant="purple" size="sm" class="mt-3">WASSCE 9-Point</Badge>
                        </div>
                    </div>

                    <div class="max-w-xs">
                        <Input
                            v-model="form.estimated_students"
                            label="Total Estimated Students"
                            type="number"
                            min="1"
                            max="5000"
                        />
                    </div>

                    <div class="pt-4 border-t border-slate-100 dark:border-slate-800 flex justify-between">
                        <Button variant="ghost" size="md" class="rounded-none" @click="currentStep = 1">
                            <template #prefix><ArrowLeft class="w-4 h-4" /></template>
                            Back
                        </Button>
                        <Button variant="primary" size="md" class="rounded-none" @click="currentStep = 3">
                            Next: Administrator Account
                            <template #suffix><ArrowRight class="w-4 h-4" /></template>
                        </Button>
                    </div>
                </div>

                <!-- STEP 3: Plan Selection & Headmaster Account -->
                <div v-else-if="currentStep === 3" class="space-y-6">
                    <div>
                        <h2 class="text-xl sm:text-2xl font-bold font-display text-slate-900 dark:text-white">
                            Choose your preferred monthly package
                        </h2>
                        <p class="text-xs sm:text-sm text-slate-500 mt-1">
                            Your school runs 100% free for your entire first academic term (90 days). You only subscribe monthly when your term completes.
                        </p>
                    </div>

                    <!-- Plan Selector Cards -->
                    <div class="grid grid-cols-1 sm:grid-cols-3 gap-3">
                        <div
                            v-for="plan in plans"
                            :key="plan.code"
                            :class="[
                                'p-4 rounded-none border cursor-pointer transition-all relative',
                                form.plan_code === plan.code
                                    ? 'border-indigo-600 ring-2 ring-indigo-500/20 bg-indigo-50/40 dark:bg-indigo-950/30'
                                    : 'border-slate-200 dark:border-slate-800 bg-white dark:bg-slate-900',
                            ]"
                            @click="form.plan_code = plan.code"
                        >
                            <span v-if="form.plan_code === plan.code" class="absolute top-3 right-3 text-xs text-indigo-600 font-bold">
                                SELECTED
                            </span>
                            <h4 class="font-bold text-sm text-slate-900 dark:text-white">{{ plan.name }}</h4>
                            <p class="text-lg font-bold font-mono text-slate-900 dark:text-white mt-1">
                                GH₵{{ plan.price_monthly }}<span class="text-xs font-normal text-slate-400">/mo</span>
                            </p>
                            <p class="text-[10px] text-slate-400 mt-1">Up to {{ plan.max_students }} students</p>
                        </div>
                    </div>

                    <!-- Admin Account Form -->
                    <div class="space-y-4 pt-2 border-t border-slate-100 dark:border-slate-800">
                        <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                            <Input
                                v-model="form.headmaster_name"
                                label="Headmaster / SuperAdmin Full Name"
                                placeholder="e.g. Dr. Michael Sterling"
                                type="text"
                                :is-name="true"
                                :maxlength="80"
                                required
                            />
                            <Input
                                v-model="form.email"
                                label="Official Login Email"
                                placeholder="admin@school.edu.gh"
                                type="email"
                                :no-whitespace="true"
                                required
                            />
                        </div>

                        <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                            <Input
                                v-model="form.password"
                                label="Create Strong Password"
                                type="password"
                                :minlength="8"
                                required
                            />
                            <Input
                                v-model="form.password_confirmation"
                                label="Confirm Password"
                                type="password"
                                :minlength="8"
                                required
                            />
                        </div>
                    </div>

                    <div class="p-3 bg-emerald-50 dark:bg-emerald-950/40 border border-emerald-200 dark:border-emerald-800 text-xs text-emerald-900 dark:text-emerald-300 flex items-center gap-3">
                        <ShieldCheck class="w-5 h-5 shrink-0 text-emerald-600" />
                        <span>
                            1 Full Academic Term (90 Days) 100% Free Trial active upon completion. Choose your monthly package and subscribe with MTN MoMo, Telecel, or Card anytime.
                        </span>
                    </div>

                    <div class="pt-4 border-t border-slate-100 dark:border-slate-800 flex justify-between">
                        <Button variant="ghost" size="md" class="rounded-none" @click="currentStep = 2">
                            <template #prefix><ArrowLeft class="w-4 h-4" /></template>
                            Back
                        </Button>
                        <Button
                            variant="primary"
                            size="md"
                            class="rounded-none font-bold shadow-md"
                            :loading="form.processing"
                            @click="submitRegistration"
                        >
                            Launch School Workspace
                            <template #suffix><Sparkles class="w-4 h-4" /></template>
                        </Button>
                    </div>
                </div>
            </Card>
        </main>

        <!-- Footer -->
        <footer class="py-6 border-t border-slate-200 dark:border-slate-800 text-center text-xs text-slate-400">
            © 2026 CLIFF SCHOOLS Cloud Platform • Built for Ghanaian Basic & Secondary Institutions
        </footer>
    </div>
</template>
