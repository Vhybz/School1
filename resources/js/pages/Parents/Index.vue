<script setup lang="ts">
import { ref, computed } from 'vue';
import { Head } from '@inertiajs/vue3';
import AppLayout from '@/layouts/AppLayout.vue';
import Card from '@/components/ui/Card.vue';
import Badge from '@/components/ui/Badge.vue';
import Button from '@/components/ui/Button.vue';
import Input from '@/components/ui/Input.vue';
import {
    UserCheck,
    Search,
    Phone,
    Mail,
    GraduationCap,
    Home,
} from 'lucide-vue-next';

interface ParentRecord {
    id: number;
    name: string;
    email: string;
    phone: string;
    avatar: string;
    relationship: string;
    occupation: string;
    address: string;
    wards: { name: string; admission_no: string; class: string }[];
}

interface Props {
    parents: ParentRecord[];
}

const props = defineProps<Props>();
const searchQuery = ref('');

const filteredParents = computed(() => {
    return props.parents.filter((p) =>
        p.name.toLowerCase().includes(searchQuery.value.toLowerCase()) ||
        p.wards.some((w) => w.name.toLowerCase().includes(searchQuery.value.toLowerCase()))
    );
});
</script>

<template>
    <AppLayout title="Parents & Guardians">
        <Head title="Parents & Guardians - Mmeredane Estate JHS & Primary" />

        <div class="max-w-7xl mx-auto space-y-6">
            <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
                <div>
                    <h1 class="text-2xl font-bold font-display text-slate-900 dark:text-white tracking-tight">
                        Parents & Guardians Directory
                    </h1>
                    <p class="text-xs sm:text-sm text-slate-500 mt-1">
                        Emergency contacts, linked enrolled wards, and family communication channels.
                    </p>
                </div>
            </div>

            <Card compact class="!p-4">
                <Input v-model="searchQuery" placeholder="Search parents by name or linked ward...">
                    <template #prefix><Search class="w-4 h-4 text-slate-400" /></template>
                </Input>
            </Card>

            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5">
                <Card
                    v-for="parent in filteredParents"
                    :key="parent.id"
                    hoverable
                >
                    <div class="flex items-start gap-4">
                        <img
                            :src="parent.avatar"
                            :alt="parent.name"
                            class="w-12 h-12 rounded-2xl object-cover ring-2 ring-cyan-500/20 shrink-0"
                        />
                        <div class="flex-1 min-w-0">
                            <h3 class="text-sm font-bold text-slate-900 dark:text-white truncate">
                                {{ parent.name }}
                            </h3>
                            <Badge variant="cyan" size="sm" class="mt-1">
                                {{ parent.relationship }}
                            </Badge>
                            <p class="text-xs text-slate-500 mt-1 truncate">
                                {{ parent.occupation }}
                            </p>
                        </div>
                    </div>

                    <div class="mt-4 pt-4 border-t border-slate-100 dark:border-slate-800 space-y-2 text-xs">
                        <p class="font-semibold text-slate-700 dark:text-slate-300">Linked Wards / Children:</p>
                        <div
                            v-for="ward in parent.wards"
                            :key="ward.admission_no"
                            class="p-2 rounded-none bg-slate-50 dark:bg-slate-800/80 flex items-center justify-between"
                        >
                            <div class="flex items-center gap-2">
                                <GraduationCap class="w-4 h-4 text-indigo-500" />
                                <span class="font-medium text-slate-800 dark:text-slate-200">{{ ward.name }}</span>
                            </div>
                            <span class="text-[11px] text-slate-500 font-mono">{{ ward.class }}</span>
                        </div>
                    </div>

                    <template #footer>
                        <div class="flex items-center justify-between w-full text-xs">
                            <a :href="`tel:${parent.phone}`" class="inline-flex items-center gap-1.5 text-slate-600 hover:text-indigo-600 font-medium">
                                <Phone class="w-3.5 h-3.5 text-emerald-500" /> {{ parent.phone }}
                            </a>
                            <a :href="`mailto:${parent.email}`" class="inline-flex items-center gap-1.5 text-slate-600 hover:text-indigo-600 font-medium">
                                <Mail class="w-3.5 h-3.5 text-indigo-500" /> Message
                            </a>
                        </div>
                    </template>
                </Card>
            </div>
        </div>
    </AppLayout>
</template>
