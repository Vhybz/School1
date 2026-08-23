<script setup lang="ts">
import { ref, computed } from 'vue';
import { Head } from '@inertiajs/vue3';
import AppLayout from '@/layouts/AppLayout.vue';
import Card from '@/components/ui/Card.vue';
import Badge from '@/components/ui/Badge.vue';
import Button from '@/components/ui/Button.vue';
import Modal from '@/components/ui/Modal.vue';
import Input from '@/components/ui/Input.vue';
import Select from '@/components/ui/Select.vue';
import {
    GraduationCap,
    Users,
    CalendarCheck,
    CreditCard,
    TrendingUp,
    ArrowUpRight,
    UserPlus,
    FileSpreadsheet,
    DollarSign,
    Sparkles,
    CheckCircle2,
    Calendar,
    ChevronRight,
    School,
    BookOpen,
    PieChart,
    BarChart3,
    Activity,
    Layers,
    Award,
    ShieldCheck,
    Home,
} from 'lucide-vue-next';

interface Props {
    currentYear: any;
    schoolLevels: any[];
    metrics: {
        total_students: number;
        students_growth: string;
        primary_students: number;
        jhs_students: number;
        shs_students: number;
        total_teachers: number;
        attendance_rate_today: number;
        attendance_delta: string;
        fee_collection_rate: number;
        fee_collected_formatted: string;
        fee_pending_formatted: string;
        active_classes_count: number;
        average_gpa?: string;
        gpa_growth?: string;
        distinction_rate?: string;
    };
    attendanceTrends: {
        labels: string[];
        primary: number[];
        jhs: number[];
        shs: number[];
        overall: number[];
    };
    academicTrends?: {
        terms: string[];
        primary_gpa: number[];
        jhs_gpa: number[];
        shs_gpa: number[];
        pass_rates: number[];
    };
    distributionData?: {
        levels: Array<{ name: string; count: number; pct: number; color: string; text_color: string }>;
        residency: { day: { count: number; pct: number }; boarding: { count: number; pct: number } };
        gender: { female: { count: number; pct: number }; male: { count: number; pct: number } };
        shs_programs: Array<{ name: string; students: number; pct: number; color: string }>;
    };
    recentActivities: any[];
    levelBreakdown: Record<string, any>;
}

const props = defineProps<Props>();

// Modals State
const isAdmitModalOpen = ref(false);
const isAttendanceModalOpen = ref(false);
const isPaymentModalOpen = ref(false);

// Trend Tab Active State
const activeTrendTab = ref<'overall' | 'primary' | 'jhs' | 'shs' | 'pass_rates'>('overall');
const hoveredTrendIndex = ref<number | null>(null);

// New Student Form State
const newStudent = ref({
    name: '',
    level: 'PRIMARY',
    class: 'Primary 1',
    shsProgram: 'General Science',
    residency: 'DAY',
    guardianName: '',
    guardianPhone: '',
});

// Toast simulation
const showToast = ref(false);
const toastMessage = ref('');

const triggerActionFeedback = (msg: string) => {
    toastMessage.value = msg;
    showToast.value = true;
    setTimeout(() => {
        showToast.value = false;
    }, 4000);
};

const handleStudentSubmit = () => {
    isAdmitModalOpen.value = false;
    triggerActionFeedback(`Student "${newStudent.value.name}" successfully enrolled in ${newStudent.value.class}!`);
    newStudent.value = {
        name: '',
        level: 'PRIMARY',
        class: 'Primary 1',
        shsProgram: 'General Science',
        residency: 'DAY',
        guardianName: '',
        guardianPhone: '',
    };
};

// SVG Academic Trend Math
const termsList = computed(() => props.academicTrends?.terms || ['Term 1', 'T1 Mid', 'T1 End', 'Term 2', 'T2 Mid', 'Current']);

const activeTrendSeries = computed(() => {
    if (!props.academicTrends) {
        return [3.4, 3.5, 3.55, 3.62, 3.68, 3.75];
    }
    switch (activeTrendTab.value) {
        case 'primary':
            return props.academicTrends.primary_gpa;
        case 'jhs':
            return props.academicTrends.jhs_gpa;
        case 'shs':
            return props.academicTrends.shs_gpa;
        case 'pass_rates':
            return props.academicTrends.pass_rates;
        default:
            return props.academicTrends.primary_gpa.map((v, i) =>
                Number(((v + props.academicTrends!.jhs_gpa[i] + props.academicTrends!.shs_gpa[i]) / 3).toFixed(2))
            );
    }
});

const trendSvgPoints = computed(() => {
    const data = activeTrendSeries.value;
    const isPct = activeTrendTab.value === 'pass_rates';
    const minVal = isPct ? 80 : 3.0;
    const maxVal = isPct ? 100 : 4.0;
    const width = 480;
    const height = 140;

    return data.map((val, i) => {
        const x = (i / (data.length - 1)) * (width - 40) + 20;
        const normalized = Math.max(0, Math.min(1, (val - minVal) / (maxVal - minVal)));
        const y = height - 20 - normalized * (height - 40);
        return { x, y, val, term: termsList.value[i] };
    });
});

const svgPathString = computed(() => {
    const pts = trendSvgPoints.value;
    if (!pts.length) return '';
    return pts.reduce((acc, pt, i) => (i === 0 ? `M ${pt.x} ${pt.y}` : `${acc} L ${pt.x} ${pt.y}`), '');
});

const svgAreaPathString = computed(() => {
    const pts = trendSvgPoints.value;
    if (!pts.length) return '';
    const linePath = svgPathString.value;
    const last = pts[pts.length - 1];
    const first = pts[0];
    return `${linePath} L ${last.x} 140 L ${first.x} 140 Z`;
});
</script>

