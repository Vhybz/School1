<script setup lang="ts">
import { ref, computed } from 'vue';
import { Head } from '@inertiajs/vue3';
import AppLayout from '@/layouts/AppLayout.vue';
import Card from '@/components/ui/Card.vue';
import Badge from '@/components/ui/Badge.vue';
import Button from '@/components/ui/Button.vue';
import Input from '@/components/ui/Input.vue';
import Modal from '@/components/ui/Modal.vue';
import Select from '@/components/ui/Select.vue';
import {
    GraduationCap,
    Search,
    UserPlus,
    Filter,
    Download,
    Eye,
    CheckCircle2,
    Phone,
    Mail,
    Home,
    Sparkles,
} from 'lucide-vue-next';

interface Student {
    id: number;
    name: string;
    email: string;
    avatar: string;
    admission_number: string;
    gender: string;
    level: 'PRIMARY' | 'JHS' | 'SHS';
    class_name: string;
    section_name: string;
    roll_number: string;
    program?: string;
    residency?: 'DAY' | 'BOARDER';
    house?: string;
    emergency_contact: string;
    status: string;
}

interface Props {
    students: Student[];
    schoolLevels: any[];
    classes: any[];
    programs: any[];
}

const props = defineProps<Props>();

const searchQuery = ref('');
const filterLevel = ref('ALL');
const filterGender = ref('ALL');
const filterResidency = ref('ALL');

const selectedStudent = ref<Student | null>(null);
const isViewModalOpen = ref(false);
const isAdmitModalOpen = ref(false);

const filteredStudents = computed(() => {
    return props.students.filter((s) => {
        const matchesSearch =
            s.name.toLowerCase().includes(searchQuery.value.toLowerCase()) ||
            s.admission_number.toLowerCase().includes(searchQuery.value.toLowerCase()) ||
            s.class_name.toLowerCase().includes(searchQuery.value.toLowerCase());

        const matchesLevel = filterLevel.value === 'ALL' || s.level === filterLevel.value;
        const matchesGender = filterGender.value === 'ALL' || s.gender.toLowerCase() === filterGender.value.toLowerCase();
        const matchesResidency = filterResidency.value === 'ALL' || s.residency === filterResidency.value;

        return matchesSearch && matchesLevel && matchesGender && matchesResidency;
    });
});

const openStudentModal = (student: Student) => {
    selectedStudent.value = student;
    isViewModalOpen.value = true;
};
</script>

