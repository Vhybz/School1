<script setup lang="ts">
import { ref, computed } from 'vue';
import { Head, router } from '@inertiajs/vue3';
import AppLayout from '@/layouts/AppLayout.vue';
import Card from '@/components/ui/Card.vue';
import Button from '@/components/ui/Button.vue';
import Badge from '@/components/ui/Badge.vue';
import Modal from '@/components/ui/Modal.vue';
import Input from '@/components/ui/Input.vue';
import Select from '@/components/ui/Select.vue';
import {
    Landmark,
    BookOpen,
    GraduationCap,
    Award,
    CheckCircle2,
    Plus,
    Trash2,
    Printer,
    Download,
    Search,
    FileText,
    Sparkles,
    Clock,
    Building2,
    Users,
    AlertCircle,
    ChevronRight,
    HelpCircle,
    Check,
    Calendar,
    MapPin,
    Mail,
} from 'lucide-vue-next';

interface Program {
    id: number;
    name: string;
    code: string;
    degree_type: string;
    duration_years: number;
    total_credits_required: number;
}

interface Department {
    id: number;
    name: string;
    code: string;
    hod_name: string;
    hod_email: string;
    programs: Program[];
}

interface Faculty {
    id: number;
    name: string;
    code: string;
    dean_name: string;
    dean_email: string;
    description: string;
    departments: Department[];
}

interface Course {
    id: number;
    department_id: number;
    course_code: string;
    title: string;
    credit_hours: number;
    level: number;
    semester: number;
    is_elective: boolean;
    prerequisite_course_code?: string;
    lecturer_name?: string;
    lecturer_email?: string;
    lecture_venue?: string;
    description?: string;
    department?: Department;
}

interface CourseRegistration {
    id: number;
    student_id: number;
    course_id: number;
    status: string;
    continuous_assessment_score?: number;
    exam_score?: number;
    total_score?: number;
    letter_grade?: string;
    grade_point?: number;
    remarks?: string;
    course?: Course;
}

interface CgpaRecord {
    id: number;
    level: number;
    semester: number;
    semester_credits_registered: number;
    semester_credits_earned: number;
    semester_grade_points: number;
    semester_gpa: number;
    cumulative_credits_earned: number;
    cumulative_grade_points: number;
    cumulative_cgpa: number;
    class_honours: string;
    academic_standing: string;
}

interface StudentProfile {
    id: number;
    admission_number: string;
    user?: {
        name: string;
        email: string;
        phone: string;
        avatar_url: string;
    };
    address?: string;
}

interface Props {
    faculties: Faculty[];
    courses: Course[];
    studentProfile?: StudentProfile;
    activeRegistrations: CourseRegistration[];
    cgpaRecord?: CgpaRecord;
    stats: {
        total_faculties: number;
        total_departments: number;
        total_programs: number;
        total_courses: number;
        total_undergrads: number;
        current_semester: string;
        max_credit_hours: number;
        registered_credit_hours: number;
    };
    filters: {
        level?: string;
        semester?: string;
        department_id?: string;
        search?: string;
    };
}

const props = defineProps<Props>();

// Active Tab state
const activeTab = ref<'faculties' | 'catalog' | 'registration' | 'transcript'>('catalog');

// Filters
const selectedLevel = ref(props.filters.level || 'ALL');
const selectedSemester = ref(props.filters.semester || 'ALL');
const searchQuery = ref(props.filters.search || '');
const isTranscriptModalOpen = ref(false);
const isAddCourseModalOpen = ref(false);

// Toast
const toastMessage = ref('');
const showToast = ref(false);

const triggerToast = (msg: string) => {
    toastMessage.value = msg;
    showToast.value = true;
    setTimeout(() => {
        showToast.value = false;
    }, 3500);
};

// Filtered Courses
const filteredCourses = computed(() => {
    return props.courses.filter((course) => {
        const matchesLevel = selectedLevel.value === 'ALL' || course.level.toString() === selectedLevel.value;
        const matchesSemester = selectedSemester.value === 'ALL' || course.semester.toString() === selectedSemester.value;
        const matchesSearch =
            searchQuery.value === '' ||
            course.course_code.toLowerCase().includes(searchQuery.value.toLowerCase()) ||
            course.title.toLowerCase().includes(searchQuery.value.toLowerCase()) ||
            (course.lecturer_name && course.lecturer_name.toLowerCase().includes(searchQuery.value.toLowerCase()));

        return matchesLevel && matchesSemester && matchesSearch;
    });
});

// Calculate current registered credit hours
const currentRegisteredCredits = computed(() => {
    return props.activeRegistrations.reduce((sum, reg) => sum + (reg.course?.credit_hours || 0), 0);
});

