<script setup lang="ts">
import { ref } from 'vue';
import { Head } from '@inertiajs/vue3';
import AppLayout from '@/layouts/AppLayout.vue';
import Card from '@/components/ui/Card.vue';
import Badge from '@/components/ui/Badge.vue';
import Button from '@/components/ui/Button.vue';
import {
    Sparkles,
    Printer,
    Download,
    Award,
    School,
    GraduationCap,
    CheckCircle2,
} from 'lucide-vue-next';

interface ReportCardItem {
    id: number;
    student_name: string;
    admission_no: string;
    level: string;
    class_name: string;
    program?: string;
    house?: string;
    total_marks: number;
    average_score: number;
    gpa_score: number;
    position: string;
    attendance_percentage: number;
    teacher_remarks: string;
    principal_remarks: string;
    status: string;
    subjects: {
        name: string;
        class_score: number;
        exam_score: number;
        total: number;
        grade: string;
        remarks: string;
    }[];
    traits: Record<string, string>;
}

interface Props {
    reportCards: ReportCardItem[];
    schoolLevels: any[];
    academicYear: any;
    currentTerm: any;
}

const props = defineProps<Props>();
const activeReport = ref<ReportCardItem | null>(props.reportCards[0] || null);

const printReport = () => {
    window.print();
};
</script>

