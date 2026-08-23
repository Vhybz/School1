<script setup lang="ts">
import { ref, computed, onMounted, onUnmounted } from 'vue';
import {
    Search,
    UserPlus,
    CalendarCheck,
    CreditCard,
    BookOpen,
    GraduationCap,
    Users,
    Settings,
    FileText,
    Bell,
    Layers,
} from 'lucide-vue-next';

import { router } from '@inertiajs/vue3';

interface Props {
    show: boolean;
}

const props = defineProps<Props>();

const emit = defineEmits<{
    (e: 'close'): void;
    (e: 'select', action: any): void;
}>();

const searchQuery = ref('');

const actions = [
    { id: 'students', name: 'Student Directory & Admissions', category: 'People', icon: GraduationCap, href: '/students' },
    { id: 'teachers', name: 'Teachers & Faculty Directory', category: 'People', icon: Users, href: '/teachers' },
    { id: 'parents', name: 'Parents & Guardians', category: 'People', icon: Users, href: '/parents' },
    { id: 'classes', name: 'Classes & Section Allocations', category: 'Academics', icon: Layers, href: '/classes' },
    { id: 'subjects', name: 'Subject Catalog & Curriculum', category: 'Academics', icon: BookOpen, href: '/subjects' },
    { id: 'timetable', name: 'Weekly Timetable Schedule', category: 'Academics', icon: CalendarCheck, href: '/timetable' },
    { id: 'attendance', name: 'Daily Roll Call Attendance', category: 'Daily Operations', icon: CalendarCheck, href: '/attendance' },
    { id: 'exams', name: 'Examinations & Marks Entry', category: 'Examinations', icon: FileText, href: '/exams' },
    { id: 'report-cards', name: 'Terminal Academic Report Cards', category: 'Examinations', icon: FileText, href: '/report-cards' },
    { id: 'fees', name: 'Fee Structures & Billing Ledger', category: 'Finance', icon: CreditCard, href: '/fees' },
    { id: 'announcements', name: 'School Broadcasts & Noticeboard', category: 'Communication', icon: Bell, href: '/announcements' },
    { id: 'reports', name: 'Institutional Analytics & Reports', category: 'Administration', icon: Settings, href: '/reports' },
    { id: 'settings', name: 'School Profile & Global Settings', category: 'Administration', icon: Settings, href: '/settings' },
    { id: 'saas', name: 'CLIFF SCHOOLS - Master SaaS Executive Panel', category: 'SaaS Platform', icon: Settings, href: '/saas/dashboard' },
];

const filteredActions = computed(() => {
    if (!searchQuery.value.trim()) {
        return actions;
    }
    const q = searchQuery.value.toLowerCase();
    return actions.filter(
        (a) => a.name.toLowerCase().includes(q) || a.category.toLowerCase().includes(q)
    );
});

const groupedActions = computed(() => {
    const groups: Record<string, typeof actions> = {};
    filteredActions.value.forEach((action) => {
        if (!groups[action.category]) {
            groups[action.category] = [];
        }
        groups[action.category].push(action);
    });
    return groups;
});

const selectItem = (item: any) => {
    emit('select', item);
    emit('close');
    if (item.href && item.href.startsWith('/')) {
        router.visit(item.href);
    }
};

const handleKeyDown = (e: KeyboardEvent) => {
    if (e.key === 'Escape' && props.show) {
        emit('close');
    }
};

onMounted(() => document.addEventListener('keydown', handleKeyDown));
onUnmounted(() => document.removeEventListener('keydown', handleKeyDown));
</script>

<template>
    <Teleport to="body">
        <Transition
            enter-active-class="transition duration-150 ease-out"
            enter-from-class="opacity-0"
            enter-to-class="opacity-100"
            leave-active-class="transition duration-100 ease-in"
            leave-from-class="opacity-100"
            leave-to-class="opacity-0"
        >
            <div
                v-if="show"
                class="fixed inset-0 z-50 overflow-y-auto px-4 py-16 sm:px-6 flex items-start justify-center"
            >
                <div class="fixed inset-0 bg-slate-900/60 backdrop-blur-md transition-opacity" @click="emit('close')" />

                <div
                    class="relative w-full max-w-2xl bg-white dark:bg-slate-900 rounded-3xl shadow-2xl border border-slate-200/80 dark:border-slate-800 overflow-hidden transform transition-all"
                >
                    <!-- Search Input Box -->
                    <div class="relative flex items-center px-4 border-b border-slate-100 dark:border-slate-800">
                        <Search class="w-5 h-5 text-slate-400 shrink-0 mr-3" />
                        <input
                            v-model="searchQuery"
                            type="text"
                            placeholder="Type a command, student name, class, or action..."
                            class="w-full py-4 text-sm bg-transparent border-0 focus:outline-none focus:ring-0 text-slate-900 dark:text-white placeholder-slate-400"
                            autofocus
                        />
                        <kbd class="hidden sm:inline-block px-2 py-0.5 text-[10px] font-semibold text-slate-500 bg-slate-100 dark:bg-slate-800 rounded border border-slate-200 dark:border-slate-700">
                            ESC
                        </kbd>
                    </div>

                    <!-- Search Results -->
                    <div class="max-h-96 overflow-y-auto p-3 space-y-4">
                        <div v-for="(items, category) in groupedActions" :key="category">
                            <h4 class="text-[11px] font-bold text-slate-400 uppercase tracking-wider px-3 mb-1">
                                {{ category }}
                            </h4>
                            <div class="space-y-0.5">
                                <button
                                    v-for="item in items"
                                    :key="item.id"
                                    type="button"
                                    class="w-full flex items-center justify-between px-3 py-2.5 rounded-xl text-left text-sm text-slate-700 dark:text-slate-200 hover:bg-indigo-50/70 dark:hover:bg-indigo-950/40 hover:text-indigo-600 dark:hover:text-indigo-300 transition-colors group cursor-pointer"
                                    @click="selectItem(item)"
                                >
                                    <div class="flex items-center gap-3">
                                        <div class="w-8 h-8 rounded-lg bg-slate-100 dark:bg-slate-800 flex items-center justify-center text-slate-500 group-hover:bg-indigo-100 dark:group-hover:bg-indigo-900 group-hover:text-indigo-600">
                                            <component :is="item.icon" class="w-4 h-4" />
                                        </div>
                                        <span class="font-medium">{{ item.name }}</span>
                                    </div>
                                    <span v-if="item.shortcut" class="text-xs text-slate-400 font-mono bg-slate-100 dark:bg-slate-800 px-1.5 py-0.5 rounded">
                                        {{ item.shortcut }}
                                    </span>
                                </button>
                            </div>
                        </div>

                        <div v-if="filteredActions.length === 0" class="py-12 text-center text-slate-400">
                            <Search class="w-8 h-8 mx-auto mb-2 opacity-40" />
                            <p class="text-sm">No actions or records matching "{{ searchQuery }}"</p>
                        </div>
                    </div>
                </div>
            </div>
        </Transition>
    </Teleport>
</template>