<template>
    <AppLayout title="Student Directory">
        <Head title="Students Directory - Mmeredane Estate JHS & Primary" />

        <div class="max-w-7xl mx-auto space-y-6">
            <!-- Header Banner -->
            <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
                <div>
                    <h1 class="text-2xl font-bold font-display text-slate-900 dark:text-white tracking-tight">
                        Student Directory & Admissions
                    </h1>
                    <p class="text-xs sm:text-sm text-slate-500 mt-1">
                        Manage student enrollment, educational tiers, program specializations, and residential statuses.
                    </p>
                </div>

                <div class="flex items-center gap-3">
                    <Button variant="outline" size="sm">
                        <template #prefix><Download class="w-4 h-4 text-slate-500" /></template>
                        Export CSV
                    </Button>
                    <Button variant="primary" size="sm" @click="isAdmitModalOpen = true">
                        <template #prefix><UserPlus class="w-4 h-4" /></template>
                        Admit Student
                    </Button>
                </div>
            </div>

            <!-- Filter & Search Bar -->
            <Card compact class="!p-4">
                <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-3.5">
                    <Input
                        v-model="searchQuery"
                        placeholder="Search by name, admission no, class..."
                    >
                        <template #prefix>
                            <Search class="w-4 h-4 text-slate-400" />
                        </template>
                    </Input>

                    <Select
                        v-model="filterLevel"
                        :options="[
                            { value: 'ALL', label: 'All School Levels' },
                            { value: 'PRIMARY', label: 'Primary School (KG-P6)' },
                            { value: 'JHS', label: 'Junior High (JHS 1-3)' },
                            { value: 'SHS', label: 'Senior High (SHS 1-3)' },
                        ]"
                    />

                    <Select
                        v-model="filterGender"
                        :options="[
                            { value: 'ALL', label: 'All Genders' },
                            { value: 'Male', label: 'Male' },
                            { value: 'Female', label: 'Female' },
                        ]"
                    />

                    <Select
                        v-model="filterResidency"
                        :options="[
                            { value: 'ALL', label: 'All Residencies' },
                            { value: 'DAY', label: 'Day Students' },
                            { value: 'BOARDER', label: 'Boarding Students' },
                        ]"
                    />
                </div>
            </Card>

            <!-- Students Data Table -->
            <Card class="!p-0 overflow-hidden">
                <div class="overflow-x-auto">
                    <table class="w-full text-left text-xs sm:text-sm">
                        <thead class="bg-slate-50 dark:bg-slate-800/80 border-b border-slate-200/80 dark:border-slate-800 text-[11px] font-bold text-slate-500 uppercase tracking-wider">
                            <tr>
                                <th class="py-3.5 px-6">Student</th>
                                <th class="py-3.5 px-4">Admission No.</th>
                                <th class="py-3.5 px-4">Level & Class</th>
                                <th class="py-3.5 px-4">Program / Track</th>
                                <th class="py-3.5 px-4">Residency</th>
                                <th class="py-3.5 px-4">Status</th>
                                <th class="py-3.5 px-6 text-right">Actions</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-slate-100 dark:divide-slate-800">
                            <tr
                                v-for="student in filteredStudents"
                                :key="student.id"
                                class="hover:bg-slate-50/70 dark:hover:bg-slate-800/40 transition-colors"
                            >
                                <td class="py-3.5 px-6">
                                    <div class="flex items-center gap-3">
                                        <img
                                            :src="student.avatar"
                                            :alt="student.name"
                                            class="w-9 h-9 rounded-xl object-cover ring-2 ring-indigo-500/10 shrink-0"
                                        />
                                        <div>
                                            <p class="font-semibold text-slate-900 dark:text-white leading-tight">
                                                {{ student.name }}
                                            </p>
                                            <p class="text-[11px] text-slate-400 mt-0.5">
                                                {{ student.email }}
                                            </p>
                                        </div>
                                    </div>
                                </td>
                                <td class="py-3.5 px-4 font-mono font-medium text-slate-700 dark:text-slate-300">
                                    {{ student.admission_number }}
                                </td>
                                <td class="py-3.5 px-4">
                                    <div class="flex items-center gap-1.5">
                                        <Badge
                                            :variant="student.level === 'PRIMARY' ? 'success' : student.level === 'JHS' ? 'primary' : 'purple'"
                                            size="sm"
                                        >
                                            {{ student.level }}
                                        </Badge>
                                        <span class="font-medium text-slate-700 dark:text-slate-200">
                                            {{ student.class_name }}
                                        </span>
                                    </div>
                                </td>
                                <td class="py-3.5 px-4 text-slate-600 dark:text-slate-300">
                                    {{ student.program || 'Standard Curriculum' }}
                                </td>
                                <td class="py-3.5 px-4">
                                    <Badge
                                        :variant="student.residency === 'BOARDER' ? 'purple' : 'neutral'"
                                        size="sm"
                                    >
                                        {{ student.residency === 'BOARDER' ? 'Boarder' : 'Day' }}
                                    </Badge>
                                </td>
                                <td class="py-3.5 px-4">
                                    <Badge variant="success" size="sm" dot>Active</Badge>
                                </td>
                                <td class="py-3.5 px-6 text-right">
                                    <Button
                                        variant="ghost"
                                        size="xs"
                                        @click="openStudentModal(student)"
                                    >
                                        <Eye class="w-4 h-4 text-slate-500 hover:text-indigo-600" />
                                    </Button>
                                </td>
                            </tr>

                            <tr v-if="filteredStudents.length === 0">
                                <td colspan="7" class="py-12 text-center text-slate-400">
                                    <GraduationCap class="w-10 h-10 mx-auto mb-2 opacity-40" />
                                    <p class="font-medium">No student records found matching the active filters.</p>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </Card>

            <!-- Student Profile View Modal -->
            <Modal
                :show="isViewModalOpen"
                :title="selectedStudent?.name || 'Student Profile'"
                description="Comprehensive student bio-data, academic records and residency"
                max-width="lg"
                @close="isViewModalOpen = false"
            >
                <div v-if="selectedStudent" class="space-y-4 text-xs sm:text-sm">
                    <div class="flex items-center gap-4 p-4 rounded-none bg-indigo-50/60 dark:bg-indigo-950/40 border border-indigo-100">
                        <img
                            :src="selectedStudent.avatar"
                            :alt="selectedStudent.name"
                            class="w-14 h-14 rounded-none object-cover ring-2 ring-indigo-500/20"
                        />
                        <div>
                            <h3 class="font-bold text-base text-slate-900 dark:text-white">{{ selectedStudent.name }}</h3>
                            <p class="text-xs font-mono text-indigo-600 dark:text-indigo-400 font-semibold">{{ selectedStudent.admission_number }}</p>
                            <p class="text-xs text-slate-500">{{ selectedStudent.class_name }} • {{ selectedStudent.level }}</p>
                        </div>
                    </div>

                    <div class="grid grid-cols-2 gap-3">
                        <div class="p-3 rounded-none bg-slate-50 dark:bg-slate-800">
                            <span class="text-[11px] text-slate-400 block font-medium">Program / Track</span>
                            <span class="font-semibold text-slate-800 dark:text-slate-200">{{ selectedStudent.program || 'Basic Education' }}</span>
                        </div>
                        <div class="p-3 rounded-none bg-slate-50 dark:bg-slate-800">
                            <span class="text-[11px] text-slate-400 block font-medium">Residency</span>
                            <span class="font-semibold text-slate-800 dark:text-slate-200">{{ selectedStudent.residency }} {{ selectedStudent.house ? `(${selectedStudent.house})` : '' }}</span>
                        </div>
                    </div>

                    <div class="p-3 rounded-none bg-slate-50 dark:bg-slate-800 space-y-1">
                        <span class="text-[11px] text-slate-400 block font-medium">Emergency Guardian Contact</span>
                        <div class="flex items-center gap-2 text-slate-800 dark:text-slate-200 font-semibold">
                            <Phone class="w-4 h-4 text-emerald-500" />
                            <span>{{ selectedStudent.emergency_contact }}</span>
                        </div>
                    </div>
                </div>

                <template #footer>
                    <Button variant="secondary" size="sm" @click="isViewModalOpen = false">Close</Button>
                </template>
            </Modal>
        </div>
    </AppLayout>
</template>
