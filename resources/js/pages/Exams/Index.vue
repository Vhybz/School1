<script setup lang="ts">
import { ref } from 'vue';
import { Head } from '@inertiajs/vue3';
import AppLayout from '@/layouts/AppLayout.vue';
import Card from '@/components/ui/Card.vue';
import Badge from '@/components/ui/Badge.vue';
import Button from '@/components/ui/Button.vue';
import {
    FileSpreadsheet,
    Plus,
    Calendar,
    Award,
    CheckCircle2,
} from 'lucide-vue-next';

interface ExamItem {
    id: number;
    name: string;
    level: string;
    start_date: string;
    end_date: string;
    records_count: number;
    records: {
        id: number;
        student: string;
        subject: string;
        class_score: number;
        exam_score: number;
        total_score: number;
        grade: string;
        remarks: string;
    }[];
}

interface Props {
    exams: ExamItem[];
    schoolLevels: any[];
    currentTerm: any;
}

const props = defineProps<Props>();
const selectedExam = ref<ExamItem | null>(props.exams[0] || null);
</script>

<template>
    <AppLayout title="Examinations">
        <Head title="Examinations & Marks - Mmeredane Estate JHS & Primary" />

        <div class="max-w-7xl mx-auto space-y-6">
            <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
                <div>
                    <h1 class="text-2xl font-bold font-display text-slate-900 dark:text-white tracking-tight">
                        Examinations & Marks Entry
                    </h1>
                    <p class="text-xs sm:text-sm text-slate-500 mt-1">
                        Continuous Assessment (SBA 30%) + Terminal Exam (70%) with automatic WASSCE & Stanine grades.
                    </p>
                </div>
                <Button variant="primary" size="sm">
                    <template #prefix><Plus class="w-4 h-4" /></template>
                    Create Examination
                </Button>
            </div>

            <!-- Exams Cards Grid -->
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5">
                <Card
                    v-for="exam in exams"
                    :key="exam.id"
                    hoverable
                    :class="[
                        'cursor-pointer transition-all',
                        selectedExam?.id === exam.id ? 'ring-2 ring-indigo-500 bg-indigo-50/20' : '',
                    ]"
                    @click="selectedExam = exam"
                >
                    <div class="flex items-start justify-between">
                        <div class="space-y-1">
                            <Badge variant="purple" size="sm">{{ exam.level }}</Badge>
                            <h3 class="text-base font-bold text-slate-900 dark:text-white pt-1">{{ exam.name }}</h3>
                            <p class="text-xs text-slate-400 flex items-center gap-1">
                                <Calendar class="w-3.5 h-3.5" /> {{ exam.start_date }} - {{ exam.end_date }}
                            </p>
                        </div>
                    </div>
                </Card>
            </div>

            <!-- Marks Entry Ledger -->
            <Card v-if="selectedExam" title="Candidate Marks Entry Sheet" :subtitle="`${selectedExam.name} • Class Score + Terminal Exam`">
                <div class="overflow-x-auto">
                    <table class="w-full text-left text-xs sm:text-sm">
                        <thead class="bg-slate-50 dark:bg-slate-800/80 border-b border-slate-200 text-[11px] font-bold text-slate-500 uppercase tracking-wider">
                            <tr>
                                <th class="py-3 px-4">Student</th>
                                <th class="py-3 px-4">Subject</th>
                                <th class="py-3 px-4 text-center">Class Score (30%)</th>
                                <th class="py-3 px-4 text-center">Exam Score (70%)</th>
                                <th class="py-3 px-4 text-center">Total (100%)</th>
                                <th class="py-3 px-4 text-center">Grade</th>
                                <th class="py-3 px-4">Remarks</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-slate-100 dark:divide-slate-800">
                            <tr v-for="rec in selectedExam.records" :key="rec.id" class="hover:bg-slate-50/50">
                                <td class="py-3 px-4 font-semibold text-slate-900 dark:text-white">{{ rec.student }}</td>
                                <td class="py-3 px-4 text-slate-600 dark:text-slate-300">{{ rec.subject }}</td>
                                <td class="py-3 px-4 text-center font-mono font-medium">{{ rec.class_score }}</td>
                                <td class="py-3 px-4 text-center font-mono font-medium">{{ rec.exam_score }}</td>
                                <td class="py-3 px-4 text-center font-mono font-bold text-indigo-600 dark:text-indigo-400">{{ rec.total_score }}</td>
                                <td class="py-3 px-4 text-center">
                                    <Badge :variant="rec.grade === 'A1' ? 'success' : 'primary'" size="sm">{{ rec.grade }}</Badge>
                                </td>
                                <td class="py-3 px-4 text-xs text-slate-500">{{ rec.remarks }}</td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </Card>
        </div>
    </AppLayout>
</template>
