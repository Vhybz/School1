<script setup lang="ts">
import { ref, computed, onMounted, onUnmounted } from 'vue';
import { Link, usePage } from '@inertiajs/vue3';
import {
    LayoutDashboard,
    GraduationCap,
    Users,
    UserCheck,
    Layers,
    BookOpen,
    CalendarCheck,
    Calendar,
    FileSpreadsheet,
    CreditCard,
    Bell,
    Settings,
    Menu,
    X,
    ChevronDown,
    Search,
    Shield,
    Sparkles,
    CheckCircle2,
    Clock,
    School,
    Sun,
    Moon,
    Palette,
    Building2,
    MessageSquare,
    UploadCloud,
    Landmark,
} from 'lucide-vue-next';
import Dropdown from '@/components/ui/Dropdown.vue';
import Badge from '@/components/ui/Badge.vue';
import CommandPalette from '@/components/ui/CommandPalette.vue';

interface Props {
    title?: string;
}

defineProps<Props>();

interface Persona {
    id: string;
    role: string;
    roleLabel: string;
    name: string;
    designation: string;
    email: string;
    avatar_url: string;
    badgeVariant: 'primary' | 'success' | 'warning' | 'danger' | 'purple' | 'slate';
    allowedGroupTitles: string[];
}

const personas: Persona[] = [
    {
        id: 'super_admin',
        role: 'super_admin',
        roleLabel: 'Super Admin',
        name: 'Dr. Michael Sterling',
        designation: 'Headmaster / Executive',
        email: 'admin@mmeredane.edu.gh',
        avatar_url: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150&auto=format&fit=crop&q=80',
        badgeVariant: 'purple',
        allowedGroupTitles: ['Overview', 'Academics', 'People & Enrollment', 'Daily Operations', 'Exams & Performance', 'Finance & Accounts', 'Administration & SaaS'],
    },
    {
        id: 'admin',
        role: 'admin',
        roleLabel: 'School Admin',
        name: 'Sarah Jenkins',
        designation: 'Administrative Secretary',
        email: 'secretary@mmeredane.edu.gh',
        avatar_url: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150&auto=format&fit=crop&q=80',
        badgeVariant: 'primary',
        allowedGroupTitles: ['Overview', 'Academics', 'People & Enrollment', 'Daily Operations', 'Finance & Accounts', 'Administration & SaaS'],
    },
    {
        id: 'principal',
        role: 'principal',
        roleLabel: 'Academic Principal',
        name: 'Prof. Kwame Boateng',
        designation: 'Dean of Academics',
        email: 'principal@mmeredane.edu.gh',
        avatar_url: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&auto=format&fit=crop&q=80',
        badgeVariant: 'primary',
        allowedGroupTitles: ['Overview', 'Academics', 'People & Enrollment', 'Daily Operations', 'Exams & Performance', 'Administration & SaaS'],
    },
    {
        id: 'teacher',
        role: 'teacher',
        roleLabel: 'Subject & Class Teacher',
        name: 'Emmanuel Osei',
        designation: 'Senior Science Master (JHS 3)',
        email: 'teacher@mmeredane.edu.gh',
        avatar_url: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150&auto=format&fit=crop&q=80',
        badgeVariant: 'success',
        allowedGroupTitles: ['Overview', 'Academics', 'Daily Operations', 'Exams & Performance'],
    },
    {
        id: 'accountant',
        role: 'accountant',
        roleLabel: 'Bursar & Accountant',
        name: 'Patricia Mensah',
        designation: 'Finance & Tuition Recovery',
        email: 'accountant@mmeredane.edu.gh',
        avatar_url: 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=150&auto=format&fit=crop&q=80',
        badgeVariant: 'warning',
        allowedGroupTitles: ['Overview', 'Finance & Accounts', 'Administration & SaaS'],
    },
    {
        id: 'parent',
        role: 'parent',
        roleLabel: 'Parent / Guardian',
        name: 'David & Comfort Annan',
        designation: 'Parent of Kofi Annan Jr. (JHS 3)',
        email: 'parent@mmeredane.edu.gh',
        avatar_url: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=150&auto=format&fit=crop&q=80',
        badgeVariant: 'primary',
        allowedGroupTitles: ['Overview', 'Daily Operations', 'Exams & Performance', 'Finance & Accounts'],
    },
    {
        id: 'student',
        role: 'student',
        roleLabel: 'SHS Candidate',
        name: 'Kofi Annan Jr.',
        designation: 'Student (JHS 3-A Stream)',
        email: 'student@mmeredane.edu.gh',
        avatar_url: 'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=150&auto=format&fit=crop&q=80',
        badgeVariant: 'slate',
        allowedGroupTitles: ['Overview', 'Academics', 'Exams & Performance'],
    },
    {
        id: 'dean',
        role: 'principal',
        roleLabel: 'Faculty Dean',
        name: 'Prof. Kwame Mensah-Ababio',
        designation: 'Dean of Computing & Engineering',
        email: 'dean@cliff.edu.gh',
        avatar_url: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150&auto=format&fit=crop&q=80',
        badgeVariant: 'purple',
        allowedGroupTitles: ['Overview', 'Academics', 'People & Enrollment', 'Daily Operations', 'Exams & Performance', 'Administration & SaaS'],
    },
    {
        id: 'undergrad',
        role: 'student',
        roleLabel: 'University Student',
        name: 'Nana Kwesi Frimpong',
        designation: 'Undergrad (Level 300 Computer Science)',
        email: 'undergrad@cliff.edu.gh',
        avatar_url: 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=150&auto=format&fit=crop&q=80',
        badgeVariant: 'slate',
        allowedGroupTitles: ['Overview', 'Academics', 'Exams & Performance', 'Finance & Accounts'],
    },
];

