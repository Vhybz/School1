<script setup lang="ts">
import { ref, computed } from 'vue';
import { Head } from '@inertiajs/vue3';
import AppLayout from '@/layouts/AppLayout.vue';
import Card from '@/components/ui/Card.vue';
import Badge from '@/components/ui/Badge.vue';
import Button from '@/components/ui/Button.vue';
import Input from '@/components/ui/Input.vue';
import {
    BookOpen,
    Search,
    Plus,
    Layers,
    Award,
} from 'lucide-vue-next';

interface SubjectItem {
    id: number;
    name: string;
    code: string;
    type: string;
    credit_units: number;
    level: string;
    level_name: string;
}

interface Props {
    subjects: SubjectItem[];
    schoolLevels: any[];
}

const props = defineProps<Props>();
const searchQuery = ref('');
const filterLevel = ref('ALL');

const filteredSubjects = computed(() => {
    return props.subjects.filter((s) => {
        const matchesSearch =
            s.name.toLowerCase().includes(searchQuery.value.toLowerCase()) ||
            s.code.toLowerCase().includes(searchQuery.value.toLowerCase());
        const matchesLevel = filterLevel.value === 'ALL' || s.level === filterLevel.value;
        return matchesSearch && matchesLevel;
    });
});
</script>

<template>
    <AppLayout title="Subjects Catalog">
        <Head title="Subjects & Curriculum - Mmeredane Estate JHS & Primary" />

        <div class="max-w-7xl mx-auto space-y-6">
            <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
                <div>
                    <h1 class="text-2xl font-bold font-display text-slate-900 dark:text-white tracking-tight">
                        Subject Catalog & Curriculum
                    </h1>
                    <p class="text-xs sm:text-sm text-slate-500 mt-1">
                        Core, elective, and general subjects across Primary, JHS, and SHS programs.
                    </p>
                </div>
                <Button variant="primary" size="sm">
                    <template #prefix><Plus class="w-4 h-4" /></template>
                    Add Subject
                </Button>
            </div>

            <Card compact class="!p-4">
                <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                    <Input v-model="searchQuery" placeholder="Search subjects by title or code...">
                        <template #prefix><Search class="w-4 h-4 text-slate-400" /></template>
                    </Input>

                    <div class="flex items-center gap-2">
                        <button
                            v-for="lvl in ['ALL', 'PRIMARY', 'JHS', 'SHS']"
                            :key="lvl"
                            type="button"
                            :class="[
                                'px-3 py-2 text-xs font-semibold rounded-xl transition-all cursor-pointer',
                                filterLevel === lvl ? 'bg-indigo-600 text-white shadow-xs' : 'bg-slate-100 dark:bg-slate-800 text-slate-600 dark:text-slate-300',
                            ]"
                            @click="filterLevel = lvl"
                        >
                            {{ lvl }}
                        </button>
                    </div>
                </div>
            </Card>

            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5">
                <Card
                    v-for="sub in filteredSubjects"
                    :key="sub.id"
                    hoverable
                >
                    <div class="flex items-start justify-between">
                        <div class="space-y-1">
                            <Badge
                                :variant="sub.type === 'core' ? 'primary' : sub.type === 'elective' ? 'purple' : 'neutral'"
                                size="sm"
                            >
                                {{ sub.type.toUpperCase() }}
                            </Badge>
                            <h3 class="text-base font-bold text-slate-900 dark:text-white pt-1">
                                {{ sub.name }}
                            </h3>
                            <span class="text-xs font-mono font-medium text-slate-400 block">{{ sub.code }}</span>
                        </div>
                        <Badge
                            :variant="sub.level === 'PRIMARY' ? 'success' : sub.level === 'JHS' ? 'primary' : 'purple'"
                            size="sm"
                        >
                            {{ sub.level }}
                        </Badge>
                    </div>

                    <div class="mt-4 pt-3 border-t border-slate-100 dark:border-slate-800 flex items-center justify-between text-xs text-slate-500">
                        <span>Credit Units: <strong class="text-slate-800 dark:text-slate-200">{{ sub.credit_units }} Hours/wk</strong></span>
                        <span class="text-indigo-600 font-medium">Assigned to {{ sub.level }}</span>
                    </div>
                </Card>
            </div>
        </div>
    </AppLayout>
</template>
