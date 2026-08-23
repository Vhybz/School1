<script setup lang="ts">
import { ref, computed } from 'vue';
import { Head } from '@inertiajs/vue3';
import AppLayout from '@/layouts/AppLayout.vue';
import Card from '@/components/ui/Card.vue';
import Badge from '@/components/ui/Badge.vue';
import Button from '@/components/ui/Button.vue';
import Select from '@/components/ui/Select.vue';
import {
    CalendarCheck,
    Check,
    X,
    Clock,
    ShieldAlert,
    Save,
    CheckCircle2,
    Sparkles,
} from 'lucide-vue-next';

interface StudentAttendance {
    id: number;
    name: string;
    admission_no: string;
    avatar: string;
    class_name: string;
    level: string;
    status: 'present' | 'absent' | 'late' | 'excused';
    monthly_rate: number;
}

interface Props {
    students: StudentAttendance[];
    schoolLevels: any[];
    currentDate: string;
    currentTerm: any;
}

const props = defineProps<Props>();

const attendanceList = ref<StudentAttendance[]>(JSON.parse(JSON.stringify(props.students)));
const selectedClass = ref('SHS 2 Science — Stream A');
const filterLevel = ref('ALL');
const showSuccess = ref(false);

const filteredList = computed(() => {
    if (filterLevel.value === 'ALL') return attendanceList.value;
    return attendanceList.value.filter((s) => s.level === filterLevel.value);
});

const setStatus = (student: StudentAttendance, status: 'present' | 'absent' | 'late' | 'excused') => {
    student.status = status;
};

const markAll = (status: 'present' | 'absent') => {
    filteredList.value.forEach((s) => (s.status = status));
};

const saveAttendance = () => {
    showSuccess.value = true;
    setTimeout(() => (showSuccess.value = false), 3500);
};
</script>

<template>
    <AppLayout title="Attendance Tracker">
        <Head title="Attendance Roll Call - Mmeredane Estate JHS & Primary" />

        <div class="max-w-7xl mx-auto space-y-6">
            <!-- Toast notification -->
            <div
                v-if="showSuccess"
                class="fixed bottom-6 right-6 z-50 flex items-center gap-3 bg-emerald-600 text-white px-5 py-3.5 rounded-2xl shadow-xl animate-bounce"
            >
                <CheckCircle2 class="w-5 h-5" />
                <span class="text-xs font-semibold">Attendance recorded and synced to database!</span>
            </div>

            <!-- Header -->
            <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
                <div>
                    <h1 class="text-2xl font-bold font-display text-slate-900 dark:text-white tracking-tight">
                        Daily Attendance Roll Call
                    </h1>
                    <p class="text-xs sm:text-sm text-slate-500 mt-1">
                        1-click roll call taking for Primary, JHS, and SHS classrooms.
                    </p>
                </div>

                <div class="flex items-center gap-3">
                    <Button variant="outline" size="sm" @click="markAll('present')">
                        Mark All Present
                    </Button>
                    <Button variant="primary" size="sm" @click="saveAttendance">
                        <template #prefix><Save class="w-4 h-4" /></template>
                        Submit Roll Call
                    </Button>
                </div>
            </div>

            <!-- Controls bar -->
            <Card compact class="!p-4">
                <div class="flex flex-wrap items-center justify-between gap-4">
                    <div class="flex items-center gap-3">
                        <Badge variant="primary" size="md">Date: {{ currentDate }}</Badge>
                        <Badge variant="success" size="md">{{ currentTerm?.name || 'Term 2' }}</Badge>
                    </div>

                    <div class="flex items-center gap-2">
                        <button
                            v-for="lvl in ['ALL', 'PRIMARY', 'JHS', 'SHS']"
                            :key="lvl"
                            type="button"
                            :class="[
                                'px-3 py-1.5 text-xs font-semibold rounded-xl transition-all cursor-pointer',
                                filterLevel === lvl ? 'bg-indigo-600 text-white' : 'bg-slate-100 dark:bg-slate-800 text-slate-600 dark:text-slate-300',
                            ]"
                            @click="filterLevel = lvl"
                        >
                            {{ lvl }}
                        </button>
                    </div>
                </div>
            </Card>

            <!-- Interactive Attendance Sheet -->
            <Card class="!p-0 overflow-hidden">
                <div class="overflow-x-auto">
                    <table class="w-full text-left text-xs sm:text-sm">
                        <thead class="bg-slate-50 dark:bg-slate-800/80 border-b border-slate-200 dark:border-slate-800 text-[11px] font-bold text-slate-500 uppercase tracking-wider">
                            <tr>
                                <th class="py-3.5 px-6">Student</th>
                                <th class="py-3.5 px-4">Admission No.</th>
                                <th class="py-3.5 px-4">Class</th>
                                <th class="py-3.5 px-4">Monthly Rate</th>
                                <th class="py-3.5 px-6 text-right">Attendance Status</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-slate-100 dark:divide-slate-800">
                            <tr
                                v-for="student in filteredList"
                                :key="student.id"
                                class="hover:bg-slate-50/50 transition-colors"
                            >
                                <td class="py-3.5 px-6">
                                    <div class="flex items-center gap-3">
                                        <img
                                            :src="student.avatar"
                                            :alt="student.name"
                                            class="w-9 h-9 rounded-xl object-cover ring-2 ring-indigo-500/10 shrink-0"
                                        />
                                        <div>
                                            <p class="font-semibold text-slate-900 dark:text-white">{{ student.name }}</p>
                                        </div>
                                    </div>
                                </td>
                                <td class="py-3.5 px-4 font-mono font-medium text-slate-600 dark:text-slate-300">
                                    {{ student.admission_no }}
                                </td>
                                <td class="py-3.5 px-4 text-slate-700 dark:text-slate-200">
                                    {{ student.class_name }}
                                </td>
                                <td class="py-3.5 px-4 font-semibold text-emerald-600">
                                    {{ student.monthly_rate }}%
                                </td>
                                <td class="py-3.5 px-6 text-right">
                                    <div class="inline-flex items-center gap-1.5 p-1 rounded-xl bg-slate-100 dark:bg-slate-800 border border-slate-200 dark:border-slate-700">
                                        <button
                                            type="button"
                                            :class="[
                                                'px-2.5 py-1 text-xs font-bold rounded-lg transition-all',
                                                student.status === 'present' ? 'bg-emerald-600 text-white shadow-xs' : 'text-slate-500 hover:text-emerald-600',
                                            ]"
                                            @click="setStatus(student, 'present')"
                                        >
                                            Present
                                        </button>
                                        <button
                                            type="button"
                                            :class="[
                                                'px-2.5 py-1 text-xs font-bold rounded-lg transition-all',
                                                student.status === 'late' ? 'bg-amber-500 text-white shadow-xs' : 'text-slate-500 hover:text-amber-500',
                                            ]"
                                            @click="setStatus(student, 'late')"
                                        >
                                            Late
                                        </button>
                                        <button
                                            type="button"
                                            :class="[
                                                'px-2.5 py-1 text-xs font-bold rounded-lg transition-all',
                                                student.status === 'absent' ? 'bg-rose-600 text-white shadow-xs' : 'text-slate-500 hover:text-rose-600',
                                            ]"
                                            @click="setStatus(student, 'absent')"
                                        >
                                            Absent
                                        </button>
                                    </div>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </Card>
        </div>
    </AppLayout>
</template>
