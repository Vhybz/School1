<script setup lang="ts">
import { Head } from '@inertiajs/vue3';
import AppLayout from '@/layouts/AppLayout.vue';
import Card from '@/components/ui/Card.vue';
import Badge from '@/components/ui/Badge.vue';
import Button from '@/components/ui/Button.vue';
import {
    Calendar,
    Plus,
    CheckCircle2,
    Clock,
} from 'lucide-vue-next';

interface Props {
    academicYears: any[];
}

defineProps<Props>();
</script>

<template>
    <AppLayout title="Academic Cycles">
        <Head title="Academic Cycles & Terms - Mmeredane Estate JHS & Primary" />

        <div class="max-w-7xl mx-auto space-y-6">
            <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
                <div>
                    <h1 class="text-2xl font-bold font-display text-slate-900 dark:text-white tracking-tight">
                        Academic Years & Term Configuration
                    </h1>
                    <p class="text-xs sm:text-sm text-slate-500 mt-1">
                        Manage school calendar sessions, active term locks, and annual promotions rollover.
                    </p>
                </div>
                <Button variant="primary" size="sm">
                    <template #prefix><Plus class="w-4 h-4" /></template>
                    Add Academic Year
                </Button>
            </div>

            <div class="space-y-6">
                <Card
                    v-for="year in academicYears"
                    :key="year.id"
                    hoverable
                    :class="[
                        year.is_current ? 'border-2 !border-indigo-600' : '',
                    ]"
                >
                    <template #header>
                        <div class="flex items-center justify-between w-full">
                            <div class="flex items-center gap-3">
                                <div class="w-10 h-10 rounded-xl bg-indigo-50 dark:bg-indigo-950/60 text-indigo-600 flex items-center justify-center font-bold">
                                    <Calendar class="w-5 h-5" />
                                </div>
                                <div>
                                    <h3 class="text-base font-bold text-slate-900 dark:text-white">{{ year.name }}</h3>
                                    <p class="text-xs text-slate-400 font-mono">{{ year.code }}</p>
                                </div>
                            </div>
                            <Badge v-if="year.is_current" variant="success" size="md" dot>
                                Active Session
                            </Badge>
                        </div>
                    </template>

                    <div class="grid grid-cols-1 md:grid-cols-3 gap-4 pt-2">
                        <div
                            v-for="term in year.terms"
                            :key="term.id"
                            class="p-4 rounded-2xl bg-slate-50 dark:bg-slate-800/70 border border-slate-100 dark:border-slate-700 space-y-2"
                        >
                            <div class="flex items-center justify-between">
                                <h4 class="font-bold text-sm text-slate-900 dark:text-white">{{ term.name }}</h4>
                                <Badge v-if="term.is_current" variant="primary" size="sm">Current</Badge>
                            </div>
                            <p class="text-xs text-slate-400">
                                {{ term.start_date }} → {{ term.end_date }}
                            </p>
                        </div>
                    </div>
                </Card>
            </div>
        </div>
    </AppLayout>
</template>
