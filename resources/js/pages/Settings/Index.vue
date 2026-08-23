<script setup lang="ts">
import { ref, onMounted } from 'vue';
import { Head } from '@inertiajs/vue3';
import AppLayout from '@/layouts/AppLayout.vue';
import Card from '@/components/ui/Card.vue';
import Badge from '@/components/ui/Badge.vue';
import Button from '@/components/ui/Button.vue';
import Input from '@/components/ui/Input.vue';
import {
    Settings,
    School,
    BookOpen,
    Home,
    Save,
    CheckCircle2,
    Sun,
    Moon,
    Laptop,
    Palette,
    Check,
} from 'lucide-vue-next';

interface Props {
    institution: Record<string, any>;
    schoolLevels: any[];
    programs: any[];
    houses: any[];
}

const props = defineProps<Props>();
const instData = ref({ ...props.institution });
const saved = ref(false);
const currentTheme = ref<'light' | 'dark' | 'system'>('system');
const activeThemeColor = ref('indigo');

const themeColors = [
    { id: 'indigo', name: 'Indigo Classic', hex: '#4f46e5', bg: 'bg-indigo-600', desc: 'Standard vibrant SaaS' },
    { id: 'emerald', name: 'Emerald Green', hex: '#059669', bg: 'bg-emerald-600', desc: 'Scholastic & natural' },
    { id: 'blue', name: 'Ocean Blue', hex: '#2563eb', bg: 'bg-blue-600', desc: 'Calm & authoritative' },
    { id: 'violet', name: 'Royal Violet', hex: '#7c3aed', bg: 'bg-purple-600', desc: 'Prestigious academic' },
    { id: 'rose', name: 'Crimson Rose', hex: '#e11d48', bg: 'bg-rose-600', desc: 'Dynamic & energetic' },
    { id: 'amber', name: 'Sunset Amber', hex: '#d97706', bg: 'bg-amber-600', desc: 'Warm scholastic tone' },
    { id: 'teal', name: 'Nordic Teal', hex: '#0d9488', bg: 'bg-teal-600', desc: 'Crisp & contemporary' },
    { id: 'slate', name: 'Monochrome Slate', hex: '#475569', bg: 'bg-slate-700', desc: 'Minimalist neutrality' },
];

const setTheme = (theme: 'light' | 'dark' | 'system') => {
    currentTheme.value = theme;
    localStorage.setItem('theme', theme);

    if (theme === 'dark') {
        document.documentElement.classList.add('dark');
    } else if (theme === 'light') {
        document.documentElement.classList.remove('dark');
    } else {
        // System preference
        const prefersDark = window.matchMedia && window.matchMedia('(prefers-color-scheme: dark)').matches;
        if (prefersDark) {
            document.documentElement.classList.add('dark');
        } else {
            document.documentElement.classList.remove('dark');
        }
    }
};

const setThemeColor = (colorId: string) => {
    activeThemeColor.value = colorId;
    if (colorId === 'indigo') {
        document.documentElement.removeAttribute('data-theme-color');
    } else {
        document.documentElement.setAttribute('data-theme-color', colorId);
    }
    localStorage.setItem('theme_color', colorId);
};

onMounted(() => {
    const savedTheme = localStorage.getItem('theme') as 'light' | 'dark' | 'system' | null;
    if (savedTheme) {
        currentTheme.value = savedTheme;
    } else {
        currentTheme.value = 'system';
    }

    const savedColor = localStorage.getItem('theme_color');
    if (savedColor) {
        activeThemeColor.value = savedColor;
    }
});

const handleSave = () => {
    saved.value = true;
    setTimeout(() => (saved.value = false), 3000);
};
</script>

