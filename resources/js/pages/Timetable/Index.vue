<script setup lang="ts">
import { ref, computed } from 'vue';
import { Head } from '@inertiajs/vue3';
import AppLayout from '@/layouts/AppLayout.vue';
import Card from '@/components/ui/Card.vue';
import Badge from '@/components/ui/Badge.vue';
import Button from '@/components/ui/Button.vue';
import Select from '@/components/ui/Select.vue';
import {
    Clock,
    Calendar,
    Printer,
    Download,
    BookOpen,
    User,
    DoorOpen,
} from 'lucide-vue-next';

interface Slot {
    id: number;
    day: number;
    start_time: string;
    end_time: string;
    subject: string;
    subject_code: string;
    teacher: string;
    room: string;
}

interface Props {
    classes: any[];
    slots: Slot[];
    currentSection: any;
}

const props = defineProps<Props>();

const days = [
    { id: 1, name: 'Monday' },
    { id: 2, name: 'Tuesday' },
    { id: 3, name: 'Wednesday' },
    { id: 4, name: 'Thursday' },
    { id: 5, name: 'Friday' },
];

const timePeriods = [
    '08:00 - 09:00',
    '09:00 - 10:00',
    '10:30 - 11:30',
    '11:30 - 12:30',
    '13:30 - 14:30',
];

const getSlotForDayAndPeriod = (dayId: number, periodStr: string) => {
    const [start] = periodStr.split(' - ');
    return props.slots.find((s) => s.day === dayId && s.start_time === start);
};
</script>

<template>
    <AppLayout title="Timetable Schedule">
        <Head title="Weekly Timetable - Mmeredane Estate JHS & Primary" />

        <div class="max-w-7xl mx-auto space-y-6">
            <!-- Header -->
            <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
                <div>
                    <h1 class="text-2xl font-bold font-display text-slate-900 dark:text-white tracking-tight">
                        Weekly Academic Timetable
                    </h1>
                    <p class="text-xs sm:text-sm text-slate-500 mt-1">
                        View class periods, teacher room allocations, and collision-free schedules.
                    </p>
                </div>

                <div class="flex items-center gap-3">
                    <Button variant="outline" size="sm" @click="window.print()">
                        <template #prefix><Printer class="w-4 h-4 text-slate-500" /></template>
                        Print Timetable
                    </Button>
                </div>
            </div>

            <!-- Class & Stream Selector -->
            <Card compact class="!p-4">
                <div class="flex flex-wrap items-center justify-between gap-4">
                    <div class="flex items-center gap-3">
                        <span class="text-xs font-bold text-slate-400 uppercase tracking-wider">Active Classroom:</span>
                        <Badge variant="purple" size="lg">SHS 2 Science — Stream A</Badge>
                    </div>
                    <span class="text-xs text-slate-500 font-medium">Term 2 • 30 Periods Weekly</span>
                </div>
            </Card>

            <!-- Weekly Timetable Matrix Grid -->
            <Card class="!p-0 overflow-hidden">
                <div class="overflow-x-auto">
                    <table class="w-full text-left border-collapse">
                        <thead>
                            <tr class="bg-slate-50 dark:bg-slate-800/80 border-b border-slate-200 dark:border-slate-800 text-xs font-bold text-slate-500 uppercase tracking-wider">
                                <th class="p-4 w-32 border-r border-slate-200 dark:border-slate-800">Time Slot</th>
                                <th v-for="d in days" :key="d.id" class="p-4 text-center border-r border-slate-200 dark:border-slate-800 last:border-r-0">
                                    {{ d.name }}
                                </th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-slate-100 dark:divide-slate-800 text-xs">
                            <tr v-for="period in timePeriods" :key="period" class="hover:bg-slate-50/50">
                                <td class="p-4 font-mono font-semibold text-slate-700 dark:text-slate-300 bg-slate-50/50 dark:bg-slate-800/30 border-r border-slate-200 dark:border-slate-800">
                                    <div class="flex items-center gap-1.5">
                                        <Clock class="w-3.5 h-3.5 text-indigo-500" />
                                        <span>{{ period }}</span>
                                    </div>
                                </td>

                                <td
                                    v-for="d in days"
                                    :key="d.id"
                                    class="p-3 border-r border-slate-200 dark:border-slate-800 last:border-r-0 align-top"
                                >
                                    <div
                                        v-if="getSlotForDayAndPeriod(d.id, period)"
                                        class="p-3 rounded-none bg-indigo-50/80 dark:bg-indigo-950/40 border border-indigo-100 dark:border-indigo-900/60 space-y-1.5 shadow-xs"
                                    >
                                        <p class="font-bold text-indigo-950 dark:text-indigo-200">
                                            {{ getSlotForDayAndPeriod(d.id, period)?.subject }}
                                        </p>
                                        <div class="flex items-center justify-between text-[11px] text-slate-500 dark:text-slate-400">
                                            <span class="flex items-center gap-1">
                                                <User class="w-3 h-3 text-slate-400" />
                                                {{ getSlotForDayAndPeriod(d.id, period)?.teacher }}
                                            </span>
                                            <span class="font-mono bg-white dark:bg-slate-900 px-1.5 py-0.5 rounded-none border border-slate-200 dark:border-slate-700">
                                                {{ getSlotForDayAndPeriod(d.id, period)?.room }}
                                            </span>
                                        </div>
                                    </div>
                                    <div v-else class="h-16 flex items-center justify-center text-slate-300 dark:text-slate-700 text-xs">
                                        — Free Period —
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