const page = usePage();
const activePersonaId = ref('super_admin');

const user = computed(() => {
    return personas.find((p) => p.id === activePersonaId.value) || personas[0];
});

const showRoleToast = ref(false);
const roleToastMessage = ref('');

const switchRole = (personaId: string) => {
    activePersonaId.value = personaId;
    localStorage.setItem('active_test_role', personaId);
    roleToastMessage.value = `Switched testing persona to: ${user.value.roleLabel} (${user.value.name})`;
    showRoleToast.value = true;
    setTimeout(() => (showRoleToast.value = false), 3500);
};

const isSidebarOpen = ref(true);
const isMobileMenuOpen = ref(false);
const isCommandPaletteOpen = ref(false);
const selectedLevel = ref<'ALL' | 'PRIMARY' | 'JHS' | 'SHS' | 'TERTIARY'>('ALL');
const isDarkMode = ref(false);
const activeThemeColor = ref('indigo');

const themeColorOptions = [
    { id: 'indigo', name: 'Indigo Classic', bgClass: 'bg-indigo-600' },
    { id: 'emerald', name: 'Emerald Green', bgClass: 'bg-emerald-600' },
    { id: 'blue', name: 'Ocean Blue', bgClass: 'bg-blue-600' },
    { id: 'violet', name: 'Royal Violet', bgClass: 'bg-purple-600' },
    { id: 'rose', name: 'Crimson Rose', bgClass: 'bg-rose-600' },
    { id: 'amber', name: 'Sunset Amber', bgClass: 'bg-amber-600' },
    { id: 'teal', name: 'Nordic Teal', bgClass: 'bg-teal-600' },
    { id: 'slate', name: 'Monochrome Slate', bgClass: 'bg-slate-700' },
];

const setThemeColor = (colorId: string) => {
    activeThemeColor.value = colorId;
    if (colorId === 'indigo') {
        document.documentElement.removeAttribute('data-theme-color');
    } else {
        document.documentElement.setAttribute('data-theme-color', colorId);
    }
    localStorage.setItem('theme_color', colorId);
};

const toggleTheme = () => {
    isDarkMode.value = !isDarkMode.value;
    if (isDarkMode.value) {
        document.documentElement.classList.add('dark');
        localStorage.setItem('theme', 'dark');
    } else {
        document.documentElement.classList.remove('dark');
        localStorage.setItem('theme', 'light');
    }
};

const currentTermInfo = ref({
    year: '2025/2026',
    term: 'Term 2 (Active)',
    status: 'In Session',
});

