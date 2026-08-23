<script setup lang="ts">
import { ref, computed } from 'vue';
import { Head } from '@inertiajs/vue3';
import AppLayout from '@/layouts/AppLayout.vue';
import Card from '@/components/ui/Card.vue';
import Badge from '@/components/ui/Badge.vue';
import Button from '@/components/ui/Button.vue';
import Input from '@/components/ui/Input.vue';
import {
    Users,
    Search,
    UserPlus,
    Mail,
    Phone,
    BookOpen,
    Clock,
    Award,
} from 'lucide-vue-next';

interface Teacher {
    id: number;
    name: string;
    email: string;
    phone: string;
    avatar: string;
    employee_code: string;
    designation: string;
    specialization: string;
    level: string;
    assigned_classes: string[];
    weekly_periods: number;
    status: string;
}

interface Props {
    teachers: Teacher[];
    schoolLevels: any[];
}

const props = defineProps<Props>();
const searchQuery = ref('');

const filteredTeachers = computed(() => {
    return props.teachers.filter(
        (t) =>
            t.name.toLowerCase().includes(searchQuery.value.toLowerCase()) ||
            t.specialization.toLowerCase().includes(searchQuery.value.toLowerCase())
    );
});
</script>

<template>
    <AppLayout title="Teachers & Faculty">
        <Head title="Teachers & Faculty - Mmeredane Estate JHS & Primary" />

        <div class="max-w-7xl mx-auto space-y-6">
            <!-- Header -->
            <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
                <div>
                    <h1 class="text-2xl font-bold font-display text-slate-900 dark:text-white tracking-tight">
                        Teachers & Faculty Roster
                    </h1>
                    <p class="text-xs sm:text-sm text-slate-500 mt-1">
                        Academic staff directory, workload hours, subject allocations, and departments.
                    </p>
                </div>
                <Button variant="primary" size="sm">
                    <template #prefix><UserPlus class="w-4 h-4" /></template>
                    Add New Teacher
                </Button>
            </div>

            <!-- Search -->
            <Card compact class="!p-4">
                <Input v-model="searchQuery" placeholder="Search teachers by name or subject specialization...">
                    <template #prefix><Search class="w-4 h-4 text-slate-400" /></template>
                </Input>
            </Card>

            <!-- Faculty Cards Grid -->
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5">
                <Card
                    v-for="teacher in filteredTeachers"
                    :key="teacher.id"
                    hoverable
                    class="relative"
                >
                    <div class="flex items-start gap-4">
                        <img
                            :src="teacher.avatar"
                            :alt="teacher.name"
                            class="w-14 h-14 rounded-2xl object-cover ring-2 ring-indigo-500/20 shrink-0"
                        />
                        <div class="flex-1 min-w-0">
                            <h3 class="text-sm font-bold text-slate-900 dark:text-white truncate">
                                {{ teacher.name }}
                            </h3>
                            <p class="text-xs text-indigo-600 dark:text-indigo-400 font-medium truncate">
                                {{ teacher.designation }}
                            </p>
                            <Badge variant="purple" size="sm" class="mt-2">
                                {{ teacher.specialization }}
                            </Badge>
                        </div>
                    </div>

                    <div class="mt-4 pt-4 border-t border-slate-100 dark:border-slate-800 space-y-2 text-xs">
                        <div class="flex items-center justify-between text-slate-600 dark:text-slate-400">
                            <span class="flex items-center gap-1.5"><Clock class="w-3.5 h-3.5 text-slate-400" /> Workload</span>
                            <span class="font-bold text-slate-900 dark:text-white">{{ teacher.weekly_periods }} periods / week</span>
                        </div>
                        <div class="flex items-center justify-between text-slate-600 dark:text-slate-400">
                            <span class="flex items-center gap-1.5"><BookOpen class="w-3.5 h-3.5 text-slate-400" /> Assigned</span>
                            <span class="font-medium truncate max-w-[160px]">{{ teacher.assigned_classes.join(', ') }}</span>
                        </div>
                    </div>

                    <template #footer>
                        <div class="flex items-center justify-between gap-2 w-full text-xs">
                            <a :href="`tel:${teacher.phone}`" class="inline-flex items-center gap-1 text-slate-600 hover:text-indigo-600 font-medium">
                                <Phone class="w-3.5 h-3.5" /> Call
                            </a>
                            <a :href="`mailto:${teacher.email}`" class="inline-flex items-center gap-1 text-slate-600 hover:text-indigo-600 font-medium">
                                <Mail class="w-3.5 h-3.5" /> Email
                            </a>
                        </div>
                    </template>
                </Card>
            </div>
        </div>
    </AppLayout>
</template>
