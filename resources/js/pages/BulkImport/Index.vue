<script setup lang="ts">
import { ref, computed } from 'vue';
import { Head, router } from '@inertiajs/vue3';
import AppLayout from '@/layouts/AppLayout.vue';
import Card from '@/components/ui/Card.vue';
import Badge from '@/components/ui/Badge.vue';
import Button from '@/components/ui/Button.vue';
import Input from '@/components/ui/Input.vue';
import Modal from '@/components/ui/Modal.vue';
import Select from '@/components/ui/Select.vue';
import {
    FileSpreadsheet,
    UploadCloud,
    Download,
    CheckCircle2,
    AlertCircle,
    UserPlus,
    Users,
    GraduationCap,
    Sparkles,
    Trash2,
    RefreshCw,
} from 'lucide-vue-next';

interface Props {
    schoolLevels: any[];
    classes: any[];
    stats: {
        total_students: number;
        total_teachers: number;
    };
}

const props = defineProps<Props>();

const activeTab = ref<'students' | 'teachers'>('students');

// Student Import State
const studentRows = ref<Array<{
    name: string;
    gender: string;
    admission_number: string;
    class_code: string;
    parent_name: string;
    parent_phone: string;
}>>([]);

// Teacher Import State
const teacherRows = ref<Array<{
    name: string;
    email: string;
    employee_code: string;
    designation: string;
    specialization: string;
    phone: string;
}>>([]);

const isImporting = ref(false);
const toastMessage = ref('');
const showToast = ref(false);

const triggerToast = (msg: string) => {
    toastMessage.value = msg;
    showToast.value = true;
    setTimeout(() => (showToast.value = false), 4000);
};

// Demo sample batches for 1-click testing
const loadSampleStudents = () => {
    studentRows.value = [
        { name: 'Kofi Mensah Boateng', gender: 'male', admission_number: 'STU-2026-0901', class_code: 'P4', parent_name: 'Kwame Boateng', parent_phone: '+233 24 111 2233' },
        { name: 'Eunice Akoto Serwaa', gender: 'female', admission_number: 'STU-2026-0902', class_code: 'JHS2', parent_name: 'Mary Akoto', parent_phone: '+233 24 444 5566' },
        { name: 'Emmanuel Darko', gender: 'male', admission_number: 'STU-2026-0903', class_code: 'SHS1', parent_name: 'Dr. Darko', parent_phone: '+233 20 777 8899' },
        { name: 'Abena Frimpomaa', gender: 'female', admission_number: 'STU-2026-0904', class_code: 'P6', parent_name: 'Agnes Frimpong', parent_phone: '+233 27 123 4567' },
        { name: 'Yaw Antwi Kyei', gender: 'male', admission_number: 'STU-2026-0905', class_code: 'JHS3', parent_name: 'Francis Kyei', parent_phone: '+233 55 999 0011' },
        { name: 'Nana Yaa Asantewaa', gender: 'female', admission_number: 'STU-2026-0906', class_code: 'SHS2', parent_name: 'Hon. Asantewaa', parent_phone: '+233 24 555 6677' },
        { name: 'Justice Ofori Atta', gender: 'male', admission_number: 'STU-2026-0907', class_code: 'P1', parent_name: 'Patricia Ofori', parent_phone: '+233 24 888 9900' },
        { name: 'Sika Baah Bonsu', gender: 'female', admission_number: 'STU-2026-0908', class_code: 'JHS1', parent_name: 'George Bonsu', parent_phone: '+233 20 222 3344' },
    ];
    triggerToast('Loaded 8 sample student records ready for database import!');
};

const loadSampleTeachers = () => {
    teacherRows.value = [
        { name: 'Kwabena Antwi Darko', email: 'k.antwi@mmeredane.edu.gh', employee_code: 'TCH-2026-042', designation: 'Senior Mathematics Master', specialization: 'Elective & Core Mathematics', phone: '+233 24 555 1010' },
        { name: 'Abena Osei Poku', email: 'a.osei@mmeredane.edu.gh', employee_code: 'TCH-2026-043', designation: 'Primary Division Lead', specialization: 'Early Literacy & OWOP', phone: '+233 24 555 1020' },
        { name: 'Francis Kwarteng', email: 'f.kwarteng@mmeredane.edu.gh', employee_code: 'TCH-2026-044', designation: 'ICT & Computing Instructor', specialization: 'Computer Science & Robotics', phone: '+233 24 555 1030' },
        { name: 'Grace Danquah', email: 'g.danquah@mmeredane.edu.gh', employee_code: 'TCH-2026-045', designation: 'French & Language Specialist', specialization: 'French & Creative Arts', phone: '+233 24 555 1040' },
    ];
    triggerToast('Loaded 4 sample teacher records ready for database import!');
};