const allNavGroups = [
    {
        title: 'Overview',
        items: [
            { name: 'Dashboard', href: '/', icon: LayoutDashboard, current: page.url === '/' || page.url === '/dashboard' },
            { name: 'Announcements', href: '/announcements', icon: Bell, current: page.url.startsWith('/announcements'), badge: '3 New' },
        ],
    },
    {
        title: 'Academics',
        items: [
            { name: 'Classes & Sections', href: '/classes', icon: Layers, current: page.url.startsWith('/classes') },
            { name: 'Subject Catalog', href: '/subjects', icon: BookOpen, current: page.url.startsWith('/subjects') },
            { name: 'Faculties & Courses', href: '/tertiary', icon: Landmark, current: page.url.startsWith('/tertiary'), badge: 'Tertiary' },
            { name: 'Timetable Schedule', href: '/timetable', icon: Clock, current: page.url.startsWith('/timetable') },
            { name: 'Academic Cycles', href: '/academic-years', icon: Calendar, current: page.url.startsWith('/academic-years') },
        ],
    },
    {
        title: 'People & Enrollment',
        items: [
            { name: 'Student Directory', href: '/students', icon: GraduationCap, current: page.url.startsWith('/students') },
            { name: 'Teachers & Faculty', href: '/teachers', icon: Users, current: page.url.startsWith('/teachers') },
            { name: 'Parents & Guardians', href: '/parents', icon: UserCheck, current: page.url.startsWith('/parents') },
            { name: 'Bulk Data Importer', href: '/bulk-import', icon: UploadCloud, current: page.url.startsWith('/bulk-import'), badge: 'CSV/Excel' },
        ],
    },
    {
        title: 'Daily Operations',
        items: [
            { name: 'Attendance Tracker', href: '/attendance', icon: CalendarCheck, current: page.url.startsWith('/attendance') },
            { name: 'SMS Broadcasts', href: '/sms-broadcasts', icon: MessageSquare, current: page.url.startsWith('/sms-broadcasts'), badge: 'Ghana SMS' },
        ],
    },
    {
        title: 'Exams & Performance',
        items: [
            { name: 'Examinations', href: '/exams', icon: FileSpreadsheet, current: page.url.startsWith('/exams') },
            { name: 'Report Cards', href: '/report-cards', icon: Sparkles, current: page.url.startsWith('/report-cards') },
        ],
    },
    {
        title: 'Finance & Accounts',
        items: [
            { name: 'Fees & Invoicing', href: '/fees', icon: CreditCard, current: page.url.startsWith('/fees') },
        ],
    },
    {
        title: 'Administration & SaaS',
        items: [
            { name: 'SMS Gateway Logs', href: '/sms-broadcasts', icon: MessageSquare, current: page.url.startsWith('/sms-broadcasts') },
            { name: 'Analytics & Reports', href: '/reports', icon: Shield, current: page.url.startsWith('/reports') },
            { name: 'System Settings', href: '/settings', icon: Settings, current: page.url.startsWith('/settings') },
            { name: 'SaaS Master Panel', href: '/saas/dashboard', icon: Building2, current: page.url.startsWith('/saas'), badge: 'SuperAdmin' },
        ],
    },
];

const navGroups = computed(() => {
    return allNavGroups.filter((group) => user.value.allowedGroupTitles.includes(group.title));
});

// Keyboard shortcut for Command Palette (⌘K / Ctrl+K)
const handleGlobalKeydown = (e: KeyboardEvent) => {
    if ((e.metaKey || e.ctrlKey) && e.key === 'k') {
        e.preventDefault();
        isCommandPaletteOpen.value = !isCommandPaletteOpen.value;
    }
};

onMounted(() => {
    const savedRole = localStorage.getItem('active_test_role');
    if (savedRole && personas.some((p) => p.id === savedRole)) {
        activePersonaId.value = savedRole;
    }

    const savedTheme = localStorage.getItem('theme');
    const prefersDark = window.matchMedia && window.matchMedia('(prefers-color-scheme: dark)').matches;
    if (savedTheme === 'dark' || (!savedTheme && prefersDark)) {
        isDarkMode.value = true;
        document.documentElement.classList.add('dark');
    } else {
        isDarkMode.value = false;
        document.documentElement.classList.remove('dark');
    }

    const savedColor = localStorage.getItem('theme_color');
    if (savedColor) {
        activeThemeColor.value = savedColor;
        if (savedColor !== 'indigo') {
            document.documentElement.setAttribute('data-theme-color', savedColor);
        }
    }

    window.addEventListener('keydown', handleGlobalKeydown);
});
onUnmounted(() => window.removeEventListener('keydown', handleGlobalKeydown));
</script>