<template>
    <AppLayout title="Dashboard">
        <template #default="{ selectedLevel }">
            <Head title="Institution Dashboard - Mmeredane Estate JHS & Primary" />

            <!-- Toast Alert Notification -->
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
                    class="fixed bottom-6 right-6 z-50 flex items-center gap-3 bg-slate-900 text-white px-5 py-3.5 rounded-none shadow-xl border border-slate-700/80"
                >
                    <CheckCircle2 class="w-5 h-5 text-emerald-400 shrink-0" />
                    <span class="text-xs sm:text-sm font-medium">{{ toastMessage }}</span>
                </div>
            </Transition>

            <div class="space-y-6 max-w-7xl mx-auto">
                <!-- Clean Commercial SaaS Page Header -->
                <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4 pb-2 border-b border-slate-200 dark:border-slate-800">
                    <div>
                        <div class="flex items-center gap-2 mb-1">
                            <span class="inline-flex items-center px-2.5 py-0.5 text-xs font-semibold bg-emerald-100 text-emerald-800 dark:bg-emerald-950/60 dark:text-emerald-300 border border-emerald-200 dark:border-emerald-800">
                                {{ currentYear?.name || '2025/2026 Academic Year' }} • Term 2 In Session
                            </span>
                            <span class="text-xs text-slate-400 font-mono">MMEREDANE-ESTATE-SMS</span>
                        </div>
                        <h1 class="text-2xl sm:text-3xl font-bold tracking-tight text-slate-900 dark:text-white">
                            Mmeredane Estate JHS & Primary
                        </h1>
                        <p class="text-xs sm:text-sm text-slate-500 dark:text-slate-400 mt-0.5">
                            Real-time administration, attendance, billing, and academic performance tracking.
                        </p>
                    </div>

                    <!-- Quick Action Buttons -->
                    <div class="flex flex-wrap items-center gap-2">
                        <Button
                            variant="primary"
                            size="sm"
                            class="rounded-none font-medium shadow-xs"
                            @click="isAdmitModalOpen = true"
                        >
                            <template #prefix>
                                <UserPlus class="w-4 h-4" />
                            </template>
                            Admit Student
                        </Button>

                        <Button
                            variant="outline"
                            size="sm"
                            class="rounded-none font-medium"
                            @click="isAttendanceModalOpen = true"
                        >
                            <template #prefix>
                                <CalendarCheck class="w-4 h-4 text-emerald-600 dark:text-emerald-400" />
                            </template>
                            Take Attendance
                        </Button>

                        <Button
                            variant="outline"
                            size="sm"
                            class="rounded-none font-medium"
                            @click="isPaymentModalOpen = true"
                        >
                            <template #prefix>
                                <DollarSign class="w-4 h-4 text-amber-600 dark:text-amber-400" />
                            </template>
                            Record Payment
                        </Button>
                    </div>
                </div>

                <!-- Main KPI Metric Row (4 Cards) -->
                <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-5">
                    <!-- Total Students -->
                    <Card hoverable class="relative overflow-hidden group">
                        <div class="flex items-start justify-between">
                            <div>
                                <p class="text-xs font-semibold text-slate-500 dark:text-slate-400 uppercase tracking-wider">
                                    Total Students
                                </p>
                                <h3 class="text-2xl sm:text-3xl font-bold font-display text-slate-900 dark:text-white mt-1.5 tabular-nums">
                                    {{ selectedLevel === 'PRIMARY' ? metrics.primary_students : selectedLevel === 'JHS' ? metrics.jhs_students : selectedLevel === 'SHS' ? metrics.shs_students : metrics.total_students.toLocaleString() }}
                                </h3>
                            </div>
                            <div class="w-12 h-12 rounded-none bg-indigo-50 dark:bg-indigo-950/60 text-indigo-600 dark:text-indigo-400 flex items-center justify-center transition-transform group-hover:scale-110 shadow-xs">
                                <GraduationCap class="w-6 h-6" />
                            </div>
                        </div>
                        <div class="mt-4 pt-3 border-t border-slate-100 dark:border-slate-800 flex items-center justify-between text-xs">
                            <span class="text-emerald-600 font-semibold flex items-center gap-1">
                                <TrendingUp class="w-3.5 h-3.5" />
                                {{ metrics.students_growth }} this term
                            </span>
                            <span class="text-slate-400">
                                36 Sections
                            </span>
                        </div>
                    </Card>

                    <!-- Staff & Teachers -->
                    <Card hoverable class="relative overflow-hidden group">
                        <div class="flex items-start justify-between">
                            <div>
                                <p class="text-xs font-semibold text-slate-500 dark:text-slate-400 uppercase tracking-wider">
                                    Teaching Staff
                                </p>
                                <h3 class="text-2xl sm:text-3xl font-bold font-display text-slate-900 dark:text-white mt-1.5 tabular-nums">
                                    {{ metrics.total_teachers }}
                                </h3>
                            </div>
                            <div class="w-12 h-12 rounded-none bg-purple-50 dark:bg-purple-950/60 text-purple-600 dark:text-purple-400 flex items-center justify-center transition-transform group-hover:scale-110 shadow-xs">
                                <Users class="w-6 h-6" />
                            </div>
                        </div>
                        <div class="mt-4 pt-3 border-t border-slate-100 dark:border-slate-800 flex items-center justify-between text-xs">
                            <span class="text-slate-600 dark:text-slate-300 font-medium">
                                100% Assigned
                            </span>
                            <span class="text-indigo-600 dark:text-indigo-400 font-medium">
                                1:20 Ratio
                            </span>
                        </div>
                    </Card>

                    <!-- Attendance Rate Today -->
                    <Card hoverable class="relative overflow-hidden group">
                        <div class="flex items-start justify-between">
                            <div>
                                <p class="text-xs font-semibold text-slate-500 dark:text-slate-400 uppercase tracking-wider">
                                    Attendance Today
                                </p>
                                <h3 class="text-2xl sm:text-3xl font-bold font-display text-slate-900 dark:text-white mt-1.5 tabular-nums">
                                    {{ metrics.attendance_rate_today }}%
                                </h3>
                            </div>
                            <div class="w-12 h-12 rounded-none bg-emerald-50 dark:bg-emerald-950/60 text-emerald-600 dark:text-emerald-400 flex items-center justify-center transition-transform group-hover:scale-110 shadow-xs">
                                <CalendarCheck class="w-6 h-6" />
                            </div>
                        </div>
                        <div class="mt-4 pt-3 border-t border-slate-100 dark:border-slate-800 flex items-center justify-between text-xs">
                            <span class="text-emerald-600 font-semibold flex items-center gap-1">
                                <ArrowUpRight class="w-3.5 h-3.5" />
                                {{ metrics.attendance_delta }} vs yesterday
                            </span>
                            <Badge variant="success" size="sm">Optimal</Badge>
                        </div>
                    </Card>

                    <!-- Fee Collection Progress -->
                    <Card hoverable class="relative overflow-hidden group">
                        <div class="flex items-start justify-between">
                            <div>
                                <p class="text-xs font-semibold text-slate-500 dark:text-slate-400 uppercase tracking-wider">
                                    Fee Recovery
                                </p>
                                <h3 class="text-2xl sm:text-3xl font-bold font-display text-slate-900 dark:text-white mt-1.5 tabular-nums">
                                    {{ metrics.fee_collection_rate }}%
                                </h3>
                            </div>
                            <div class="w-12 h-12 rounded-none bg-amber-50 dark:bg-amber-950/60 text-amber-600 dark:text-amber-400 flex items-center justify-center transition-transform group-hover:scale-110 shadow-xs">
                                <CreditCard class="w-6 h-6" />
                            </div>
                        </div>
                        <div class="mt-4 pt-3 border-t border-slate-100 dark:border-slate-800 flex items-center justify-between text-xs">
                            <span class="text-slate-600 dark:text-slate-300 font-medium">
                                {{ metrics.fee_collected_formatted }} collected
                            </span>
                            <span class="text-rose-500 font-medium">
                                {{ metrics.fee_pending_formatted }} due
                            </span>
                        </div>
                    </Card>
                </div>

                <!-- NEW: 2-Column Analytical Power Row: Academic Trends & Demographics Distribution -->
                <div class="grid grid-cols-1 lg:grid-cols-2 gap-8">
                    <!-- 1. Academic Performance & Term Progression Trend Card -->
                    <Card title="Academic Performance Progression Trend" subtitle="Multi-term GPA & Distinction Pass Rates across divisions">
                        <div class="space-y-4 pt-2">
                            <!-- Trend Controls & KPI Pills -->
                            <div class="flex flex-wrap items-center justify-between gap-3">
                                <div class="inline-flex p-1 bg-slate-100 dark:bg-slate-800 border border-slate-200 dark:border-slate-700">
                                    <button
                                        type="button"
                                        :class="[
                                            'px-2.5 py-1 text-xs font-semibold transition-all',
                                            activeTrendTab === 'overall' ? 'bg-white dark:bg-slate-900 text-indigo-600 dark:text-indigo-400 shadow-xs' : 'text-slate-500 hover:text-slate-900 dark:hover:text-white',
                                        ]"
                                        @click="activeTrendTab = 'overall'"
                                    >
                                        Average GPA
                                    </button>
                                    <button
                                        type="button"
                                        :class="[
                                            'px-2.5 py-1 text-xs font-semibold transition-all',
                                            activeTrendTab === 'primary' ? 'bg-white dark:bg-slate-900 text-indigo-600 dark:text-indigo-400 shadow-xs' : 'text-slate-500 hover:text-slate-900 dark:hover:text-white',
                                        ]"
                                        @click="activeTrendTab = 'primary'"
                                    >
                                        Primary
                                    </button>
                                    <button
                                        type="button"
                                        :class="[
                                            'px-2.5 py-1 text-xs font-semibold transition-all',
                                            activeTrendTab === 'jhs' ? 'bg-white dark:bg-slate-900 text-indigo-600 dark:text-indigo-400 shadow-xs' : 'text-slate-500 hover:text-slate-900 dark:hover:text-white',
                                        ]"
                                        @click="activeTrendTab = 'jhs'"
                                    >
                                        JHS
                                    </button>
                                    <button
                                        type="button"
                                        :class="[
                                            'px-2.5 py-1 text-xs font-semibold transition-all',
                                            activeTrendTab === 'shs' ? 'bg-white dark:bg-slate-900 text-indigo-600 dark:text-indigo-400 shadow-xs' : 'text-slate-500 hover:text-slate-900 dark:hover:text-white',
                                        ]"
                                        @click="activeTrendTab = 'shs'"
                                    >
                                        SHS
                                    </button>
                                    <button
                                        type="button"
                                        :class="[
                                            'px-2.5 py-1 text-xs font-semibold transition-all',
                                            activeTrendTab === 'pass_rates' ? 'bg-white dark:bg-slate-900 text-indigo-600 dark:text-indigo-400 shadow-xs' : 'text-slate-500 hover:text-slate-900 dark:hover:text-white',
                                        ]"
                                        @click="activeTrendTab = 'pass_rates'"
                                    >
                                        Pass Rates (%)
                                    </button>
                                </div>

                                <div class="flex items-center gap-2 text-xs">
                                    <Badge variant="success" size="sm">
                                        {{ metrics.gpa_growth || '+0.18' }} GPA Delta
                                    </Badge>
                                </div>
                            </div>

                            <!-- Interactive SVG Trend Graph -->
                            <div class="relative h-44 w-full bg-slate-50/70 dark:bg-slate-800/40 border border-slate-100 dark:border-slate-800 p-2 flex flex-col justify-between">
                                <svg viewBox="0 0 480 140" class="w-full h-full overflow-visible" preserveAspectRatio="none">
                                    <defs>
                                        <linearGradient id="trendGradient" x1="0" y1="0" x2="0" y2="1">
                                            <stop offset="0%" stop-color="var(--brand-500, #6366f1)" stop-opacity="0.25" />
                                            <stop offset="100%" stop-color="var(--brand-500, #6366f1)" stop-opacity="0.0" />
                                        </linearGradient>
                                    </defs>

                                    <!-- Grid Lines -->
                                    <line x1="20" y1="20" x2="460" y2="20" stroke="currentColor" stroke-opacity="0.1" stroke-dasharray="3 3" />
                                    <line x1="20" y1="70" x2="460" y2="70" stroke="currentColor" stroke-opacity="0.1" stroke-dasharray="3 3" />
                                    <line x1="20" y1="120" x2="460" y2="120" stroke="currentColor" stroke-opacity="0.1" />

                                    <!-- Area Fill -->
                                    <path :d="svgAreaPathString" fill="url(#trendGradient)" />

                                    <!-- Line Curve -->
                                    <path
                                        :d="svgPathString"
                                        fill="none"
                                        stroke="var(--brand-600, #4f46e5)"
                                        stroke-width="3"
                                        stroke-linecap="round"
                                        stroke-linejoin="round"
                                        class="transition-all duration-300"
                                    />

                                    <!-- Data Points -->
                                    <g v-for="(pt, idx) in trendSvgPoints" :key="idx">
                                        <circle
                                            :cx="pt.x"
                                            :cy="pt.y"
                                            r="4.5"
                                            fill="#ffffff"
                                            stroke="var(--brand-600, #4f46e5)"
                                            stroke-width="2.5"
                                            class="cursor-pointer transition-transform hover:scale-150"
                                            @mouseenter="hoveredTrendIndex = idx"
                                            @mouseleave="hoveredTrendIndex = null"
                                        />
                                    </g>
                                </svg>

                                <!-- X-Axis Labels -->
                                <div class="flex items-center justify-between px-3 text-[10px] font-mono text-slate-400">
                                    <span v-for="(t, i) in termsList" :key="t" :class="[hoveredTrendIndex === i ? 'text-indigo-600 dark:text-indigo-400 font-bold' : '']">
                                        {{ t }}
                                    </span>
                                </div>
                            </div>

                            <!-- Trend Summary Metrics -->
                            <div class="grid grid-cols-3 gap-3 pt-2 border-t border-slate-100 dark:border-slate-800 text-center">
                                <div class="p-2 bg-slate-50 dark:bg-slate-800/60 border border-slate-100 dark:border-slate-700">
                                    <span class="text-[10px] text-slate-400 uppercase font-semibold block">Institutional GPA</span>
                                    <span class="text-sm font-bold text-slate-900 dark:text-white">{{ metrics.average_gpa || '3.62' }} / 4.0</span>
                                </div>
                                <div class="p-2 bg-slate-50 dark:bg-slate-800/60 border border-slate-100 dark:border-slate-700">
                                    <span class="text-[10px] text-slate-400 uppercase font-semibold block">Distinction Rate</span>
                                    <span class="text-sm font-bold text-emerald-600">{{ metrics.distinction_rate || '42.8%' }}</span>
                                </div>
                                <div class="p-2 bg-slate-50 dark:bg-slate-800/60 border border-slate-100 dark:border-slate-700">
                                    <span class="text-[10px] text-slate-400 uppercase font-semibold block">Terminal Pass Rate</span>
                                    <span class="text-sm font-bold text-indigo-600 dark:text-indigo-400">97.2%</span>
                                </div>
                            </div>
                        </div>
                    </Card>

                    <!-- 2. Student Demographics & Program Distribution Card -->
                    <Card title="Student & Program Distribution" subtitle="Headcount allocation across divisions, residency, and SHS programs">
                        <div class="space-y-4 pt-2">
                            <!-- Proportional Tier Stacked Bar -->
                            <div class="space-y-2">
                                <div class="flex items-center justify-between text-xs">
                                    <span class="font-bold text-slate-700 dark:text-slate-300">Level Enrollment Share</span>
                                    <span class="font-mono text-slate-400 text-[11px]">1,248 Active Students</span>
                                </div>

                                <!-- Multi-segment bar -->
                                <div class="h-4 w-full flex bg-slate-100 dark:bg-slate-800 overflow-hidden">
                                    <div
                                        v-for="lvl in (distributionData?.levels || [])"
                                        :key="lvl.name"
                                        :class="[lvl.color, 'h-full transition-all duration-500']"
                                        :style="{ width: `${lvl.pct}%` }"
                                        :title="`${lvl.name}: ${lvl.count} (${lvl.pct}%)`"
                                    />
                                </div>

                                <div class="grid grid-cols-3 gap-2 text-xs pt-1">
                                    <div
                                        v-for="lvl in (distributionData?.levels || [])"
                                        :key="lvl.name"
                                        class="flex items-center gap-1.5"
                                    >
                                        <span :class="['w-2.5 h-2.5 shrink-0', lvl.color]" />
                                        <div class="min-w-0">
                                            <p class="font-semibold text-slate-800 dark:text-slate-200 text-[11px] truncate">{{ lvl.name.split(' ')[0] }}</p>
                                            <p class="text-[10px] text-slate-400">{{ lvl.count }} ({{ lvl.pct }}%)</p>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Residency & Gender Breakdown (2 Columns) -->
                            <div class="grid grid-cols-1 sm:grid-cols-2 gap-3 pt-3 border-t border-slate-100 dark:border-slate-800 text-xs">
                                <!-- Residency Status -->
                                <div class="p-3 bg-slate-50 dark:bg-slate-800/60 border border-slate-100 dark:border-slate-700 space-y-2">
                                    <div class="flex items-center justify-between">
                                        <span class="font-bold text-slate-800 dark:text-slate-200 flex items-center gap-1.5">
                                            <Home class="w-3.5 h-3.5 text-indigo-500" />
                                            Residency
                                        </span>
                                        <span class="text-[11px] font-semibold text-slate-600 dark:text-slate-300">
                                            {{ distributionData?.residency?.day?.pct || 68 }}% Day
                                        </span>
                                    </div>
                                    <div class="h-2 w-full bg-slate-200 dark:bg-slate-700 flex overflow-hidden">
                                        <div class="bg-indigo-600 h-full" :style="{ width: `${distributionData?.residency?.day?.pct || 68}%` }" />
                                        <div class="bg-purple-500 h-full" :style="{ width: `${distributionData?.residency?.boarding?.pct || 32}%` }" />
                                    </div>
                                    <div class="flex items-center justify-between text-[10px] text-slate-400">
                                        <span>Day: {{ distributionData?.residency?.day?.count || 848 }}</span>
                                        <span>Boarding: {{ distributionData?.residency?.boarding?.count || 400 }}</span>
                                    </div>
                                </div>

                                <!-- Gender Distribution -->
                                <div class="p-3 bg-slate-50 dark:bg-slate-800/60 border border-slate-100 dark:border-slate-700 space-y-2">
                                    <div class="flex items-center justify-between">
                                        <span class="font-bold text-slate-800 dark:text-slate-200 flex items-center gap-1.5">
                                            <Users class="w-3.5 h-3.5 text-emerald-500" />
                                            Gender Split
                                        </span>
                                        <span class="text-[11px] font-semibold text-slate-600 dark:text-slate-300">
                                            {{ distributionData?.gender?.female?.pct || 52 }}% Female
                                        </span>
                                    </div>
                                    <div class="h-2 w-full bg-slate-200 dark:bg-slate-700 flex overflow-hidden">
                                        <div class="bg-emerald-500 h-full" :style="{ width: `${distributionData?.gender?.female?.pct || 52}%` }" />
                                        <div class="bg-blue-500 h-full" :style="{ width: `${distributionData?.gender?.male?.pct || 48}%` }" />
                                    </div>
                                    <div class="flex items-center justify-between text-[10px] text-slate-400">
                                        <span>Female: {{ distributionData?.gender?.female?.count || 649 }}</span>
                                        <span>Male: {{ distributionData?.gender?.male?.count || 599 }}</span>
                                    </div>
                                </div>
                            </div>

                            <!-- SHS Programs Track Roster -->
                            <div class="pt-2 border-t border-slate-100 dark:border-slate-800">
                                <div class="flex items-center justify-between text-xs mb-2">
                                    <span class="font-bold text-slate-700 dark:text-slate-300">SHS Program Streams</span>
                                    <span class="text-[10px] text-slate-400 font-mono">418 Total Candidates</span>
                                </div>
                                <div class="grid grid-cols-2 gap-2">
                                    <div
                                        v-for="prog in (distributionData?.shs_programs || [])"
                                        :key="prog.name"
                                        class="p-2 bg-slate-50 dark:bg-slate-800/80 border border-slate-100 dark:border-slate-700 flex items-center justify-between text-xs"
                                    >
                                        <div class="flex items-center gap-1.5 truncate">
                                            <span :class="['w-2 h-2 shrink-0', prog.color]" />
                                            <span class="font-medium text-slate-800 dark:text-slate-200 truncate">{{ prog.name }}</span>
                                        </div>
                                        <span class="font-bold text-slate-900 dark:text-white tabular-nums text-[11px]">{{ prog.students }}</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </Card>
                </div>

                <!-- Multi-Tier Division Breakdown Cards (3 Cards) -->
                <div class="space-y-4">
                    <div class="flex items-center justify-between">
                        <div>
                            <h2 class="text-lg font-bold font-display text-slate-900 dark:text-white">
                                Educational Divisions
                            </h2>
                            <p class="text-xs text-slate-500">
                                Dedicated structure and operational health across school tiers
                            </p>
                        </div>
                    </div>

                    <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
                        <!-- Primary School Card -->
                        <Card
                            hoverable
                            class="border-t-4 !border-t-emerald-500"
                        >
                            <template #header>
                                <div class="flex items-center justify-between w-full">
                                    <div class="flex items-center gap-2.5">
                                        <div class="w-8 h-8 rounded-none bg-emerald-50 text-emerald-600 flex items-center justify-center font-bold text-xs">
                                            P
                                        </div>
                                        <div>
                                            <h3 class="font-bold text-sm text-slate-900 dark:text-white">
                                                Primary School
                                            </h3>
                                            <span class="text-[11px] text-slate-400">KG 1 to Basic 6</span>
                                        </div>
                                    </div>
                                    <Badge variant="success" size="sm">
                                        97.2% Roll Call
                                    </Badge>
                                </div>
                            </template>

                            <div class="space-y-3.5 text-xs">
                                <div class="flex items-center justify-between py-1 border-b border-slate-100 dark:border-slate-800">
                                    <span class="text-slate-500">Total Enrolled:</span>
                                    <span class="font-bold text-slate-800 dark:text-slate-200">450 Students</span>
                                </div>
                                <div class="flex items-center justify-between py-1 border-b border-slate-100 dark:border-slate-800">
                                    <span class="text-slate-500">Active Streams:</span>
                                    <span class="font-bold text-slate-800 dark:text-slate-200">14 Classrooms</span>
                                </div>
                                <div class="flex items-center justify-between py-1 border-b border-slate-100 dark:border-slate-800">
                                    <span class="text-slate-500">Teaching Staff:</span>
                                    <span class="font-bold text-slate-800 dark:text-slate-200">18 Faculty</span>
                                </div>
                                <div class="flex items-center justify-between py-1">
                                    <span class="text-slate-500">Fee Recovery:</span>
                                    <span class="font-bold text-emerald-600">88.0% Collected</span>
                                </div>
                            </div>

                            <template #footer>
                                <button type="button" class="w-full flex items-center justify-between text-xs font-semibold text-emerald-600 hover:text-emerald-700">
                                    <span>Manage Primary Division</span>
                                    <ChevronRight class="w-4 h-4" />
                                </button>
                            </template>
                        </Card>

                        <!-- JHS Card -->
                        <Card
                            hoverable
                            class="border-t-4 !border-t-indigo-500"
                        >
                            <template #header>
                                <div class="flex items-center justify-between w-full">
                                    <div class="flex items-center gap-2.5">
                                        <div class="w-8 h-8 rounded-none bg-indigo-50 text-indigo-600 flex items-center justify-center font-bold text-xs">
                                            J
                                        </div>
                                        <div>
                                            <h3 class="font-bold text-sm text-slate-900 dark:text-white">
                                                Junior High (JHS)
                                            </h3>
                                            <span class="text-[11px] text-slate-400">JHS 1 to JHS 3</span>
                                        </div>
                                    </div>
                                    <Badge variant="primary" size="sm">
                                        95.8% Roll Call
                                    </Badge>
                                </div>
                            </template>

                            <div class="space-y-3.5 text-xs">
                                <div class="flex items-center justify-between py-1 border-b border-slate-100 dark:border-slate-800">
                                    <span class="text-slate-500">Total Enrolled:</span>
                                    <span class="font-bold text-slate-800 dark:text-slate-200">380 Students</span>
                                </div>
                                <div class="flex items-center justify-between py-1 border-b border-slate-100 dark:border-slate-800">
                                    <span class="text-slate-500">BECE Candidates:</span>
                                    <span class="font-bold text-indigo-600">128 Students</span>
                                </div>
                                <div class="flex items-center justify-between py-1 border-b border-slate-100 dark:border-slate-800">
                                    <span class="text-slate-500">Teaching Staff:</span>
                                    <span class="font-bold text-slate-800 dark:text-slate-200">16 Faculty</span>
                                </div>
                                <div class="flex items-center justify-between py-1">
                                    <span class="text-slate-500">Fee Recovery:</span>
                                    <span class="font-bold text-indigo-600">82.5% Collected</span>
                                </div>
                            </div>

                            <template #footer>
                                <button type="button" class="w-full flex items-center justify-between text-xs font-semibold text-indigo-600 hover:text-indigo-700">
                                    <span>Manage JHS Division</span>
                                    <ChevronRight class="w-4 h-4" />
                                </button>
                            </template>
                        </Card>

                        <!-- SHS Card -->
                        <Card
                            hoverable
                            class="border-t-4 !border-t-purple-500"
                        >
                            <template #header>
                                <div class="flex items-center justify-between w-full">
                                    <div class="flex items-center gap-2.5">
                                        <div class="w-8 h-8 rounded-none bg-purple-50 text-purple-600 flex items-center justify-center font-bold text-xs">
                                            S
                                        </div>
                                        <div>
                                            <h3 class="font-bold text-sm text-slate-900 dark:text-white">
                                                Senior High (SHS)
                                            </h3>
                                            <span class="text-[11px] text-slate-400">SHS 1 to SHS 3</span>
                                        </div>
                                    </div>
                                    <Badge variant="purple" size="sm">
                                        96.5% Roll Call
                                    </Badge>
                                </div>
                            </template>

                            <div class="space-y-3.5 text-xs">
                                <div class="flex items-center justify-between py-1 border-b border-slate-100 dark:border-slate-800">
                                    <span class="text-slate-500">Total Enrolled:</span>
                                    <span class="font-bold text-slate-800 dark:text-slate-200">418 Students</span>
                                </div>
                                <div class="flex items-center justify-between py-1 border-b border-slate-100 dark:border-slate-800">
                                    <span class="text-slate-500">Programs / Tracks:</span>
                                    <span class="font-bold text-slate-800 dark:text-slate-200">Science, Business, Arts</span>
                                </div>
                                <div class="flex items-center justify-between py-1 border-b border-slate-100 dark:border-slate-800">
                                    <span class="text-slate-500">Residency Distribution:</span>
                                    <span class="font-bold text-purple-600">65% Boarding | 35% Day</span>
                                </div>
                                <div class="flex items-center justify-between py-1">
                                    <span class="text-slate-500">Grading Scale:</span>
                                    <span class="font-medium text-slate-700 dark:text-slate-300">WASSCE 9-Point (A1-F9)</span>
                                </div>
                            </div>

                            <template #footer>
                                <button type="button" class="w-full flex items-center justify-between text-xs font-semibold text-purple-600 hover:text-purple-700">
                                    <span>Manage SHS Division</span>
                                    <ChevronRight class="w-4 h-4" />
                                </button>
                            </template>
                        </Card>
                    </div>
                </div>

                <!-- Two-Column Grid: Attendance Visualization & Live Activity Stream -->
                <div class="grid grid-cols-1 lg:grid-cols-3 gap-8">
                    <!-- Weekly Attendance Analytics (Left 2 Columns) -->
                    <div class="lg:col-span-2 space-y-6">
                        <Card title="Weekly Attendance Trends" subtitle="Mon - Fri daily roll call percentages across levels">
                            <div class="space-y-5 pt-2">
                                <!-- Custom Bar Visualization -->
                                <div class="grid grid-cols-5 gap-3 sm:gap-6 text-center">
                                    <div
                                        v-for="(day, idx) in attendanceTrends.labels"
                                        :key="day"
                                        class="space-y-2 flex flex-col items-center"
                                    >
                                        <div class="h-44 w-full max-w-[48px] bg-slate-100 dark:bg-slate-800 rounded-none p-1.5 flex flex-col justify-end items-center relative group">
                                            <!-- Tooltip on hover -->
                                            <div class="absolute -top-9 opacity-0 group-hover:opacity-100 transition-opacity bg-slate-900 text-white text-[10px] font-bold px-2 py-1 rounded-none shadow pointer-events-none whitespace-nowrap z-10">
                                                {{ attendanceTrends.overall[idx] }}% Overall
                                            </div>

                                            <div
                                                class="w-full bg-gradient-to-t from-indigo-600 to-indigo-400 rounded-none transition-all duration-500"
                                                :style="{ height: `${attendanceTrends.overall[idx]}%` }"
                                            />
                                        </div>
                                        <span class="text-xs font-semibold text-slate-600 dark:text-slate-400">
                                            {{ day }}
                                        </span>
                                        <span class="text-[11px] font-bold text-slate-900 dark:text-white tabular-nums">
                                            {{ attendanceTrends.overall[idx] }}%
                                        </span>
                                    </div>
                                </div>

                                <!-- Level legend -->
                                <div class="pt-4 border-t border-slate-100 dark:border-slate-800 flex flex-wrap items-center justify-between gap-4 text-xs">
                                    <div class="flex items-center gap-4">
                                        <div class="flex items-center gap-1.5">
                                            <div class="w-3 h-3 rounded-none bg-emerald-500" />
                                            <span class="text-slate-600 dark:text-slate-400">Primary (97.0% avg)</span>
                                        </div>
                                        <div class="flex items-center gap-1.5">
                                            <div class="w-3 h-3 rounded-none bg-indigo-500" />
                                            <span class="text-slate-600 dark:text-slate-400">JHS (95.0% avg)</span>
                                        </div>
                                        <div class="flex items-center gap-1.5">
                                            <div class="w-3 h-3 rounded-none bg-purple-500" />
                                            <span class="text-slate-600 dark:text-slate-400">SHS (96.6% avg)</span>
                                        </div>
                                    </div>
                                    <button class="text-indigo-600 font-semibold hover:underline">
                                        View Full Report →
                                    </button>
                                </div>
                            </div>
                        </Card>
                    </div>

                    <!-- Live Activities Feed (Right 1 Column) -->
                    <div class="space-y-6">
                        <Card title="Live Activity Stream" subtitle="Recent submissions, payments & logs">
                            <div class="divide-y divide-slate-100 dark:divide-slate-800">
                                <div
                                    v-for="item in recentActivities"
                                    :key="item.id"
                                    class="py-3.5 first:pt-0 last:pb-0 flex items-start gap-3"
                                >
                                    <img
                                        :src="item.avatar"
                                        :alt="item.user"
                                        class="w-9 h-9 rounded-none object-cover ring-2 ring-slate-100 shrink-0 mt-0.5"
                                    />
                                    <div class="flex-1 min-w-0 space-y-1">
                                        <div class="flex items-center justify-between">
                                            <p class="text-xs font-semibold text-slate-900 dark:text-white truncate">
                                                {{ item.user }}
                                            </p>
                                            <Badge
                                                :variant="item.level === 'PRIMARY' ? 'success' : item.level === 'JHS' ? 'primary' : 'purple'"
                                                size="sm"
                                            >
                                                {{ item.level }}
                                            </Badge>
                                        </div>
                                        <p class="text-xs text-slate-600 dark:text-slate-300 leading-relaxed">
                                            {{ item.action }}
                                        </p>
                                        <p class="text-[10px] text-slate-400">
                                            {{ item.time }}
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </Card>
                    </div>
                </div>
            </div>

            <!-- Modal: Admit New Student -->
            <Modal
                :show="isAdmitModalOpen"
                title="Student Admission Wizard"
                description="Enroll a new student into Primary, JHS, or SHS"
                max-width="lg"
                @close="isAdmitModalOpen = false"
            >
                <form class="space-y-4" @submit.prevent="handleStudentSubmit">
                    <Input
                        v-model="newStudent.name"
                        label="Full Student Name"
                        placeholder="e.g. Kwame Mensah"
                        type="text"
                        :is-name="true"
                        :maxlength="60"
                        :minlength="3"
                        :trim="true"
                        :show-counter="true"
                        required
                    />

                    <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                        <Select
                            v-model="newStudent.level"
                            label="School Level"
                            :options="[
                                { value: 'PRIMARY', label: 'Primary School' },
                                { value: 'JHS', label: 'Junior High School' },
                                { value: 'SHS', label: 'Senior High School' },
                            ]"
                            required
                        />

                        <Select
                            v-if="newStudent.level === 'PRIMARY'"
                            v-model="newStudent.class"
                            label="Class / Grade"
                            :options="['KG 1', 'KG 2', 'Primary 1', 'Primary 2', 'Primary 3', 'Primary 4', 'Primary 5', 'Primary 6']"
                        />

                        <Select
                            v-else-if="newStudent.level === 'JHS'"
                            v-model="newStudent.class"
                            label="JHS Class"
                            :options="['JHS 1-A', 'JHS 1-B', 'JHS 2-A', 'JHS 2-B', 'JHS 3-A', 'JHS 3-B']"
                        />

                        <Select
                            v-else
                            v-model="newStudent.class"
                            label="SHS Form"
                            :options="['SHS 1', 'SHS 2', 'SHS 3']"
                        />
                    </div>

                    <!-- Dynamic Fields for SHS (Programs & Boarding) -->
                    <div v-if="newStudent.level === 'SHS'" class="p-3.5 rounded-none bg-purple-50/70 border border-purple-100 space-y-3">
                        <p class="text-xs font-bold text-purple-900 uppercase tracking-wider">
                            SHS Program & Boarding Setup
                        </p>
                        <div class="grid grid-cols-1 sm:grid-cols-2 gap-3">
                            <Select
                                v-model="newStudent.shsProgram"
                                label="Program / Track"
                                :options="['General Science', 'Business', 'General Arts', 'Visual Arts', 'Home Economics']"
                            />
                            <Select
                                v-model="newStudent.residency"
                                label="Residency Status"
                                :options="[
                                    { value: 'DAY', label: 'Day Student' },
                                    { value: 'BOARDER', label: 'Boarder (House Allocated)' },
                                ]"
                            />
                        </div>
                    </div>

                    <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                        <Input
                            v-model="newStudent.guardianName"
                            label="Parent / Guardian Name"
                            placeholder="e.g. Mr. Samuel Mensah"
                            type="text"
                            :is-name="true"
                            :maxlength="60"
                            :minlength="3"
                            :trim="true"
                            required
                        />
                        <Input
                            v-model="newStudent.guardianPhone"
                            label="Guardian Phone Number"
                            placeholder="+233 24 000 0000"
                            type="tel"
                            :maxlength="20"
                            :no-whitespace="true"
                            required
                        />
                    </div>
                </form>

                <template #footer>
                    <Button variant="ghost" size="sm" @click="isAdmitModalOpen = false">
                        Cancel
                    </Button>
                    <Button variant="primary" size="sm" @click="handleStudentSubmit">
                        Complete Admission
                    </Button>
                </template>
            </Modal>

            <!-- Modal: Quick Attendance -->
            <Modal
                :show="isAttendanceModalOpen"
                title="Quick Attendance Roll Call"
                description="Take attendance for assigned classroom"
                max-width="md"
                @close="isAttendanceModalOpen = false"
            >
                <div class="space-y-4">
                    <Select
                        label="Select Section"
                        :options="['Primary 4-B (28 Students)', 'JHS 2-A (32 Students)', 'SHS 2 Science (35 Students)']"
                    />
                    <div class="p-4 rounded-none bg-emerald-50/80 border border-emerald-100 text-xs text-emerald-900 space-y-1">
                        <p class="font-bold">Daily Roll Call Mode</p>
                        <p>All 35 students default to 'Present'. Click on any student to toggle 'Absent', 'Late', or 'Excused'.</p>
                    </div>
                </div>

                <template #footer>
                    <Button variant="ghost" size="sm" @click="isAttendanceModalOpen = false">Cancel</Button>
                    <Button
                        variant="success"
                        size="sm"
                        @click="() => {
                            isAttendanceModalOpen = false;
                            triggerActionFeedback('Attendance roll call recorded successfully!');
                        }"
                    >
                        Save Roll Call
                    </Button>
                </template>
            </Modal>

            <!-- Modal: Quick Fee Payment -->
            <Modal
                :show="isPaymentModalOpen"
                title="Record Fee Payment & Receipt"
                description="Process tuition or boarding fee collection"
                max-width="md"
                @close="isPaymentModalOpen = false"
            >
                <div class="space-y-4">
                    <Input
                        label="Student ID or Name"
                        placeholder="Search student e.g. STU-2025-0842"
                        type="text"
                        :maxlength="30"
                        :trim="true"
                    />
                    <Input
                        label="Amount Received (GH₵)"
                        placeholder="450.00"
                        type="number"
                        min="1"
                        max="50000"
                    />
                    <Select
                        label="Payment Method"
                        :options="['Mobile Money (MTN/Telecel)', 'Bank Deposit / Transfer', 'Cash at Bursary', 'Debit/Credit Card']"
                    />
                </div>

                <template #footer>
                    <Button variant="ghost" size="sm" @click="isPaymentModalOpen = false">Cancel</Button>
                    <Button
                        variant="primary"
                        size="sm"
                        @click="() => {
                            isPaymentModalOpen = false;
                            triggerActionFeedback('Payment of GH₵450 recorded & official receipt generated!');
                        }"
                    >
                        Process Payment
                    </Button>
                </template>
            </Modal>
        </template>
    </AppLayout>
</template>