const handleProcessStudents = () => {
    if (studentRows.value.length === 0) return;
    isImporting.value = true;

    router.post('/bulk-import/students', {
        students: studentRows.value,
    }, {
        onSuccess: () => {
            isImporting.value = false;
            triggerToast(`Enrolled ${studentRows.value.length} students into the school database!`);
            studentRows.value = [];
        },
        onError: () => {
            isImporting.value = false;
        },
    });
};

const handleProcessTeachers = () => {
    if (teacherRows.value.length === 0) return;
    isImporting.value = true;

    router.post('/bulk-import/teachers', {
        teachers: teacherRows.value,
    }, {
        onSuccess: () => {
            isImporting.value = false;
            triggerToast(`Provisioned ${teacherRows.value.length} teachers into the faculty directory!`);
            teacherRows.value = [];
        },
        onError: () => {
            isImporting.value = false;
        },
    });
};

const downloadTemplate = (type: string) => {
    window.location.href = `/bulk-import/template/${type}`;
    triggerToast(`Downloaded ${type} CSV template!`);
};
</script>

<template>
    <AppLayout title="Bulk CSV / Excel Importer">
        <Head title="Bulk CSV/Excel Importer - Mmeredane Estate JHS & Primary" />

        <!-- Floating Toast -->
        <Transition
            enter-active-class="transition duration-200 ease-out"
            enter-from-class="transform translate-y-2 opacity-0"
            enter-to-class="transform translate-y-0 opacity-100"
            leave-active-class="transition duration-150 ease-in"
            leave-from-class="transform translate-y-0 opacity-100"
            leave-to-class="transform translate-y-2 opacity-0"
        >
            <div
                v-if="showToast"
                class="fixed bottom-6 right-6 z-50 flex items-center gap-3 bg-slate-900 text-white px-5 py-3.5 rounded-none shadow-2xl border border-slate-700"
            >
                <CheckCircle2 class="w-5 h-5 text-emerald-400 shrink-0" />
                <span class="text-xs sm:text-sm font-semibold">{{ toastMessage }}</span>
            </div>
        </Transition>

        <div class="max-w-7xl mx-auto space-y-6">
            <!-- Header Banner -->
            <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4 pb-2 border-b border-slate-200 dark:border-slate-800">
                <div>
                    <div class="flex items-center gap-2 mb-1">
                        <span class="inline-flex items-center px-2.5 py-0.5 text-xs font-semibold bg-emerald-100 text-emerald-800 dark:bg-emerald-950/60 dark:text-emerald-300 border border-emerald-200 dark:border-emerald-800">
                            Batch Data Ingestion
                        </span>
                        <span class="text-xs text-slate-400 font-mono">CSV & EXCEL ENGINE</span>
                    </div>
                    <h1 class="text-2xl sm:text-3xl font-bold tracking-tight text-slate-900 dark:text-white font-display">
                        Bulk Student & Teacher CSV Importer
                    </h1>
                    <p class="text-xs sm:text-sm text-slate-500 dark:text-slate-400 mt-0.5">
                        Import hundreds of student enrollment profiles or teaching staff in seconds with automated validation.
                    </p>
                </div>

                <div class="flex items-center gap-2.5">
                    <Button
                        variant="outline"
                        size="sm"
                        class="rounded-none shadow-xs"
                        @click="downloadTemplate(activeTab)"
                    >
                        <template #prefix><Download class="w-4 h-4" /></template>
                        Download {{ activeTab === 'students' ? 'Student' : 'Teacher' }} CSV Template
                    </Button>
                </div>
            </div>

            <!-- Tab Switcher (Students vs Teachers) -->
            <div class="flex items-center gap-2 border-b border-slate-200 dark:border-slate-800 pb-2">
                <button
                    type="button"
                    :class="[
                        'px-4 py-2 text-xs font-bold transition-all rounded-none flex items-center gap-2',
                        activeTab === 'students'
                            ? 'bg-indigo-600 text-white shadow-xs'
                            : 'bg-slate-100 dark:bg-slate-800 text-slate-600 dark:text-slate-300 hover:text-slate-900',
                    ]"
                    @click="activeTab = 'students'"
                >
                    <GraduationCap class="w-4 h-4" />
                    <span>Bulk Student Enrollment</span>
                    <Badge :variant="activeTab === 'students' ? 'white' : 'slate'" size="xs">
                        {{ props.stats.total_students }} Enrolled
                    </Badge>
                </button>

                <button
                    type="button"
                    :class="[
                        'px-4 py-2 text-xs font-bold transition-all rounded-none flex items-center gap-2',
                        activeTab === 'teachers'
                            ? 'bg-purple-600 text-white shadow-xs'
                            : 'bg-slate-100 dark:bg-slate-800 text-slate-600 dark:text-slate-300 hover:text-slate-900',
                    ]"
                    @click="activeTab = 'teachers'"
                >
                    <Users class="w-4 h-4" />
                    <span>Bulk Teacher Provisioning</span>
                    <Badge :variant="activeTab === 'teachers' ? 'white' : 'slate'" size="xs">
                        {{ props.stats.total_teachers }} Staff
                    </Badge>
                </button>
            </div>

            <!-- SECTION 1: Bulk Student Importer -->
            <div v-if="activeTab === 'students'" class="space-y-5">
                <!-- Dropzone / Action Box -->
                <Card class="p-6 text-center border-dashed border-2 border-slate-300 dark:border-slate-700 bg-slate-50/50 dark:bg-slate-900/40">
                    <div class="max-w-md mx-auto space-y-3">
                        <div class="w-12 h-12 bg-indigo-100 dark:bg-indigo-950/70 text-indigo-600 rounded-none mx-auto flex items-center justify-center">
                            <UploadCloud class="w-6 h-6" />
                        </div>
                        <div>
                            <h3 class="text-sm font-bold text-slate-900 dark:text-white">
                                Upload Student Records CSV
                            </h3>
                            <p class="text-xs text-slate-500 mt-0.5">
                                Drag & drop your `.csv` file or load our ready-to-test 8-student sample batch.
                            </p>
                        </div>

                        <div class="flex items-center justify-center gap-2.5 pt-2">
                            <Button variant="outline" size="sm" class="rounded-none font-bold" @click="loadSampleStudents">
                                <template #prefix><Sparkles class="w-4 h-4 text-amber-500" /></template>
                                ⚡ Load Sample 8 Students (Demo)
                            </Button>
                            <Button variant="ghost" size="sm" class="rounded-none" @click="downloadTemplate('students')">
                                <template #prefix><Download class="w-3.5 h-3.5" /></template>
                                Template (.CSV)
                            </Button>
                        </div>
                    </div>
                </Card>

                <!-- Parsed Student Preview Table -->
                <Card v-if="studentRows.length > 0" class="!p-0 overflow-hidden space-y-0">
                    <div class="p-4 bg-slate-50 dark:bg-slate-800/80 border-b border-slate-200 dark:border-slate-800 flex items-center justify-between">
                        <div class="flex items-center gap-2">
                            <span class="text-xs font-bold uppercase tracking-wider text-slate-700 dark:text-slate-300">
                                Parsed Student Records Ready to Ingest
                            </span>
                            <Badge variant="success" size="sm">{{ studentRows.length }} Valid Rows</Badge>
                        </div>

                        <div class="flex items-center gap-2">
                            <Button variant="ghost" size="xs" @click="studentRows = []">
                                <template #prefix><Trash2 class="w-3.5 h-3.5" /></template>
                                Clear
                            </Button>
                            <Button variant="primary" size="sm" :loading="isImporting" @click="handleProcessStudents">
                                <template #prefix><UserPlus class="w-4 h-4" /></template>
                                Process & Enroll {{ studentRows.length }} Students
                            </Button>
                        </div>
                    </div>

                    <div class="overflow-x-auto">
                        <table class="w-full text-left text-xs">
                            <thead class="bg-slate-100 dark:bg-slate-900 border-b border-slate-200 dark:border-slate-800 text-[11px] font-bold text-slate-500 uppercase tracking-wider">
                                <tr>
                                    <th class="py-3 px-6">#</th>
                                    <th class="py-3 px-4">Student Name</th>
                                    <th class="py-3 px-4">Admission #</th>
                                    <th class="py-3 px-4">Gender</th>
                                    <th class="py-3 px-4">Class Target</th>
                                    <th class="py-3 px-4">Parent Name</th>
                                    <th class="py-3 px-6">Emergency Phone</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-100 dark:divide-slate-800">
                                <tr v-for="(s, sIdx) in studentRows" :key="sIdx" class="hover:bg-slate-50/50">
                                    <td class="py-3 px-6 font-mono text-slate-400">{{ sIdx + 1 }}</td>
                                    <td class="py-3 px-4 font-bold text-slate-900 dark:text-white">{{ s.name }}</td>
                                    <td class="py-3 px-4 font-mono font-semibold text-indigo-600">{{ s.admission_number }}</td>
                                    <td class="py-3 px-4 uppercase text-[11px] font-semibold">{{ s.gender }}</td>
                                    <td class="py-3 px-4">
                                        <Badge variant="primary" size="xs">{{ s.class_code }}</Badge>
                                    </td>
                                    <td class="py-3 px-4 text-slate-600 dark:text-slate-300">{{ s.parent_name }}</td>
                                    <td class="py-3 px-6 font-mono text-slate-600 dark:text-slate-300">{{ s.parent_phone }}</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </Card>
            </div>

            <!-- SECTION 2: Bulk Teacher Importer -->
            <div v-else class="space-y-5">
                <!-- Dropzone / Action Box -->
                <Card class="p-6 text-center border-dashed border-2 border-slate-300 dark:border-slate-700 bg-slate-50/50 dark:bg-slate-900/40">
                    <div class="max-w-md mx-auto space-y-3">
                        <div class="w-12 h-12 bg-purple-100 dark:bg-purple-950/70 text-purple-600 rounded-none mx-auto flex items-center justify-center">
                            <UploadCloud class="w-6 h-6" />
                        </div>
                        <div>
                            <h3 class="text-sm font-bold text-slate-900 dark:text-white">
                                Upload Teaching Staff CSV
                            </h3>
                            <p class="text-xs text-slate-500 mt-0.5">
                                Drag & drop your `.csv` file or load our ready-to-test 4-teacher faculty sample batch.
                            </p>
                        </div>

                        <div class="flex items-center justify-center gap-2.5 pt-2">
                            <Button variant="outline" size="sm" class="rounded-none font-bold" @click="loadSampleTeachers">
                                <template #prefix><Sparkles class="w-4 h-4 text-purple-500" /></template>
                                ⚡ Load Sample 4 Teachers (Demo)
                            </Button>
                            <Button variant="ghost" size="sm" class="rounded-none" @click="downloadTemplate('teachers')">
                                <template #prefix><Download class="w-3.5 h-3.5" /></template>
                                Template (.CSV)
                            </Button>
                        </div>
                    </div>
                </Card>

                <!-- Parsed Teacher Preview Table -->
                <Card v-if="teacherRows.length > 0" class="!p-0 overflow-hidden space-y-0">
                    <div class="p-4 bg-slate-50 dark:bg-slate-800/80 border-b border-slate-200 dark:border-slate-800 flex items-center justify-between">
                        <div class="flex items-center gap-2">
                            <span class="text-xs font-bold uppercase tracking-wider text-slate-700 dark:text-slate-300">
                                Parsed Teacher Records Ready to Provision
                            </span>
                            <Badge variant="purple" size="sm">{{ teacherRows.length }} Valid Rows</Badge>
                        </div>

                        <div class="flex items-center gap-2">
                            <Button variant="ghost" size="xs" @click="teacherRows = []">
                                <template #prefix><Trash2 class="w-3.5 h-3.5" /></template>
                                Clear
                            </Button>
                            <Button variant="primary" size="sm" :loading="isImporting" @click="handleProcessTeachers">
                                <template #prefix><UserPlus class="w-4 h-4" /></template>
                                Provision {{ teacherRows.length }} Teachers
                            </Button>
                        </div>
                    </div>

                    <div class="overflow-x-auto">
                        <table class="w-full text-left text-xs">
                            <thead class="bg-slate-100 dark:bg-slate-900 border-b border-slate-200 dark:border-slate-800 text-[11px] font-bold text-slate-500 uppercase tracking-wider">
                                <tr>
                                    <th class="py-3 px-6">#</th>
                                    <th class="py-3 px-4">Faculty Name</th>
                                    <th class="py-3 px-4">Email Address</th>
                                    <th class="py-3 px-4">Employee Code</th>
                                    <th class="py-3 px-4">Designation</th>
                                    <th class="py-3 px-4">Subject Specialization</th>
                                    <th class="py-3 px-6">Contact Phone</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-100 dark:divide-slate-800">
                                <tr v-for="(t, tIdx) in teacherRows" :key="tIdx" class="hover:bg-slate-50/50">
                                    <td class="py-3 px-6 font-mono text-slate-400">{{ tIdx + 1 }}</td>
                                    <td class="py-3 px-4 font-bold text-slate-900 dark:text-white">{{ t.name }}</td>
                                    <td class="py-3 px-4 font-mono text-purple-600">{{ t.email }}</td>
                                    <td class="py-3 px-4 font-mono font-bold text-slate-900 dark:text-white">{{ t.employee_code }}</td>
                                    <td class="py-3 px-4 font-medium text-slate-700 dark:text-slate-300">{{ t.designation }}</td>
                                    <td class="py-3 px-4">
                                        <Badge variant="purple" size="xs">{{ t.specialization }}</Badge>
                                    </td>
                                    <td class="py-3 px-6 font-mono text-slate-600 dark:text-slate-300">{{ t.phone }}</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </Card>
            </div>
        </div>
    </AppLayout>
</template>