<template>
    <div class="min-h-screen bg-slate-50/70 dark:bg-slate-950 font-sans text-slate-800 dark:text-slate-100 flex">
        <!-- Command Palette Modal -->
        <CommandPalette
            :show="isCommandPaletteOpen"
            @close="isCommandPaletteOpen = false"
        />

        <!-- Desktop Sidebar -->
        <aside
            :class="[
                'hidden lg:flex flex-col fixed inset-y-0 z-30 transition-all duration-300 ease-in-out border-r border-slate-200/80 dark:border-slate-800 bg-white/95 dark:bg-slate-900/95 backdrop-blur-xl',
                isSidebarOpen ? 'w-68' : 'w-20',
            ]"
        >
            <!-- Brand Header -->
            <div class="h-16 px-5 flex items-center justify-between border-b border-slate-100 dark:border-slate-800">
                <Link href="/" class="flex items-center gap-3 overflow-hidden">
                    <div class="w-10 h-10 rounded-2xl bg-gradient-to-tr from-indigo-600 via-indigo-500 to-purple-600 flex items-center justify-center text-white shadow-md shadow-indigo-500/20 shrink-0">
                        <School class="w-5 h-5" />
                    </div>
                    <div v-if="isSidebarOpen" class="transition-opacity duration-200">
                        <span class="font-display font-bold text-base text-slate-900 dark:text-white tracking-tight block leading-tight truncate max-w-[170px]">
                            Mmeredane Estate
                        </span>
                        <span class="text-[10px] font-semibold text-indigo-600 dark:text-indigo-400 uppercase tracking-wider block">
                            JHS & Primary School
                        </span>
                    </div>
                </Link>

                <button
                    v-if="isSidebarOpen"
                    type="button"
                    class="p-1.5 text-slate-400 hover:text-slate-600 dark:hover:text-slate-300 rounded-lg hover:bg-slate-100 dark:hover:bg-slate-800 transition-colors"
                    @click="isSidebarOpen = false"
                >
                    <Menu class="w-4 h-4" />
                </button>
            </div>

            <!-- School Tier Quick Badge -->
            <div v-if="isSidebarOpen" class="px-4 pt-3 pb-1">
                <div class="p-2.5 rounded-xl bg-indigo-50/70 dark:bg-indigo-950/40 border border-indigo-100/80 dark:border-indigo-900/60 flex items-center justify-between">
                    <div class="flex items-center gap-2">
                        <div class="w-2 h-2 rounded-full bg-emerald-500 animate-pulse" />
                        <span class="text-xs font-semibold text-indigo-950 dark:text-indigo-200">
                            {{ currentTermInfo.year }}
                        </span>
                    </div>
                    <span class="text-[11px] font-medium text-indigo-600 dark:text-indigo-400">
                        {{ currentTermInfo.term }}
                    </span>
                </div>
            </div>

            <!-- Navigation Links -->
            <div class="flex-1 overflow-y-auto px-3 py-3 space-y-6">
                <div v-for="group in navGroups" :key="group.title" class="space-y-1">
                    <h4
                        v-if="isSidebarOpen"
                        class="text-[11px] font-bold text-slate-400 dark:text-slate-500 uppercase tracking-wider px-3 mb-2"
                    >
                        {{ group.title }}
                    </h4>
                    <div class="space-y-0.5">
                        <Link
                            v-for="item in group.items"
                            :key="item.name"
                            :href="item.href"
                            :class="[
                                'flex items-center justify-between px-3 py-2 rounded-xl text-sm font-medium transition-all group',
                                item.current
                                    ? 'bg-indigo-600 text-white shadow-sm shadow-indigo-600/30'
                                    : 'text-slate-600 dark:text-slate-300 hover:bg-slate-100 dark:hover:bg-slate-800 hover:text-slate-900 dark:hover:text-white',
                                !isSidebarOpen ? 'justify-center px-2' : '',
                            ]"
                        >
                            <div class="flex items-center gap-3">
                                <component
                                    :is="item.icon"
                                    :class="[
                                        'w-4 h-4 shrink-0 transition-colors',
                                        item.current ? 'text-white' : 'text-slate-400 group-hover:text-indigo-600 dark:group-hover:text-indigo-400',
                                    ]"
                                />
                                <span v-if="isSidebarOpen" class="truncate">{{ item.name }}</span>
                            </div>
                            <span
                                v-if="isSidebarOpen && item.badge"
                                class="text-[10px] font-bold px-1.5 py-0.5 rounded-md bg-rose-500 text-white"
                            >
                                {{ item.badge }}
                            </span>
                        </Link>
                    </div>
                </div>
            </div>

            <!-- Footer User Quick Card -->
            <div class="p-3 border-t border-slate-100 dark:border-slate-800">
                <div
                    :class="[
                        'flex items-center gap-3 p-2 rounded-2xl bg-slate-50 dark:bg-slate-800/60 border border-slate-200/60 dark:border-slate-700/60',
                        !isSidebarOpen ? 'justify-center p-1.5' : '',
                    ]"
                >
                    <img
                        :src="user.avatar_url"
                        :alt="user.name"
                        class="w-9 h-9 rounded-xl object-cover ring-2 ring-indigo-500/20 shrink-0"
                    />
                    <div v-if="isSidebarOpen" class="flex-1 min-w-0">
                        <p class="text-xs font-semibold text-slate-900 dark:text-white truncate">
                            {{ user.name }}
                        </p>
                        <p class="text-[11px] text-slate-400 dark:text-slate-500 truncate capitalize">
                            {{ user.role.replace('_', ' ') }}
                        </p>
                    </div>
                </div>
            </div>
        </aside>

        <!-- Main Content Area -->
        <div
            :class="[
                'flex-1 flex flex-col min-w-0 transition-all duration-300 ease-in-out',
                isSidebarOpen ? 'lg:pl-68' : 'lg:pl-20',
            ]"
        >
            <!-- Top Navigation Bar -->
            <header class="sticky top-0 z-20 h-16 bg-white/80 dark:bg-slate-900/80 backdrop-blur-md border-b border-slate-200/80 dark:border-slate-800 px-4 sm:px-8 flex items-center justify-between">
                <div class="flex items-center gap-3 sm:gap-4">
                    <!-- Mobile Menu Trigger -->
                    <button
                        type="button"
                        class="lg:hidden p-2 text-slate-500 hover:text-slate-700 rounded-xl hover:bg-slate-100 dark:hover:bg-slate-800"
                        @click="isMobileMenuOpen = true"
                    >
                        <Menu class="w-5 h-5" />
                    </button>

                    <!-- Expand button when sidebar collapsed on desktop -->
                    <button
                        v-if="!isSidebarOpen"
                        type="button"
                        class="hidden lg:flex p-2 text-slate-400 hover:text-slate-600 rounded-xl hover:bg-slate-100 dark:hover:bg-slate-800"
                        @click="isSidebarOpen = true"
                    >
                        <Menu class="w-5 h-5" />
                    </button>

                    <!-- Global Quick Search Trigger (⌘K) -->
                    <button
                        type="button"
                        class="flex items-center gap-3 px-3.5 py-1.5 rounded-xl bg-slate-100/80 dark:bg-slate-800/80 hover:bg-slate-200/70 dark:hover:bg-slate-700/70 border border-slate-200/60 dark:border-slate-700/60 text-slate-400 text-xs font-medium transition-all"
                        @click="isCommandPaletteOpen = true"
                    >
                        <Search class="w-4 h-4 text-slate-400" />
                        <span class="hidden sm:inline">Search students, classes, actions...</span>
                        <span class="sm:hidden">Search...</span>
                        <kbd class="hidden md:inline-flex items-center px-1.5 py-0.5 rounded bg-white dark:bg-slate-900 border border-slate-200 dark:border-slate-700 text-[10px] font-mono text-slate-500">
                            ⌘K
                        </kbd>
                    </button>
                </div>

                <!-- Right Header Actions -->
                <div class="flex items-center gap-2 sm:gap-3">
                    <!-- School Level Pills -->
                    <div class="hidden md:flex items-center bg-slate-100 dark:bg-slate-800 p-1 rounded-xl border border-slate-200/60 dark:border-slate-700/60">
                        <button
                            type="button"
                            :class="[
                                'px-2.5 py-1 text-xs font-semibold rounded-lg transition-all',
                                selectedLevel === 'ALL'
                                    ? 'bg-white dark:bg-slate-900 text-indigo-600 dark:text-indigo-400 shadow-xs'
                                    : 'text-slate-500 hover:text-slate-900 dark:hover:text-white',
                            ]"
                            @click="selectedLevel = 'ALL'"
                        >
                            All
                        </button>
                        <button
                            type="button"
                            :class="[
                                'px-2.5 py-1 text-xs font-semibold rounded-lg transition-all',
                                selectedLevel === 'PRIMARY'
                                    ? 'bg-white dark:bg-slate-900 text-indigo-600 dark:text-indigo-400 shadow-xs'
                                    : 'text-slate-500 hover:text-slate-900 dark:hover:text-white',
                            ]"
                            @click="selectedLevel = 'PRIMARY'"
                        >
                            Primary
                        </button>
                        <button
                            type="button"
                            :class="[
                                'px-2.5 py-1 text-xs font-semibold rounded-lg transition-all',
                                selectedLevel === 'JHS'
                                    ? 'bg-white dark:bg-slate-900 text-indigo-600 dark:text-indigo-400 shadow-xs'
                                    : 'text-slate-500 hover:text-slate-900 dark:hover:text-white',
                            ]"
                            @click="selectedLevel = 'JHS'"
                        >
                            JHS
                        </button>
                        <button
                            type="button"
                            :class="[
                                'px-2.5 py-1 text-xs font-semibold rounded-lg transition-all',
                                selectedLevel === 'SHS'
                                    ? 'bg-white dark:bg-slate-900 text-indigo-600 dark:text-indigo-400 shadow-xs'
                                    : 'text-slate-500 hover:text-slate-900 dark:hover:text-white',
                            ]"
                            @click="selectedLevel = 'SHS'"
                        >
                            SHS
                        </button>
                        <button
                            type="button"
                            :class="[
                                'px-2.5 py-1 text-xs font-semibold rounded-lg transition-all',
                                selectedLevel === 'TERTIARY'
                                    ? 'bg-white dark:bg-slate-900 text-indigo-600 dark:text-indigo-400 shadow-xs'
                                    : 'text-slate-500 hover:text-slate-900 dark:hover:text-white',
                            ]"
                            @click="selectedLevel = 'TERTIARY'"
                        >
                            Tertiary
                        </button>
                    </div>

                    <!-- Role Switcher Dropdown (Testing Personas) -->
                    <Dropdown align="right" width="80">
                        <template #trigger>
                            <button
                                type="button"
                                class="flex items-center gap-2 px-3 py-1.5 rounded-none border border-purple-200 dark:border-purple-800 bg-purple-50/90 dark:bg-purple-950/60 hover:bg-purple-100 dark:hover:bg-purple-900/60 text-purple-900 dark:text-purple-200 transition-all cursor-pointer shadow-xs"
                                title="Switch Testing Persona / Role"
                            >
                                <Users class="w-4 h-4 text-purple-600 dark:text-purple-400 shrink-0" />
                                <div class="flex flex-col text-left">
                                    <span class="text-[10px] font-mono font-bold uppercase tracking-wider text-purple-600 dark:text-purple-400 leading-none">
                                        ROLE SWITCHER
                                    </span>
                                    <span class="text-xs font-bold leading-tight truncate max-w-[110px] sm:max-w-[150px]">
                                        {{ user.roleLabel }}
                                    </span>
                                </div>
                                <ChevronDown class="w-3.5 h-3.5 text-purple-500 shrink-0" />
                            </button>
                        </template>

                        <template #content>
                            <div class="px-3 py-2 border-b border-slate-100 dark:border-slate-800 bg-slate-50 dark:bg-slate-900">
                                <div class="flex items-center justify-between">
                                    <p class="text-xs font-bold text-slate-900 dark:text-white uppercase tracking-wider">
                                        Testing Personas
                                    </p>
                                    <Badge variant="purple" size="sm">7 Roles</Badge>
                                </div>
                                <p class="text-[11px] text-slate-500 mt-0.5">Switch role to simulate and test view permissions</p>
                            </div>

                            <div class="max-h-80 overflow-y-auto divide-y divide-slate-100 dark:divide-slate-800 py-1">
                                <button
                                    v-for="persona in personas"
                                    :key="persona.id"
                                    type="button"
                                    :class="[
                                        'w-full px-3 py-2.5 flex items-center gap-3 text-left transition-colors cursor-pointer',
                                        activePersonaId === persona.id
                                            ? 'bg-purple-50 dark:bg-purple-950/40 text-purple-900 dark:text-purple-200'
                                            : 'hover:bg-slate-50 dark:hover:bg-slate-800 text-slate-700 dark:text-slate-300',
                                    ]"
                                    @click="switchRole(persona.id)"
                                >
                                    <img
                                        :src="persona.avatar_url"
                                        :alt="persona.name"
                                        class="w-8 h-8 rounded-none object-cover ring-1 ring-slate-200 dark:ring-slate-700 shrink-0"
                                    />
                                    <div class="flex-1 min-w-0">
                                        <div class="flex items-center justify-between gap-1">
                                            <span class="text-xs font-bold truncate">{{ persona.name }}</span>
                                            <span v-if="activePersonaId === persona.id" class="text-[10px] text-purple-600 dark:text-purple-400 font-bold">
                                                ACTIVE
                                            </span>
                                        </div>
                                        <p class="text-[11px] text-slate-400 truncate">{{ persona.designation }}</p>
                                        <div class="mt-1">
                                            <Badge :variant="persona.badgeVariant" size="sm">
                                                {{ persona.roleLabel }}
                                            </Badge>
                                        </div>
                                    </div>
                                </button>
                            </div>
                        </template>
                    </Dropdown>

                    <!-- Color Theme Palette Picker Dropdown -->
                    <Dropdown align="right" width="60">
                        <template #trigger>
                            <button
                                type="button"
                                class="p-2 text-slate-500 hover:text-slate-700 dark:text-slate-400 dark:hover:text-indigo-400 rounded-xl hover:bg-slate-100 dark:hover:bg-slate-800 transition-colors cursor-pointer"
                                title="Change Accent Theme Colors"
                                aria-label="Change Theme Colors"
                            >
                                <Palette class="w-5 h-5" />
                            </button>
                        </template>

                        <template #content>
                            <div class="px-3 py-2 border-b border-slate-100 dark:border-slate-800">
                                <p class="text-xs font-bold text-slate-900 dark:text-white uppercase tracking-wider">Accent Theme Color</p>
                                <p class="text-[11px] text-slate-400">Choose your system branding</p>
                            </div>
                            <div class="p-2 grid grid-cols-4 gap-2">
                                <button
                                    v-for="color in themeColorOptions"
                                    :key="color.id"
                                    type="button"
                                    :title="color.name"
                                    :class="[
                                        'w-8 h-8 rounded-none flex items-center justify-center transition-transform hover:scale-110 cursor-pointer shadow-xs',
                                        color.bgClass,
                                        activeThemeColor === color.id ? 'ring-2 ring-offset-2 ring-slate-900 dark:ring-white scale-105' : '',
                                    ]"
                                    @click="setThemeColor(color.id)"
                                >
                                    <span v-if="activeThemeColor === color.id" class="text-white text-xs font-bold">✓</span>
                                </button>
                            </div>
                        </template>
                    </Dropdown>

                    <!-- Light / Dark Mode Toggle Button -->
                    <button
                        type="button"
                        class="p-2 text-slate-500 hover:text-slate-700 dark:text-slate-400 dark:hover:text-amber-300 rounded-xl hover:bg-slate-100 dark:hover:bg-slate-800 transition-colors cursor-pointer"
                        title="Toggle Light / Dark Mode"
                        aria-label="Toggle Theme"
                        @click="toggleTheme"
                    >
                        <Sun v-if="isDarkMode" class="w-5 h-5 text-amber-400" />
                        <Moon v-else class="w-5 h-5 text-slate-500" />
                    </button>

                    <!-- Notification Button -->
                    <button
                        type="button"
                        class="relative p-2 text-slate-500 hover:text-slate-700 dark:text-slate-400 dark:hover:text-white rounded-xl hover:bg-slate-100 dark:hover:bg-slate-800 transition-colors cursor-pointer"
                    >
                        <Bell class="w-5 h-5" />
                        <span class="absolute top-1.5 right-1.5 w-2 h-2 rounded-full bg-rose-500 ring-2 ring-white dark:ring-slate-900" />
                    </button>

                    <!-- User Dropdown -->
                    <Dropdown align="right" width="64">
                        <template #trigger>
                            <button
                                type="button"
                                class="flex items-center gap-2 p-1.5 rounded-xl hover:bg-slate-100 dark:hover:bg-slate-800 transition-colors cursor-pointer"
                            >
                                <img
                                    :src="user.avatar_url"
                                    :alt="user.name"
                                    class="w-8 h-8 rounded-xl object-cover ring-2 ring-indigo-500/20"
                                />
                                <ChevronDown class="w-4 h-4 text-slate-400" />
                            </button>
                        </template>

                        <template #content>
                            <div class="px-3 py-2 border-b border-slate-100 dark:border-slate-800">
                                <p class="text-sm font-semibold text-slate-900 dark:text-white">{{ user.name }}</p>
                                <p class="text-xs text-slate-400">{{ user.email }}</p>
                                <div class="mt-2">
                                    <Badge :variant="user.badgeVariant" size="sm">
                                        {{ user.roleLabel.toUpperCase() }}
                                    </Badge>
                                </div>
                            </div>
                            <div class="py-1">
                                <Link href="/settings" class="block px-3 py-2 text-xs font-medium text-slate-700 dark:text-slate-200 hover:bg-slate-50 dark:hover:bg-slate-800 rounded-none">
                                    Institution Settings
                                </Link>
                                <Link href="/saas/dashboard" class="block px-3 py-2 text-xs font-bold text-purple-600 dark:text-purple-400 hover:bg-purple-50 dark:hover:bg-purple-950/40 rounded-none">
                                    👑 CLIFF SCHOOLS Master Panel
                                </Link>
                            </div>
                            <div class="pt-1 border-t border-slate-100 dark:border-slate-800">
                                <Link href="/welcome" class="block px-3 py-2 text-xs font-medium text-slate-500 hover:bg-slate-50 dark:hover:bg-slate-800 rounded-none">
                                    Public Landing Page
                                </Link>
                                <a href="#logout" class="block px-3 py-2 text-xs font-medium text-rose-600 hover:bg-rose-50 dark:hover:bg-rose-950/40 rounded-none">
                                    Sign Out
                                </a>
                            </div>
                        </template>
                    </Dropdown>
                </div>
            </header>

            <!-- Floating Toast for Role Switch Alert -->
            <Transition
                enter-active-class="transition duration-200 ease-out"
                enter-from-class="transform translate-y-2 opacity-0"
                enter-to-class="transform translate-y-0 opacity-100"
                leave-active-class="transition duration-150 ease-in"
                leave-from-class="transform translate-y-0 opacity-100"
                leave-to-class="transform translate-y-2 opacity-0"
            >
                <div
                    v-if="showRoleToast"
                    class="fixed bottom-6 right-6 z-50 flex items-center gap-3 bg-slate-900 text-white px-5 py-3.5 rounded-none shadow-2xl border border-purple-500/40"
                >
                    <div class="w-2 h-2 rounded-full bg-purple-400 animate-pulse" />
                    <div>
                        <p class="text-[10px] font-bold text-purple-300 uppercase tracking-wider">Persona Switched</p>
                        <p class="text-xs text-slate-200 font-medium">{{ roleToastMessage }}</p>
                    </div>
                </div>
            </Transition>

            <!-- Page Content -->
            <main class="flex-1 p-4 sm:p-6 lg:p-8">
                <slot :selectedLevel="selectedLevel" />
            </main>
        </div>

        <!-- Mobile Drawer -->
        <div v-if="isMobileMenuOpen" class="fixed inset-0 z-50 lg:hidden">
            <div class="fixed inset-0 bg-slate-900/60 backdrop-blur-sm" @click="isMobileMenuOpen = false" />
            <div class="relative flex-1 flex flex-col max-w-xs w-full bg-white dark:bg-slate-900 h-full p-4">
                <div class="flex items-center justify-between pb-4 border-b border-slate-100 dark:border-slate-800">
                    <div class="flex items-center gap-2">
                        <div class="w-8 h-8 rounded-none bg-indigo-600 flex items-center justify-center text-white font-bold">
                            M
                        </div>
                        <span class="font-display font-bold text-sm text-slate-900 dark:text-white">Mmeredane Estate JHS & Primary</span>
                    </div>
                    <button type="button" @click="isMobileMenuOpen = false">
                        <X class="w-5 h-5 text-slate-400" />
                    </button>
                </div>
                <div class="flex-1 overflow-y-auto py-4 space-y-4">
                    <div v-for="group in navGroups" :key="group.title">
                        <h4 class="text-xs font-bold text-slate-400 uppercase tracking-wider mb-1">{{ group.title }}</h4>
                        <div class="space-y-0.5">
                            <Link
                                v-for="item in group.items"
                                :key="item.name"
                                :href="item.href"
                                class="flex items-center gap-3 px-3 py-2 text-sm font-medium rounded-xl text-slate-700 dark:text-slate-200 hover:bg-indigo-50"
                                @click="isMobileMenuOpen = false"
                            >
                                <component :is="item.icon" class="w-4 h-4 text-slate-400" />
                                <span>{{ item.name }}</span>
                            </Link>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>