<template>
    <AppLayout title="Terminal Report Cards">
        <Head title="Terminal Report Cards - Mmeredane Estate JHS & Primary" />

        <div class="max-w-7xl mx-auto space-y-6">
            <!-- Action Bar -->
            <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4 print:hidden">
                <div>
                    <h1 class="text-2xl font-bold font-display text-slate-900 dark:text-white tracking-tight">
                        Terminal Academic Report Cards
                    </h1>
                    <p class="text-xs sm:text-sm text-slate-500 mt-1">
                        Level-adaptive printable assessment dossiers for Primary, JHS, and SHS candidates.
                    </p>
                </div>

                <div class="flex items-center gap-3">
                    <Button variant="primary" size="sm" @click="printReport">
                        <template #prefix><Printer class="w-4 h-4" /></template>
                        Print Official Report Card
                    </Button>
                </div>
            </div>

            <!-- Printable Official Report Card Document -->
            <div
                v-if="activeReport"
                class="bg-white dark:bg-slate-900 rounded-none p-6 sm:p-10 border border-slate-200 dark:border-slate-800 shadow-xl space-y-8 print:shadow-none print:border-0 print:p-0"
            >
                <!-- School Header -->
                <div class="flex items-center justify-between pb-6 border-b-2 border-slate-900 dark:border-slate-100">
                    <div class="flex items-center gap-4">
                        <div class="w-16 h-16 rounded-none bg-indigo-600 flex items-center justify-center text-white font-bold text-2xl">
                            <School class="w-8 h-8" />
                        </div>
                        <div>
                            <h2 class="text-xl sm:text-2xl font-black font-display text-slate-900 dark:text-white tracking-tight">
                                MMEREDANE ESTATE JHS & PRIMARY SCHOOL
                            </h2>
                            <p class="text-xs text-slate-500 uppercase tracking-widest font-semibold">
                                Basic Education • KG 1 to JHS 3 • GES Curriculum
                            </p>
                            <p class="text-xs text-slate-400">P.O. Box ME 104, Mmeredane Estate • admin@mmeredane.edu.gh</p>
                        </div>
                    </div>

                    <div class="text-right">
                        <Badge variant="purple" size="lg">Official Terminal Report</Badge>
                        <p class="text-xs text-slate-500 mt-2 font-mono">{{ academicYear?.name || '2025/2026' }}</p>
                        <p class="text-xs font-bold text-indigo-600">{{ currentTerm?.name || 'Second Term' }}</p>
                    </div>
                </div>

                <!-- Student Bio Grid -->
                <div class="grid grid-cols-2 sm:grid-cols-4 gap-4 p-4 rounded-none bg-slate-50 dark:bg-slate-800/60 border border-slate-100 dark:border-slate-700 text-xs">
                    <div>
                        <span class="text-slate-400 block uppercase tracking-wider font-semibold text-[10px]">Student Name</span>
                        <strong class="text-slate-900 dark:text-white text-sm">{{ activeReport.student_name }}</strong>
                    </div>
                    <div>
                        <span class="text-slate-400 block uppercase tracking-wider font-semibold text-[10px]">Admission No.</span>
                        <strong class="font-mono text-slate-800 dark:text-slate-200 text-sm">{{ activeReport.admission_no }}</strong>
                    </div>
                    <div>
                        <span class="text-slate-400 block uppercase tracking-wider font-semibold text-[10px]">Class / Level</span>
                        <strong class="text-slate-800 dark:text-slate-200 text-sm">{{ activeReport.class_name }} ({{ activeReport.level }})</strong>
                    </div>
                    <div>
                        <span class="text-slate-400 block uppercase tracking-wider font-semibold text-[10px]">Position & GPA</span>
                        <strong class="text-indigo-600 text-sm">{{ activeReport.position }} • {{ activeReport.gpa_score }} GPA</strong>
                    </div>
                </div>

                <!-- Subject Marks Table -->
                <div class="space-y-3">
                    <h3 class="text-sm font-bold text-slate-900 dark:text-white uppercase tracking-wider">
                        Academic Performance & Subject Breakdown
                    </h3>
                    <div class="overflow-x-auto">
                        <table class="w-full text-left text-xs border border-slate-200 dark:border-slate-700">
                            <thead class="bg-slate-100 dark:bg-slate-800 font-bold uppercase text-slate-600 dark:text-slate-300">
                                <tr>
                                    <th class="p-3 border-r border-slate-200 dark:border-slate-700">Subject</th>
                                    <th class="p-3 text-center border-r border-slate-200 dark:border-slate-700">Class Score (30%)</th>
                                    <th class="p-3 text-center border-r border-slate-200 dark:border-slate-700">Terminal Exam (70%)</th>
                                    <th class="p-3 text-center border-r border-slate-200 dark:border-slate-700">Total (100%)</th>
                                    <th class="p-3 text-center border-r border-slate-200 dark:border-slate-700">Grade</th>
                                    <th class="p-3">Teacher Remarks</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-100 dark:divide-slate-800">
                                <tr v-for="s in activeReport.subjects" :key="s.name">
                                    <td class="p-3 font-semibold text-slate-900 dark:text-white border-r border-slate-200 dark:border-slate-700">{{ s.name }}</td>
                                    <td class="p-3 text-center font-mono border-r border-slate-200 dark:border-slate-700">{{ s.class_score }}</td>
                                    <td class="p-3 text-center font-mono border-r border-slate-200 dark:border-slate-700">{{ s.exam_score }}</td>
                                    <td class="p-3 text-center font-mono font-bold text-indigo-600 border-r border-slate-200 dark:border-slate-700">{{ s.total }}</td>
                                    <td class="p-3 text-center font-bold border-r border-slate-200 dark:border-slate-700">
                                        <Badge :variant="s.grade.startsWith('A') ? 'success' : 'primary'" size="sm">{{ s.grade }}</Badge>
                                    </td>
                                    <td class="p-3 text-slate-600 dark:text-slate-300">{{ s.remarks }}</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- Behavioral Traits (Primary & JHS) -->
                <div class="space-y-3">
                    <h3 class="text-sm font-bold text-slate-900 dark:text-white uppercase tracking-wider">
                        Conduct, Affective & Psychomotor Traits
                    </h3>
                    <div class="grid grid-cols-2 sm:grid-cols-4 gap-3">
                        <div
                            v-for="(rating, trait) in activeReport.traits"
                            :key="trait"
                            class="p-3 rounded-none bg-slate-50 dark:bg-slate-800/80 border border-slate-100 dark:border-slate-700 text-xs"
                        >
                            <span class="text-slate-400 block font-medium">{{ trait }}</span>
                            <span class="font-bold text-emerald-600">{{ rating }}</span>
                        </div>
                    </div>
                </div>

                <!-- Endorsements & Remarks -->
                <div class="grid grid-cols-1 sm:grid-cols-2 gap-6 pt-4 border-t border-slate-200 dark:border-slate-800 text-xs">
                    <div class="p-4 rounded-none bg-slate-50 dark:bg-slate-800 space-y-2">
                        <span class="font-bold text-slate-900 dark:text-white block uppercase tracking-wider text-[11px]">Class Master Remarks:</span>
                        <p class="text-slate-600 dark:text-slate-300 italic">{{ activeReport.teacher_remarks }}</p>
                    </div>

                    <div class="p-4 rounded-none bg-indigo-50/70 dark:bg-indigo-950/40 border border-indigo-100 space-y-2">
                        <span class="font-bold text-indigo-950 dark:text-indigo-200 block uppercase tracking-wider text-[11px]">Principal / Headmaster Remarks:</span>
                        <p class="text-indigo-900 dark:text-indigo-300 italic">{{ activeReport.principal_remarks }}</p>
                    </div>
                </div>
            </div>
        </div>
    </AppLayout>
</template>