<template>
    <AppLayout title="System Settings">
        <Head title="Settings - Mmeredane Estate JHS & Primary" />

        <div class="max-w-7xl mx-auto space-y-6">
            <!-- Toast -->
            <div
                v-if="saved"
                class="fixed bottom-6 right-6 z-50 flex items-center gap-3 bg-slate-900 text-white px-5 py-3.5 rounded-none shadow-xl border border-slate-700"
            >
                <CheckCircle2 class="w-5 h-5 text-emerald-400" />
                <span class="text-xs font-semibold">Institution settings saved successfully!</span>
            </div>

            <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
                <div>
                    <h1 class="text-2xl font-bold font-display text-slate-900 dark:text-white tracking-tight">
                        Institution Profile & Global Settings
                    </h1>
                    <p class="text-xs sm:text-sm text-slate-500 mt-1">
                        Configure school metadata, visual theme appearance, total palette colors, SHS program tracks, and boarding houses.
                    </p>
                </div>
                <Button variant="primary" size="sm" @click="handleSave">
                    <template #prefix><Save class="w-4 h-4" /></template>
                    Save Changes
                </Button>
            </div>

            <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
                <!-- Main Configuration Column -->
                <div class="lg:col-span-2 space-y-6">
                    <!-- Theme & Appearance Card -->
                    <Card title="Interface Theme & Appearance" subtitle="Select your preferred color mode and total branding accent palette">
                        <div class="space-y-6 pt-2">
                            <!-- 1. Color Mode (Light / Dark / System) -->
                            <div class="space-y-2">
                                <h4 class="text-xs font-bold text-slate-700 dark:text-slate-300 uppercase tracking-wider">
                                    Display Mode
                                </h4>
                                <div class="grid grid-cols-1 sm:grid-cols-3 gap-4">
                                    <!-- Light Mode Card -->
                                    <button
                                        type="button"
                                        :class="[
                                            'p-4 rounded-none border text-left transition-all relative cursor-pointer group',
                                            currentTheme === 'light'
                                                ? 'border-indigo-600 ring-2 ring-indigo-500/20 bg-indigo-50/40 dark:bg-indigo-950/20 shadow-sm'
                                                : 'border-slate-200 dark:border-slate-800 hover:border-slate-300 dark:hover:border-slate-700 bg-white dark:bg-slate-900',
                                        ]"
                                        @click="setTheme('light')"
                                    >
                                        <div class="w-10 h-10 rounded-none bg-amber-50 dark:bg-amber-950/50 text-amber-500 flex items-center justify-center mb-3 group-hover:scale-105 transition-transform">
                                            <Sun class="w-5 h-5" />
                                        </div>
                                        <h4 class="font-bold text-sm text-slate-900 dark:text-white">Light Mode</h4>
                                        <p class="text-[11px] text-slate-500 mt-0.5">Crisp, clean high-contrast daytime interface</p>

                                        <span
                                            v-if="currentTheme === 'light'"
                                            class="absolute top-3 right-3 w-5 h-5 rounded-none bg-indigo-600 text-white flex items-center justify-center text-xs"
                                        >
                                            <Check class="w-3 h-3" />
                                        </span>
                                    </button>

                                    <!-- Dark Mode Card -->
                                    <button
                                        type="button"
                                        :class="[
                                            'p-4 rounded-none border text-left transition-all relative cursor-pointer group',
                                            currentTheme === 'dark'
                                                ? 'border-indigo-600 ring-2 ring-indigo-500/20 bg-indigo-50/40 dark:bg-indigo-950/20 shadow-sm'
                                                : 'border-slate-200 dark:border-slate-800 hover:border-slate-300 dark:hover:border-slate-700 bg-white dark:bg-slate-900',
                                        ]"
                                        @click="setTheme('dark')"
                                    >
                                        <div class="w-10 h-10 rounded-none bg-slate-900 text-slate-100 flex items-center justify-center mb-3 group-hover:scale-105 transition-transform border border-slate-700">
                                            <Moon class="w-5 h-5" />
                                        </div>
                                        <h4 class="font-bold text-sm text-slate-900 dark:text-white">Dark Mode</h4>
                                        <p class="text-[11px] text-slate-500 mt-0.5">Sleek deep slate palette easy on the eyes</p>

                                        <span
                                            v-if="currentTheme === 'dark'"
                                            class="absolute top-3 right-3 w-5 h-5 rounded-none bg-indigo-600 text-white flex items-center justify-center text-xs"
                                        >
                                            <Check class="w-3 h-3" />
                                        </span>
                                    </button>

                                    <!-- System Preference Card -->
                                    <button
                                        type="button"
                                        :class="[
                                            'p-4 rounded-none border text-left transition-all relative cursor-pointer group',
                                            currentTheme === 'system'
                                                ? 'border-indigo-600 ring-2 ring-indigo-500/20 bg-indigo-50/40 dark:bg-indigo-950/20 shadow-sm'
                                                : 'border-slate-200 dark:border-slate-800 hover:border-slate-300 dark:hover:border-slate-700 bg-white dark:bg-slate-900',
                                        ]"
                                        @click="setTheme('system')"
                                    >
                                        <div class="w-10 h-10 rounded-none bg-indigo-50 dark:bg-indigo-950/50 text-indigo-600 flex items-center justify-center mb-3 group-hover:scale-105 transition-transform">
                                            <Laptop class="w-5 h-5" />
                                        </div>
                                        <h4 class="font-bold text-sm text-slate-900 dark:text-white">System Sync</h4>
                                        <p class="text-[11px] text-slate-500 mt-0.5">Adapts automatically with your OS preference</p>

                                        <span
                                            v-if="currentTheme === 'system'"
                                            class="absolute top-3 right-3 w-5 h-5 rounded-none bg-indigo-600 text-white flex items-center justify-center text-xs"
                                        >
                                            <Check class="w-3 h-3" />
                                        </span>
                                    </button>
                                </div>
                            </div>

                            <!-- 2. Total Color Accent Palette Selector -->
                            <div class="space-y-2 pt-4 border-t border-slate-100 dark:border-slate-800">
                                <div class="flex items-center justify-between">
                                    <h4 class="text-xs font-bold text-slate-700 dark:text-slate-300 uppercase tracking-wider flex items-center gap-2">
                                        <Palette class="w-4 h-4 text-indigo-600 dark:text-indigo-400" />
                                        Branding Accent Color Palette
                                    </h4>
                                    <span class="text-[11px] text-slate-400 font-mono">
                                        Active: {{ themeColors.find(c => c.id === activeThemeColor)?.name }}
                                    </span>
                                </div>
                                <div class="grid grid-cols-2 sm:grid-cols-4 gap-3">
                                    <button
                                        v-for="color in themeColors"
                                        :key="color.id"
                                        type="button"
                                        :class="[
                                            'p-3 rounded-none border text-left transition-all relative cursor-pointer group flex items-start gap-3',
                                            activeThemeColor === color.id
                                                ? 'border-indigo-600 ring-2 ring-indigo-500/20 bg-indigo-50/30 dark:bg-indigo-950/20 shadow-xs'
                                                : 'border-slate-200 dark:border-slate-800 hover:border-slate-300 dark:hover:border-slate-700 bg-white dark:bg-slate-900',
                                        ]"
                                        @click="setThemeColor(color.id)"
                                    >
                                        <div
                                            :class="[
                                                'w-7 h-7 rounded-none shrink-0 shadow-xs flex items-center justify-center text-white text-xs font-bold transition-transform group-hover:scale-110',
                                                color.bg,
                                            ]"
                                        >
                                            <span v-if="activeThemeColor === color.id">✓</span>
                                        </div>
                                        <div class="min-w-0">
                                            <p class="font-bold text-xs text-slate-900 dark:text-white truncate">
                                                {{ color.name }}
                                            </p>
                                            <p class="text-[10px] text-slate-400 truncate">
                                                {{ color.desc }}
                                            </p>
                                        </div>
                                    </button>
                                </div>
                            </div>
                        </div>
                    </Card>

                    <!-- School Profile Form -->
                    <Card title="School Profile & Contact Information">
                        <form class="space-y-4 pt-2" @submit.prevent="handleSave">
                            <Input
                                v-model="instData.name"
                                label="Institution Name"
                                type="text"
                                :maxlength="100"
                                :minlength="3"
                                :trim="true"
                                required
                            />
                            <Input
                                v-model="instData.motto"
                                label="School Motto"
                                type="text"
                                :maxlength="120"
                                :trim="true"
                            />

                            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                                <Input
                                    v-model="instData.email"
                                    label="Official Email"
                                    type="email"
                                    :maxlength="80"
                                    :no-whitespace="true"
                                    required
                                />
                                <Input
                                    v-model="instData.phone"
                                    label="Main Contact Line"
                                    type="tel"
                                    :maxlength="25"
                                    :no-whitespace="true"
                                    required
                                />
                            </div>

                            <Input
                                v-model="instData.address"
                                label="Campus Address"
                                type="text"
                                :maxlength="150"
                                :trim="true"
                            />
                        </form>
                    </Card>

                    <!-- SHS Programs & Boarding Houses Configuration -->
                    <Card title="SHS Academic Programs & Tracks">
                        <div class="space-y-3 pt-2">
                            <div
                                v-for="prog in programs"
                                :key="prog.id"
                                class="p-3.5 rounded-none bg-slate-50 dark:bg-slate-800/80 border border-slate-100 dark:border-slate-700 flex items-center justify-between"
                            >
                                <div>
                                    <h4 class="font-bold text-sm text-slate-900 dark:text-white">{{ prog.name }}</h4>
                                    <p class="text-xs text-slate-400 font-mono">{{ prog.code }} • {{ prog.description }}</p>
                                </div>
                                <Badge variant="purple" size="sm">{{ prog.subjects?.length || 7 }} Subjects</Badge>
                            </div>
                        </div>
                    </Card>
                </div>

                <!-- Right Column: Active School Levels & Houses -->
                <div class="space-y-6">
                    <Card title="Active School Divisions">
                        <div class="space-y-3 pt-2">
                            <div
                                v-for="lvl in schoolLevels"
                                :key="lvl.id"
                                class="p-3 rounded-none bg-slate-50 dark:bg-slate-800/80 flex items-center justify-between"
                            >
                                <span class="font-semibold text-xs text-slate-800 dark:text-slate-200">{{ lvl.name }}</span>
                                <Badge variant="success" size="sm">Active</Badge>
                            </div>
                        </div>
                    </Card>

                    <Card title="Residential Houses (Boarding)">
                        <div class="space-y-3 pt-2">
                            <div
                                v-for="h in houses"
                                :key="h.id"
                                class="p-3 rounded-none bg-slate-50 dark:bg-slate-800/80 flex items-center justify-between"
                            >
                                <div>
                                    <p class="font-bold text-xs text-slate-800 dark:text-slate-200">{{ h.name }}</p>
                                    <span class="text-[10px] text-slate-400">{{ h.gender }} • Cap: {{ h.capacity }}</span>
                                </div>
                                <Badge variant="primary" size="sm">{{ h.gender }}</Badge>
                            </div>
                        </div>
                    </Card>
                </div>
            </div>
        </div>
    </AppLayout>
</template>