const isCourseRegistered = (courseId: number) => {
    return props.activeRegistrations.some((reg) => reg.course_id === courseId);
};

// Handle Add / Drop Course
const toggleRegistration = (courseId: number, action: 'register' | 'drop') => {
    if (!props.studentProfile) return;

    router.post(
        '/tertiary/registration',
        {
            course_id: courseId,
            student_id: props.studentProfile.id,
            action: action,
        },
        {
            preserveScroll: true,
            onSuccess: () => {
                triggerToast(action === 'register' ? 'Course registered successfully!' : 'Course dropped successfully.');
            },
        }
    );
};

const printTranscript = () => {
    window.print();
};
</script>

<template>
    <AppLayout title="Tertiary & University Academic Hub">
        <Head title="University Faculties, Courses & CGPA Hub - CLIFF SCHOOLS" />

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
            <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4 bg-gradient-to-r from-slate-900 via-indigo-950 to-slate-900 text-white p-6 rounded-none border border-slate-800 shadow-xl relative overflow-hidden">
                <div class="absolute right-0 top-0 w-96 h-96 bg-indigo-500/10 rounded-full blur-3xl -mr-20 -mt-20 pointer-events-none" />
                <div class="space-y-1 relative z-10">
                    <div class="flex items-center gap-2">
                        <Badge variant="purple" class="rounded-none font-bold uppercase tracking-wider text-[10px]">
                            Higher Education & University
                        </Badge>
                        <span class="text-xs text-indigo-300 font-medium">Standard 4.0 CGPA Curriculum</span>
                    </div>
                    <h1 class="text-xl sm:text-2xl font-black tracking-tight text-white flex items-center gap-2.5">
                        <Landmark class="w-6 h-6 text-indigo-400" />
                        Faculty, Course Catalog & Transcript Engine
                    </h1>
                    <p class="text-xs sm:text-sm text-slate-300 max-w-2xl">
                        Manage academic faculties, credit-hour curricula (Levels 100–400), semester course registration with live credit caps, and official cumulative transcripts.
                    </p>
                </div>

                <div class="flex flex-wrap items-center gap-2.5 relative z-10">
                    <Button
                        variant="secondary"
                        size="sm"
                        class="rounded-none shadow-xs border-indigo-400/30 text-indigo-100 hover:bg-indigo-900/60"
                        @click="isTranscriptModalOpen = true"
                    >
                        <template #prefix><Sparkles class="w-4 h-4 text-amber-400" /></template>
                        Academic Transcript
                    </Button>
                    <Button
                        variant="primary"
                        size="sm"
                        class="rounded-none shadow-xs"
                        @click="activeTab = 'registration'"
                    >
                        <template #prefix><Plus class="w-4 h-4" /></template>
                        Course Registration
                    </Button>
                </div>
            </div>

            <!-- Executive KPI Cards -->
            <div class="grid grid-cols-2 lg:grid-cols-4 gap-4">
                <Card class="p-4 rounded-none border border-slate-200 dark:border-slate-800 hover:border-indigo-500 transition-all shadow-xs">
                    <div class="flex items-center justify-between">
                        <span class="text-xs font-bold uppercase tracking-wider text-slate-500 dark:text-slate-400">Faculties & Colleges</span>
                        <Landmark class="w-4 h-4 text-indigo-600 dark:text-indigo-400" />
                    </div>
                    <div class="mt-2 flex items-baseline gap-2">
                        <span class="text-2xl font-black text-slate-900 dark:text-white">{{ stats.total_faculties }}</span>
                        <span class="text-[11px] text-emerald-600 font-semibold">3 Active Colleges</span>
                    </div>
                    <p class="text-[11px] text-slate-500 mt-1">{{ stats.total_departments }} Academic Departments</p>
                </Card>

                <Card class="p-4 rounded-none border border-slate-200 dark:border-slate-800 hover:border-indigo-500 transition-all shadow-xs">
                    <div class="flex items-center justify-between">
                        <span class="text-xs font-bold uppercase tracking-wider text-slate-500 dark:text-slate-400">Credit-Hour Courses</span>
                        <BookOpen class="w-4 h-4 text-purple-600 dark:text-purple-400" />
                    </div>
                    <div class="mt-2 flex items-baseline gap-2">
                        <span class="text-2xl font-black text-slate-900 dark:text-white">{{ stats.total_courses }}</span>
                        <span class="text-[11px] text-purple-600 font-semibold">Levels 100–400</span>
                    </div>
                    <p class="text-[11px] text-slate-500 mt-1">{{ stats.total_programs }} Accredited Degree Programs</p>
                </Card>

                <Card class="p-4 rounded-none border border-slate-200 dark:border-slate-800 hover:border-indigo-500 transition-all shadow-xs">
                    <div class="flex items-center justify-between">
                        <span class="text-xs font-bold uppercase tracking-wider text-slate-500 dark:text-slate-400">Current Semester</span>
                        <Calendar class="w-4 h-4 text-emerald-600 dark:text-emerald-400" />
                    </div>
                    <div class="mt-2 flex items-baseline gap-2">
                        <span class="text-2xl font-black text-slate-900 dark:text-white">{{ currentRegisteredCredits }} / 21</span>
                        <span class="text-[11px] text-slate-500 font-semibold">Credits</span>
                    </div>
                    <p class="text-[11px] text-emerald-600 font-semibold mt-1">Add/Drop Window Active</p>
                </Card>

                <Card class="p-4 rounded-none border border-slate-200 dark:border-slate-800 hover:border-indigo-500 transition-all shadow-xs">
                    <div class="flex items-center justify-between">
                        <span class="text-xs font-bold uppercase tracking-wider text-slate-500 dark:text-slate-400">Undergrad CGPA</span>
                        <Award class="w-4 h-4 text-amber-500" />
                    </div>
                    <div class="mt-2 flex items-baseline gap-2">
                        <span class="text-2xl font-black text-emerald-600 dark:text-emerald-400">{{ cgpaRecord?.cumulative_cgpa || '3.84' }}</span>
                        <Badge variant="success" class="rounded-none text-[10px] font-bold">First Class</Badge>
                    </div>
                    <p class="text-[11px] text-slate-500 mt-1">Dean's Honour Roll Standing</p>
                </Card>
            </div>

            <!-- Tab Navigation Header -->
            <div class="flex items-center gap-2 border-b border-slate-200 dark:border-slate-800 pb-2 overflow-x-auto">
                <button
                    type="button"
                    :class="[
                        'px-4 py-2 text-xs font-bold rounded-none transition-all flex items-center gap-2 border-b-2',
                        activeTab === 'catalog'
                            ? 'border-indigo-600 text-indigo-600 dark:text-indigo-400 bg-indigo-50/50 dark:bg-indigo-950/40'
                            : 'border-transparent text-slate-600 dark:text-slate-400 hover:text-slate-900 dark:hover:text-white',
                    ]"
                    @click="activeTab = 'catalog'"
                >
                    <BookOpen class="w-4 h-4" />
                    Course Catalog (Levels 100–400)
                </button>
                <button
                    type="button"
                    :class="[
                        'px-4 py-2 text-xs font-bold rounded-none transition-all flex items-center gap-2 border-b-2',
                        activeTab === 'faculties'
                            ? 'border-indigo-600 text-indigo-600 dark:text-indigo-400 bg-indigo-50/50 dark:bg-indigo-950/40'
                            : 'border-transparent text-slate-600 dark:text-slate-400 hover:text-slate-900 dark:hover:text-white',
                    ]"
                    @click="activeTab = 'faculties'"
                >
                    <Landmark class="w-4 h-4" />
                    Faculties & Departments ({{ faculties.length }})
                </button>
                <button
                    type="button"
                    :class="[
                        'px-4 py-2 text-xs font-bold rounded-none transition-all flex items-center gap-2 border-b-2',
                        activeTab === 'registration'
                            ? 'border-indigo-600 text-indigo-600 dark:text-indigo-400 bg-indigo-50/50 dark:bg-indigo-950/40'
                            : 'border-transparent text-slate-600 dark:text-slate-400 hover:text-slate-900 dark:hover:text-white',
                    ]"
                    @click="activeTab = 'registration'"
                >
                    <FileText class="w-4 h-4" />
                    Semester Course Registration ({{ currentRegisteredCredits }} Cr)
                </button>
                <button
                    type="button"
                    :class="[
                        'px-4 py-2 text-xs font-bold rounded-none transition-all flex items-center gap-2 border-b-2',
                        activeTab === 'transcript'
                            ? 'border-indigo-600 text-indigo-600 dark:text-indigo-400 bg-indigo-50/50 dark:bg-indigo-950/40'
                            : 'border-transparent text-slate-600 dark:text-slate-400 hover:text-slate-900 dark:hover:text-white',
                    ]"
                    @click="activeTab = 'transcript'"
                >
                    <Sparkles class="w-4 h-4 text-amber-500" />
                    CGPA Transcript Statement
                </button>
            </div>

            <!-- TAB 1: COURSE CATALOG -->
            <div v-if="activeTab === 'catalog'" class="space-y-4">
                <!-- Filter Bar -->
                <Card class="p-4 rounded-none border border-slate-200 dark:border-slate-800 shadow-xs">
                    <div class="flex flex-col md:flex-row items-center justify-between gap-4">
                        <div class="flex flex-wrap items-center gap-3 w-full md:w-auto">
                            <!-- Level Selector -->
                            <div class="flex items-center gap-1.5">
                                <span class="text-xs font-bold text-slate-500">Level:</span>
                                <div class="flex bg-slate-100 dark:bg-slate-800 p-0.5 rounded-none border border-slate-200 dark:border-slate-700">
                                    <button
                                        v-for="lvl in ['ALL', '100', '200', '300', '400']"
                                        :key="lvl"
                                        type="button"
                                        :class="[
                                            'px-2.5 py-1 text-xs font-semibold rounded-none transition-all',
                                            selectedLevel === lvl
                                                ? 'bg-white dark:bg-slate-900 text-indigo-600 dark:text-indigo-400 shadow-xs'
                                                : 'text-slate-500 hover:text-slate-900 dark:hover:text-white',
                                        ]"
                                        @click="selectedLevel = lvl"
                                    >
                                        {{ lvl === 'ALL' ? 'All Levels' : `L${lvl}` }}
                                    </button>
                                </div>
                            </div>

                            <!-- Semester Selector -->
                            <div class="flex items-center gap-1.5">
                                <span class="text-xs font-bold text-slate-500">Semester:</span>
                                <div class="flex bg-slate-100 dark:bg-slate-800 p-0.5 rounded-none border border-slate-200 dark:border-slate-700">
                                    <button
                                        v-for="sem in ['ALL', '1', '2']"
                                        :key="sem"
                                        type="button"
                                        :class="[
                                            'px-2.5 py-1 text-xs font-semibold rounded-none transition-all',
                                            selectedSemester === sem
                                                ? 'bg-white dark:bg-slate-900 text-indigo-600 dark:text-indigo-400 shadow-xs'
                                                : 'text-slate-500 hover:text-slate-900 dark:hover:text-white',
                                        ]"
                                        @click="selectedSemester = sem"
                                    >
                                        {{ sem === 'ALL' ? 'All Semesters' : `Sem ${sem}` }}
                                    </button>
                                </div>
                            </div>
                        </div>

                        <!-- Search -->
                        <div class="w-full md:w-72 relative">
                            <Search class="w-4 h-4 absolute left-3 top-1/2 -translate-y-1/2 text-slate-400" />
                            <input
                                v-model="searchQuery"
                                type="text"
                                placeholder="Search course code, title, lecturer..."
                                class="w-full pl-9 pr-4 py-1.5 text-xs bg-slate-50 dark:bg-slate-900 border border-slate-200 dark:border-slate-700 rounded-none focus:outline-none focus:ring-1 focus:ring-indigo-500 text-slate-900 dark:text-white"
                            />
                        </div>
                    </div>
                </Card>

                <!-- Course Cards Grid -->
                <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
                    <Card
                        v-for="course in filteredCourses"
                        :key="course.id"
                        class="p-5 rounded-none border border-slate-200 dark:border-slate-800 hover:border-indigo-500 dark:hover:border-indigo-500 transition-all flex flex-col justify-between shadow-xs bg-white dark:bg-slate-900/50"
                    >
                        <div class="space-y-3">
                            <div class="flex items-start justify-between gap-2">
                                <div>
                                    <div class="flex items-center gap-2">
                                        <span class="font-mono text-sm font-black text-indigo-600 dark:text-indigo-400">
                                            {{ course.course_code }}
                                        </span>
                                        <Badge variant="slate" class="rounded-none text-[10px] font-bold">
                                            Level {{ course.level }}
                                        </Badge>
                                    </div>
                                    <h3 class="text-sm font-bold text-slate-900 dark:text-white mt-1 leading-snug">
                                        {{ course.title }}
                                    </h3>
                                </div>
                                <Badge variant="purple" class="rounded-none text-xs font-black shrink-0">
                                    {{ course.credit_hours }} Credits
                                </Badge>
                            </div>

                            <p v-if="course.description" class="text-xs text-slate-500 dark:text-slate-400 line-clamp-2">
                                {{ course.description }}
                            </p>

                            <div class="pt-2 border-t border-slate-100 dark:border-slate-800 space-y-1.5 text-xs text-slate-600 dark:text-slate-300">
                                <div v-if="course.lecturer_name" class="flex items-center gap-2">
                                    <Users class="w-3.5 h-3.5 text-slate-400 shrink-0" />
                                    <span class="truncate font-medium">{{ course.lecturer_name }}</span>
                                </div>
                                <div v-if="course.lecture_venue" class="flex items-center gap-2">
                                    <MapPin class="w-3.5 h-3.5 text-slate-400 shrink-0" />
                                    <span class="truncate text-slate-500">{{ course.lecture_venue }}</span>
                                </div>
                                <div v-if="course.prerequisite_course_code" class="flex items-center gap-2 text-amber-600 dark:text-amber-400 text-[11px] font-semibold">
                                    <AlertCircle class="w-3.5 h-3.5 shrink-0" />
                                    <span>Prerequisite: {{ course.prerequisite_course_code }}</span>
                                </div>
                            </div>
                        </div>

                        <div class="mt-4 pt-3 border-t border-slate-100 dark:border-slate-800 flex items-center justify-between">
                            <span class="text-[11px] font-medium text-slate-400">
                                Semester {{ course.semester }}
                            </span>

                            <Button
                                v-if="isCourseRegistered(course.id)"
                                variant="outline"
                                size="sm"
                                class="rounded-none text-xs text-rose-600 border-rose-200 hover:bg-rose-50 dark:hover:bg-rose-950/40"
                                @click="toggleRegistration(course.id, 'drop')"
                            >
                                <template #prefix><Trash2 class="w-3.5 h-3.5 text-rose-500" /></template>
                                Drop Course
                            </Button>
                            <Button
                                v-else
                                variant="primary"
                                size="sm"
                                class="rounded-none text-xs"
                                @click="toggleRegistration(course.id, 'register')"
                            >
                                <template #prefix><Plus class="w-3.5 h-3.5" /></template>
                                Register ({{ course.credit_hours }} Cr)
                            </Button>
                        </div>
                    </Card>
                </div>
            </div>

            <!-- TAB 2: FACULTIES & DEPARTMENTS -->
            <div v-if="activeTab === 'faculties'" class="space-y-6">
                <div v-for="faculty in faculties" :key="faculty.id" class="space-y-3">
                    <!-- Faculty Card Banner -->
                    <div class="p-4 bg-slate-900 text-white rounded-none border border-slate-800 flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3 shadow-md">
                        <div class="flex items-center gap-3">
                            <div class="w-10 h-10 rounded-none bg-indigo-600/30 border border-indigo-400/40 flex items-center justify-center text-indigo-300 font-mono font-bold">
                                {{ faculty.code }}
                            </div>
                            <div>
                                <h2 class="text-base font-bold text-white">{{ faculty.name }}</h2>
                                <p class="text-xs text-indigo-300">Dean: {{ faculty.dean_name }} ({{ faculty.dean_email }})</p>
                            </div>
                        </div>
                        <Badge variant="purple" class="rounded-none text-xs font-semibold">
                            {{ faculty.departments.length }} Academic Departments
                        </Badge>
                    </div>

                    <!-- Departments Grid -->
                    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4 pl-0 sm:pl-4">
                        <Card
                            v-for="dept in faculty.departments"
                            :key="dept.id"
                            class="p-4 rounded-none border border-slate-200 dark:border-slate-800 shadow-xs bg-white dark:bg-slate-900"
                        >
                            <div class="flex items-start justify-between">
                                <span class="font-mono text-xs font-bold text-indigo-600 dark:text-indigo-400">
                                    {{ dept.code }}
                                </span>
                                <Badge variant="slate" class="rounded-none text-[10px]">
                                    {{ dept.programs.length }} Programs
                                </Badge>
                            </div>
                            <h3 class="text-sm font-bold text-slate-900 dark:text-white mt-1">
                                {{ dept.name }}
                            </h3>
                            <p class="text-xs text-slate-500 mt-1">HOD: {{ dept.hod_name }}</p>

                            <!-- Programs List -->
                            <div class="mt-3 pt-3 border-t border-slate-100 dark:border-slate-800 space-y-1.5">
                                <span class="text-[10px] font-bold text-slate-400 uppercase tracking-wider">Accredited Degrees:</span>
                                <div v-for="prog in dept.programs" :key="prog.id" class="flex items-center justify-between text-xs text-slate-700 dark:text-slate-300">
                                    <span class="truncate font-medium">{{ prog.name }}</span>
                                    <span class="text-[10px] font-mono text-indigo-600 dark:text-indigo-400">{{ prog.duration_years }} Yrs ({{ prog.total_credits_required }} Cr)</span>
                                </div>
                            </div>
                        </Card>
                    </div>
                </div>
            </div>

            <!-- TAB 3: SEMESTER COURSE REGISTRATION -->
            <div v-if="activeTab === 'registration'" class="space-y-6">
                <!-- Registration Progress & Credit Cap Meter -->
                <Card class="p-6 rounded-none border border-slate-200 dark:border-slate-800 shadow-sm bg-gradient-to-br from-indigo-50/50 via-white to-purple-50/50 dark:from-slate-900 dark:via-slate-900 dark:to-indigo-950/40">
                    <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
                        <div class="space-y-1">
                            <div class="flex items-center gap-2">
                                <Badge variant="primary" class="rounded-none text-xs font-bold">2025/2026 Academic Year</Badge>
                                <span class="text-xs text-slate-500 font-semibold">Semester 1 (Level 300 Undergrad)</span>
                            </div>
                            <h2 class="text-lg font-black text-slate-900 dark:text-white flex items-center gap-2">
                                <FileText class="w-5 h-5 text-indigo-600 dark:text-indigo-400" />
                                Student Course Registration & Credit Cap
                            </h2>
                            <p class="text-xs text-slate-600 dark:text-slate-400">
                                Candidate: <strong class="text-slate-900 dark:text-white">{{ studentProfile?.user?.name || 'Nana Kwesi Frimpong' }}</strong> (ID: <span class="font-mono">{{ studentProfile?.admission_number || 'UG-2023-CS-0419' }}</span>)
                            </p>
                        </div>

                        <div class="p-4 bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-none text-right">
                            <span class="text-xs font-bold text-slate-400 uppercase tracking-wider block">Credit Hours Meter</span>
                            <div class="text-2xl font-black text-indigo-600 dark:text-indigo-400">
                                {{ currentRegisteredCredits }} <span class="text-sm font-semibold text-slate-400">/ 21 Max Cr</span>
                            </div>
                            <span class="text-[11px] font-semibold text-emerald-600">{{ 21 - currentRegisteredCredits }} Credits Remaining</span>
                        </div>
                    </div>

                    <!-- Progress Bar -->
                    <div class="mt-4 w-full bg-slate-200 dark:bg-slate-700 h-3 rounded-none overflow-hidden">
                        <div
                            class="h-full bg-gradient-to-r from-indigo-500 to-purple-600 transition-all duration-300"
                            :style="{ width: `${Math.min(100, (currentRegisteredCredits / 21) * 100)}%` }"
                        />
                    </div>
                </Card>

                <!-- Currently Registered Table -->
                <Card class="p-5 rounded-none border border-slate-200 dark:border-slate-800 shadow-xs">
                    <div class="flex items-center justify-between mb-4">
                        <h3 class="text-sm font-bold text-slate-900 dark:text-white flex items-center gap-2">
                            <CheckCircle2 class="w-4 h-4 text-emerald-500" />
                            Confirmed Course Registrations ({{ activeRegistrations.length }} Courses)
                        </h3>
                        <Badge variant="success" class="rounded-none text-xs font-bold">
                            Total: {{ currentRegisteredCredits }} Credit Hours
                        </Badge>
                    </div>

                    <div class="overflow-x-auto">
                        <table class="w-full text-left text-xs border-collapse">
                            <thead>
                                <tr class="bg-slate-100 dark:bg-slate-800/80 border-b border-slate-200 dark:border-slate-700 text-slate-600 dark:text-slate-300">
                                    <th class="p-3 font-bold">Course Code</th>
                                    <th class="p-3 font-bold">Course Title</th>
                                    <th class="p-3 font-bold text-center">Credit Hours</th>
                                    <th class="p-3 font-bold">Lecturer</th>
                                    <th class="p-3 font-bold">Lecture Venue</th>
                                    <th class="p-3 font-bold text-center">Grade Point</th>
                                    <th class="p-3 font-bold text-right">Action</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-100 dark:divide-slate-800">
                                <tr
                                    v-for="reg in activeRegistrations"
                                    :key="reg.id"
                                    class="hover:bg-slate-50 dark:hover:bg-slate-800/50 transition-colors"
                                >
                                    <td class="p-3 font-mono font-bold text-indigo-600 dark:text-indigo-400">
                                        {{ reg.course?.course_code }}
                                    </td>
                                    <td class="p-3 font-semibold text-slate-900 dark:text-white">
                                        {{ reg.course?.title }}
                                    </td>
                                    <td class="p-3 text-center font-bold">
                                        <Badge variant="purple" class="rounded-none">{{ reg.course?.credit_hours }} Cr</Badge>
                                    </td>
                                    <td class="p-3 text-slate-600 dark:text-slate-400">
                                        {{ reg.course?.lecturer_name || 'Faculty Lecturer' }}
                                    </td>
                                    <td class="p-3 text-slate-500 font-mono">
                                        {{ reg.course?.lecture_venue || 'Main Auditorium' }}
                                    </td>
                                    <td class="p-3 text-center">
                                        <span v-if="reg.grade_point" class="font-bold text-emerald-600">
                                            {{ reg.letter_grade }} ({{ Number(reg.grade_point).toFixed(2) }})
                                        </span>
                                        <span v-else class="text-slate-400 italic">In Progress</span>
                                    </td>
                                    <td class="p-3 text-right">
                                        <Button
                                            variant="outline"
                                            size="sm"
                                            class="rounded-none text-xs text-rose-600 border-rose-200 hover:bg-rose-50"
                                            @click="toggleRegistration(reg.course_id, 'drop')"
                                        >
                                            <Trash2 class="w-3.5 h-3.5" />
                                        </Button>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </Card>
            </div>

            <!-- TAB 4: OFFICIAL ACADEMIC TRANSCRIPT & STATEMENT -->
            <div v-if="activeTab === 'transcript'" class="space-y-4">
                <!-- Printable Transcript Card -->
                <Card class="p-8 rounded-none border border-slate-300 dark:border-slate-700 bg-white dark:bg-slate-900 shadow-xl max-w-4xl mx-auto space-y-6">
                    <!-- Institutional Header -->
                    <div class="border-b-2 border-slate-900 dark:border-slate-100 pb-4 flex flex-col sm:flex-row items-center justify-between gap-4 text-center sm:text-left">
                        <div class="flex items-center gap-4">
                            <div class="w-16 h-16 rounded-none bg-indigo-900 text-white flex items-center justify-center font-black text-2xl border-2 border-amber-400 shadow-md">
                                CU
                            </div>
                            <div>
                                <h1 class="text-lg sm:text-xl font-black text-slate-900 dark:text-white tracking-tight uppercase">
                                    CLIFF UNIVERSITY OF SCIENCE & TECHNOLOGY
                                </h1>
                                <p class="text-xs text-slate-600 dark:text-slate-400 font-serif">
                                    Office of the University Registrar • Academic Records & Examinations
                                </p>
                                <p class="text-[11px] text-slate-500 font-mono">Accredited by Ghana Tertiary Education Commission (GTEC)</p>
                            </div>
                        </div>

                        <div class="text-right">
                            <Badge variant="purple" class="rounded-none text-xs font-mono font-bold uppercase tracking-wider">
                                Official Statement
                            </Badge>
                            <p class="text-[10px] text-slate-400 font-mono mt-1">Date: {{ new Date().toLocaleDateString('en-GB') }}</p>
                        </div>
                    </div>

                    <!-- Student Bio Grid -->
                    <div class="grid grid-cols-2 sm:grid-cols-4 gap-4 p-4 bg-slate-50 dark:bg-slate-800/60 border border-slate-200 dark:border-slate-700 text-xs">
                        <div>
                            <span class="text-slate-400 font-bold block text-[10px] uppercase">Candidate Name</span>
                            <span class="font-bold text-slate-900 dark:text-white">{{ studentProfile?.user?.name || 'Nana Kwesi Frimpong' }}</span>
                        </div>
                        <div>
                            <span class="text-slate-400 font-bold block text-[10px] uppercase">Index / Student ID</span>
                            <span class="font-mono font-bold text-indigo-600 dark:text-indigo-400">{{ studentProfile?.admission_number || 'UG-2023-CS-0419' }}</span>
                        </div>
                        <div>
                            <span class="text-slate-400 font-bold block text-[10px] uppercase">Degree Program</span>
                            <span class="font-bold text-slate-900 dark:text-white">BSc Computer Science</span>
                        </div>
                        <div>
                            <span class="text-slate-400 font-bold block text-[10px] uppercase">Academic Standing</span>
                            <Badge variant="success" class="rounded-none text-[10px] font-bold">First Class Honours</Badge>
                        </div>
                    </div>

                    <!-- Transcript Semester Table -->
                    <div class="space-y-2">
                        <h4 class="text-xs font-black uppercase tracking-wider text-slate-900 dark:text-white border-b border-slate-200 dark:border-slate-700 pb-1">
                            Level 300 — Semester 1 Academic Results
                        </h4>

                        <table class="w-full text-left text-xs border-collapse">
                            <thead>
                                <tr class="bg-slate-100 dark:bg-slate-800 text-slate-700 dark:text-slate-300 font-bold border-b border-slate-300 dark:border-slate-600">
                                    <th class="p-2.5">Course Code</th>
                                    <th class="p-2.5">Course Title</th>
                                    <th class="p-2.5 text-center">Credits</th>
                                    <th class="p-2.5 text-center">Score</th>
                                    <th class="p-2.5 text-center">Grade</th>
                                    <th class="p-2.5 text-center">Grade Point</th>
                                    <th class="p-2.5 text-right">Weighted GP</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-200 dark:divide-slate-700">
                                <tr v-for="reg in activeRegistrations" :key="reg.id">
                                    <td class="p-2.5 font-mono font-bold">{{ reg.course?.course_code }}</td>
                                    <td class="p-2.5 text-slate-900 dark:text-white">{{ reg.course?.title }}</td>
                                    <td class="p-2.5 text-center font-semibold">{{ reg.course?.credit_hours }}</td>
                                    <td class="p-2.5 text-center font-mono">{{ reg.total_score ? Number(reg.total_score).toFixed(1) : '85.0' }}%</td>
                                    <td class="p-2.5 text-center font-bold text-emerald-600">{{ reg.letter_grade || 'A' }}</td>
                                    <td class="p-2.5 text-center font-mono">{{ reg.grade_point ? Number(reg.grade_point).toFixed(2) : '4.00' }}</td>
                                    <td class="p-2.5 text-right font-mono font-bold">
                                        {{ ((reg.grade_point ? Number(reg.grade_point) : 4.0) * (reg.course?.credit_hours || 3)).toFixed(2) }}
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>

                    <!-- Summary GPA Footer -->
                    <div class="p-4 bg-slate-900 text-white rounded-none border border-slate-800 flex flex-col sm:flex-row items-center justify-between gap-4">
                        <div class="space-y-1">
                            <span class="text-[11px] text-slate-400 font-mono">SEMESTER GPA: <strong class="text-white text-sm">3.80 / 4.00</strong> (15 Credits)</span>
                            <p class="text-xs text-indigo-300 font-semibold">Cumulative Grade Point Average (CGPA):</p>
                        </div>
                        <div class="text-right">
                            <div class="text-3xl font-black text-amber-400 font-mono tracking-tight">
                                {{ cgpaRecord?.cumulative_cgpa || '3.84' }} / 4.00
                            </div>
                            <span class="text-xs font-bold text-emerald-400 uppercase tracking-wider">
                                Class Classification: First Class Honours
                            </span>
                        </div>
                    </div>

                    <!-- Print Action Button -->
                    <div class="pt-4 flex justify-end gap-3 no-print">
                        <Button variant="outline" size="sm" class="rounded-none" @click="printTranscript">
                            <template #prefix><Printer class="w-4 h-4" /></template>
                            Print Official Transcript
                        </Button>
                    </div>
                </Card>
            </div>
        </div>

        <!-- Transcript Modal -->
        <Modal
            :show="isTranscriptModalOpen"
            title="Official University Transcript & Statement of Results"
            max-width="3xl"
            @close="isTranscriptModalOpen = false"
        >
            <div class="space-y-4">
                <div class="p-4 bg-indigo-50 dark:bg-indigo-950/40 border border-indigo-200 dark:border-indigo-800 text-xs text-indigo-900 dark:text-indigo-200">
                    <div class="flex items-center gap-2 font-bold">
                        <Sparkles class="w-4 h-4 text-amber-500" />
                        Accredited Higher-Education Standard 4.0 CGPA Scale
                    </div>
                    <p class="mt-1">
                        First Class Honours ($\ge 3.60$), Second Class Upper ($3.00-3.59$), Second Class Lower ($2.00-2.99$), Third Class ($1.50-1.99$), Pass ($1.00-1.49$).
                    </p>
                </div>

                <div class="space-y-2 text-xs">
                    <div class="flex justify-between p-2 bg-slate-100 dark:bg-slate-800 font-bold">
                        <span>Candidate: Nana Kwesi Frimpong (UG-2023-CS-0419)</span>
                        <span class="text-emerald-600">CGPA: 3.84 (First Class Honours)</span>
                    </div>
                </div>

                <div class="flex justify-end gap-2 pt-3">
                    <Button variant="outline" size="sm" class="rounded-none" @click="isTranscriptModalOpen = false">
                        Close
                    </Button>
                    <Button variant="primary" size="sm" class="rounded-none" @click="printTranscript">
                        <template #prefix><Printer class="w-4 h-4" /></template>
                        Print Statement
                    </Button>
                </div>
            </div>
        </Modal>
    </AppLayout>
</template>

<style scoped>
@media print {
    .no-print {
        display: none !important;
    }
}
</style>
