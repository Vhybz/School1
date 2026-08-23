<script setup lang="ts">
import { ref, computed } from 'vue';
import { Head } from '@inertiajs/vue3';
import AppLayout from '@/layouts/AppLayout.vue';
import Card from '@/components/ui/Card.vue';
import Badge from '@/components/ui/Badge.vue';
import Button from '@/components/ui/Button.vue';
import {
    Layers,
    Plus,
    Users,
    School,
    DoorOpen,
    UserCheck,
} from 'lucide-vue-next';

interface ClassItem {
    id: number;
    name: string;
    code: string;
    level: 'PRIMARY' | 'JHS' | 'SHS';
    level_name: string;
    sections_count: number;
    total_students: number;
    sections: {
        id: number;
        name: string;
        capacity: number;
        enrolled: number;
        room: string;
        teacher: string;
    }[];
}

interface Props {
    classes: ClassItem[];
    schoolLevels: any[];
}

const props = defineProps<Props>();
const activeTab = ref<'ALL' | 'PRIMARY' | 'JHS' | 'SHS'>('ALL');

const filteredClasses = computed(() => {
    if (activeTab.value === 'ALL') return props.classes;
    return props.classes.filter((c) => c.level === activeTab.value);
});
</script>

<template>
    <AppLayout title="Classes & Sections">
        <Head title="Classes & Classrooms - Mmeredane Estate JHS & Primary" />

        <div class="max-w-7xl mx-auto space-y-6">
            <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
                <div>
                    <h1 class="text-2xl font-bold font-display text-slate-900 dark:text-white tracking-tight">
                        Classes & Section Allocations
                    </h1>
                    <p class="text-xs sm:text-sm text-slate-500 mt-1">
                        Configure classroom streams, student seat capacities, and designated form masters.
                    </p>
                </div>

                <!-- Level Tabs -->
                <div class="inline-flex p-1 bg-slate-100 dark:bg-slate-800 rounded-2xl border border-slate-200/80">
                    <button
                        type="button"
                        :class="[
                            'px-3 py-1.5 text-xs font-semibold rounded-xl transition-all',
                            activeTab === 'ALL' ? 'bg-white dark:bg-slate-900 text-indigo-600 shadow-xs' : 'text-slate-500 hover:text-slate-900',
                        ]"
                        @click="activeTab = 'ALL'"
                    >
                        All Tiers
                    </button>
                    <button
                        type="button"
                        :class="[
                            'px-3 py-1.5 text-xs font-semibold rounded-xl transition-all',
                            activeTab === 'PRIMARY' ? 'bg-white dark:bg-slate-900 text-emerald-600 shadow-xs' : 'text-slate-500 hover:text-slate-900',
                        ]"
                        @click="activeTab = 'PRIMARY'"
                    >
                        Primary (KG-P6)
                    </button>
                    <button
                        type="button"
                        :class="[
                            'px-3 py-1.5 text-xs font-semibold rounded-xl transition-all',
                            activeTab === 'JHS' ? 'bg-white dark:bg-slate-900 text-indigo-600 shadow-xs' : 'text-slate-500 hover:text-slate-900',
                        ]"
                        @click="activeTab = 'JHS'"
                    >
                        JHS (1-3)
                    </button>
                    <button
                        type="button"
                        :class="[
                            'px-3 py-1.5 text-xs font-semibold rounded-xl transition-all',
                            activeTab === 'SHS' ? 'bg-white dark:bg-slate-900 text-purple-600 shadow-xs' : 'text-slate-500 hover:text-slate-900',
                        ]"
                        @click="activeTab = 'SHS'"
                    >
                        SHS (1-3)
                    </button>
                </div>
            </div>

            <!-- Classes Grid -->
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
                <Card
                    v-for="item in filteredClasses"
                    :key="item.id"
                    hoverable
                    class="space-y-4"
                >
                    <div class="flex items-start justify-between">
                        <div>
                            <Badge
                                :variant="item.level === 'PRIMARY' ? 'success' : item.level === 'JHS' ? 'primary' : 'purple'"
                                size="sm"
                            >
                                {{ item.level }}
                            </Badge>
                            <h3 class="text-base font-bold text-slate-900 dark:text-white mt-1.5">
                                {{ item.name }}
                            </h3>
                            <span class="text-xs text-slate-400 font-mono">{{ item.code }}</span>
                        </div>
                        <div class="text-right">
                            <span class="text-lg font-bold text-slate-900 dark:text-white">{{ item.total_students }}</span>
                            <span class="text-xs text-slate-400 block">Enrolled</span>
                        </div>
                    </div>

                    <!-- Sections List -->
                    <div class="space-y-2 pt-2 border-t border-slate-100 dark:border-slate-800">
                        <div
                            v-for="sec in item.sections"
                            :key="sec.id"
                            class="p-2.5 rounded-none bg-slate-50 dark:bg-slate-800/80 text-xs flex items-center justify-between"
                        >
                            <div>
                                <p class="font-bold text-slate-800 dark:text-slate-200">{{ sec.name }}</p>
                                <p class="text-[11px] text-slate-400">Teacher: {{ sec.teacher }}</p>
                            </div>
                            <div class="text-right">
                                <span class="font-semibold text-indigo-600">{{ sec.enrolled }}/{{ sec.capacity }}</span>
                                <span class="text-[10px] text-slate-400 block">{{ sec.room }}</span>
                            </div>
                        </div>
                    </div>
                </Card>
            </div>
        </div>
    </AppLayout>
</template>
