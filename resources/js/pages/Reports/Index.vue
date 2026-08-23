<script setup lang="ts">
import { Head } from '@inertiajs/vue3';
import AppLayout from '@/layouts/AppLayout.vue';
import Card from '@/components/ui/Card.vue';
import Badge from '@/components/ui/Badge.vue';
import Button from '@/components/ui/Button.vue';
import {
    TrendingUp,
    Download,
    CalendarCheck,
    DollarSign,
    Award,
    Sparkles,
} from 'lucide-vue-next';

interface Props {
    schoolLevels: any[];
    stats: {
        total_students: number;
        avg_attendance: number;
        total_revenue: number;
        outstanding_debt: number;
        pass_rate: number;
    };
}

defineProps<Props>();
</script>

<template>
    <AppLayout title="Analytics & Executive Reports">
        <Head title="Reports & Analytics - Mmeredane Estate JHS & Primary" />

        <div class="max-w-7xl mx-auto space-y-6">
            <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
                <div>
                    <h1 class="text-2xl font-bold font-display text-slate-900 dark:text-white tracking-tight">
                        Institutional Analytics & Executive Reports
                    </h1>
                    <p class="text-xs sm:text-sm text-slate-500 mt-1">
                        High-level financial summaries, enrollment trends, and academic performance diagnostics.
                    </p>
                </div>
                <Button variant="primary" size="sm">
                    <template #prefix><Download class="w-4 h-4" /></template>
                    Export Comprehensive PDF
                </Button>
            </div>

            <!-- Stats Grid -->
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-5">
                <Card hoverable>
                    <p class="text-xs font-semibold text-slate-400 uppercase">Term Revenue</p>
                    <h3 class="text-2xl font-bold font-display text-slate-900 dark:text-white mt-1 tabular-nums">
                        GH₵{{ stats.total_revenue.toLocaleString() }}
                    </h3>
                    <Badge variant="success" size="sm" class="mt-2">84.5% Recovery Rate</Badge>
                </Card>

                <Card hoverable>
                    <p class="text-xs font-semibold text-slate-400 uppercase">Outstanding Balance</p>
                    <h3 class="text-2xl font-bold font-display text-rose-600 mt-1 tabular-nums">
                        GH₵{{ stats.outstanding_debt.toLocaleString() }}
                    </h3>
                    <Badge variant="danger" size="sm" class="mt-2">Action Required</Badge>
                </Card>

                <Card hoverable>
                    <p class="text-xs font-semibold text-slate-400 uppercase">Overall Attendance</p>
                    <h3 class="text-2xl font-bold font-display text-slate-900 dark:text-white mt-1 tabular-nums">
                        {{ stats.avg_attendance }}%
                    </h3>
                    <Badge variant="primary" size="sm" class="mt-2">Above 95% Benchmark</Badge>
                </Card>

                <Card hoverable>
                    <p class="text-xs font-semibold text-slate-400 uppercase">Academic Pass Rate</p>
                    <h3 class="text-2xl font-bold font-display text-slate-900 dark:text-white mt-1 tabular-nums">
                        {{ stats.pass_rate }}%
                    </h3>
                    <Badge variant="purple" size="sm" class="mt-2">Distinction Category</Badge>
                </Card>
            </div>
        </div>
    </AppLayout>
</template>
