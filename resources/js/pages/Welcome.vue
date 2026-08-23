<script setup lang="ts">
import { ref } from 'vue';
import { Head, Link } from '@inertiajs/vue3';
import Card from '@/components/ui/Card.vue';
import Badge from '@/components/ui/Badge.vue';
import Button from '@/components/ui/Button.vue';
import {
    School,
    GraduationCap,
    CheckCircle2,
    CalendarCheck,
    CreditCard,
    TrendingUp,
    FileSpreadsheet,
    ArrowRight,
    Sparkles,
    ShieldCheck,
    Users,
    MessageSquare,
    DollarSign,
    Award,
    ChevronRight,
    Building2,
} from 'lucide-vue-next';

const billingPeriod = ref<'monthly' | 'annual'>('monthly');
</script>

<template>
    <div class="min-h-screen bg-slate-50 dark:bg-slate-950 font-sans text-slate-800 dark:text-slate-100 flex flex-col justify-between selection:bg-indigo-500 selection:text-white">
        <Head title="CLIFF SCHOOLS - The Modern Cloud School Management Platform" />

        <!-- Navigation Header -->
        <header class="sticky top-0 z-40 h-16 border-b border-slate-200/80 dark:border-slate-800 bg-white/90 dark:bg-slate-900/90 backdrop-blur-md px-4 sm:px-8 flex items-center justify-between">
            <div class="flex items-center gap-3">
                <div class="w-9 h-9 rounded-none bg-indigo-600 flex items-center justify-center text-white font-bold shadow-sm">
                    <School class="w-5 h-5" />
                </div>
                <div>
                    <span class="font-display font-black text-lg text-slate-900 dark:text-white tracking-tight block leading-tight">
                        CLIFF SCHOOLS
                    </span>
                    <span class="text-[10px] font-semibold text-indigo-600 dark:text-indigo-400 uppercase tracking-widest block">
                        Cloud SMS Platform
                    </span>
                </div>
            </div>

            <nav class="hidden md:flex items-center gap-6 text-xs font-semibold text-slate-600 dark:text-slate-300">
                <a href="#features" class="hover:text-indigo-600 dark:hover:text-indigo-400 transition-colors">Features</a>
                <a href="#pricing" class="hover:text-indigo-600 dark:hover:text-indigo-400 transition-colors">Pricing (GH₵)</a>
                <Link href="/saas/dashboard" class="hover:text-purple-600 dark:hover:text-purple-400 transition-colors flex items-center gap-1">
                    <Building2 class="w-3.5 h-3.5" />
                    SaaS Master Panel
                </Link>
            </nav>

            <div class="flex items-center gap-3">
                <Link href="/dashboard">
                    <Button variant="outline" size="sm" class="rounded-none font-medium">
                        Live Portal Demo
                    </Button>
                </Link>
                <Link href="/register-school">
                    <Button variant="primary" size="sm" class="rounded-none font-bold shadow-sm">
                        Start 1 Term Free Trial
                    </Button>
                </Link>
            </div>
        </header>

        <!-- Hero Section -->
        <section class="relative pt-16 pb-20 px-4 sm:px-6 lg:px-8 max-w-7xl mx-auto text-center space-y-8">
            <div class="inline-flex items-center gap-2 px-3.5 py-1.5 rounded-none bg-emerald-50 dark:bg-emerald-950/60 border border-emerald-200 dark:border-emerald-800 text-xs font-semibold text-emerald-800 dark:text-emerald-300">
                <Sparkles class="w-3.5 h-3.5 text-emerald-600" />
                <span>1 Full Academic Term 100% Free • Flexible Monthly Packages Thereafter</span>
            </div>

            <h1 class="text-4xl sm:text-6xl font-display font-extrabold text-slate-900 dark:text-white tracking-tight max-w-4xl mx-auto leading-tight sm:leading-none">
                Empower your school with <span class="text-indigo-600 dark:text-indigo-400">CLIFF SCHOOLS</span>
            </h1>

            <p class="text-base sm:text-lg text-slate-600 dark:text-slate-300 max-w-2xl mx-auto leading-relaxed">
                Experience full morning roll calls, automated WAEC & GES report cards, MTN MoMo fee collections, and SMS broadcasts completely free for your first academic term.
            </p>

            <!-- CTA Buttons -->
            <div class="flex flex-wrap items-center justify-center gap-4 pt-2">
                <Link href="/register-school">
                    <Button variant="primary" size="lg" class="rounded-none font-bold shadow-md">
                        Start 1 Term Free Trial (90 Days)
                        <template #suffix><ArrowRight class="w-4 h-4" /></template>
                    </Button>
                </Link>
                <Link href="/dashboard">
                    <Button variant="outline" size="lg" class="rounded-none font-semibold">
                        Enter Mmeredane Estate Portal
                    </Button>
                </Link>
            </div>

            <!-- Trust Badge Roster -->
            <div class="pt-10 border-t border-slate-200 dark:border-slate-800">
                <p class="text-xs font-semibold uppercase tracking-widest text-slate-400 mb-4">
                    Trusted by forward-thinking Ghanaian basic & secondary schools
                </p>
                <div class="flex flex-wrap items-center justify-center gap-6 sm:gap-10 text-xs font-bold text-slate-600 dark:text-slate-400">
                    <span class="flex items-center gap-2">🏫 Mmeredane Estate JHS & Primary</span>
                    <span class="flex items-center gap-2">🎓 Achimota Basic School</span>
                    <span class="flex items-center gap-2">🏛️ St. Augustine Academy</span>
                    <span class="flex items-center gap-2">⭐ Ridge Royal Montessori</span>
                </div>
            </div>
        </section>

        <!-- Live Preview Showcase -->
        <section class="max-w-6xl mx-auto px-4 sm:px-6 pb-20">
            <div class="p-2 sm:p-4 bg-slate-900 rounded-none shadow-2xl border border-slate-800">
                <div class="flex items-center justify-between px-3 py-2 border-b border-slate-800 text-xs font-mono text-slate-400 mb-3">
                    <div class="flex items-center gap-2">
                        <span class="w-3 h-3 bg-rose-500 inline-block" />
                        <span class="w-3 h-3 bg-amber-500 inline-block" />
                        <span class="w-3 h-3 bg-emerald-500 inline-block" />
                    </div>
                    <span>https://mmeredane.cliffschools.app</span>
                    <span>CLIFF SCHOOLS CLOUD</span>
                </div>

                <!-- Embedded Interactive Portal Snippet -->
                <div class="bg-white dark:bg-slate-950 p-6 space-y-6 text-left">
                    <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 pb-4 border-b border-slate-200 dark:border-slate-800">
                        <div>
                            <span class="text-xs font-semibold text-emerald-600 font-mono">2025/2026 Academic Year • Term 2</span>
                            <h3 class="text-xl font-bold text-slate-900 dark:text-white">Mmeredane Estate JHS and Primary</h3>
                        </div>
                        <Badge variant="success" size="lg">96.4% Roll Call Today</Badge>
                    </div>

                    <div class="grid grid-cols-1 sm:grid-cols-3 gap-4">
                        <div class="p-4 bg-slate-50 dark:bg-slate-900 border border-slate-200 dark:border-slate-800">
                            <span class="text-xs text-slate-400 font-semibold uppercase">Total Enrollment</span>
                            <p class="text-2xl font-bold text-slate-900 dark:text-white mt-1">450 Students</p>
                            <span class="text-xs text-emerald-600 font-medium">14 Active Classrooms</span>
                        </div>
                        <div class="p-4 bg-slate-50 dark:bg-slate-900 border border-slate-200 dark:border-slate-800">
                            <span class="text-xs text-slate-400 font-semibold uppercase">Tuition Recovered (GH₵)</span>
                            <p class="text-2xl font-bold text-slate-900 dark:text-white mt-1">GH₵142,850</p>
                            <span class="text-xs text-indigo-600 font-medium">84.5% Collection Rate</span>
                        </div>
                        <div class="p-4 bg-slate-50 dark:bg-slate-900 border border-slate-200 dark:border-slate-800">
                            <span class="text-xs text-slate-400 font-semibold uppercase">Academic Pass Rate</span>
                            <p class="text-2xl font-bold text-slate-900 dark:text-white mt-1">97.2%</p>
                            <span class="text-xs text-purple-600 font-medium">BECE Stanine Optimized</span>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Core Features Grid -->
        <section id="features" class="py-16 bg-white dark:bg-slate-900 border-y border-slate-200 dark:border-slate-800 px-4 sm:px-6 lg:px-8">
            <div class="max-w-7xl mx-auto space-y-12">
                <div class="text-center space-y-3 max-w-2xl mx-auto">
                    <h2 class="text-3xl font-bold font-display text-slate-900 dark:text-white tracking-tight">
                        Engineered specifically for Ghanaian Schools
                    </h2>
                    <p class="text-sm text-slate-500">
                        Everything you need to manage Kindergarten, Primary, JHS, and SHS streams under one roof.
                    </p>
                </div>

                <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
                    <!-- Feature 1 -->
                    <Card class="p-6 space-y-3">
                        <div class="w-10 h-10 bg-indigo-50 dark:bg-indigo-950 text-indigo-600 flex items-center justify-center font-bold">
                            <Award class="w-5 h-5" />
                        </div>
                        <h4 class="font-bold text-base text-slate-900 dark:text-white">WAEC & GES Grading Scales</h4>
                        <p class="text-xs text-slate-500 leading-relaxed">
                            Full built-in calculation for School-Based Assessment (SBA), JHS BECE Stanines, and SHS WASSCE 9-point scale with automatic position rankings.
                        </p>
                    </Card>

                    <!-- Feature 2 -->
                    <Card class="p-6 space-y-3">
                        <div class="w-10 h-10 bg-emerald-50 dark:bg-emerald-950 text-emerald-600 flex items-center justify-center font-bold">
                            <CreditCard class="w-5 h-5" />
                        </div>
                        <h4 class="font-bold text-base text-slate-900 dark:text-white">MTN MoMo & Telecel Payments</h4>
                        <p class="text-xs text-slate-500 leading-relaxed">
                            Collect tuition and boarding levies directly in Ghana Cedis (GH₵). Automated instant PDF receipts and SMS confirmation to parents.
                        </p>
                    </Card>

                    <!-- Feature 3 -->
                    <Card class="p-6 space-y-3">
                        <div class="w-10 h-10 bg-purple-50 dark:bg-purple-950 text-purple-600 flex items-center justify-center font-bold">
                            <MessageSquare class="w-5 h-5" />
                        </div>
                        <h4 class="font-bold text-base text-slate-900 dark:text-white">Instant Parent SMS Broadcasts</h4>
                        <p class="text-xs text-slate-500 leading-relaxed">
                            Send morning absence notifications at 9:00 AM, fee reminders, exam timetable schedules, and terminal report card download links.
                        </p>
                    </Card>

                    <!-- Feature 4 -->
                    <Card class="p-6 space-y-3">
                        <div class="w-10 h-10 bg-amber-50 dark:bg-amber-950 text-amber-600 flex items-center justify-center font-bold">
                            <FileSpreadsheet class="w-5 h-5" />
                        </div>
                        <h4 class="font-bold text-base text-slate-900 dark:text-white">Printable Terminal Report Cards</h4>
                        <p class="text-xs text-slate-500 leading-relaxed">
                            Official watermarked report cards with student bio dossiers, subject grade tables, attendance percentages, and headmaster signature blocks.
                        </p>
                    </Card>

                    <!-- Feature 5 -->
                    <Card class="p-6 space-y-3">
                        <div class="w-10 h-10 bg-blue-50 dark:bg-blue-950 text-blue-600 flex items-center justify-center font-bold">
                            <Building2 class="w-5 h-5" />
                        </div>
                        <h4 class="font-bold text-base text-slate-900 dark:text-white">Multi-Tenant Campus Isolation</h4>
                        <p class="text-xs text-slate-500 leading-relaxed">
                            Each school gets a secure, private cloud workspace with custom subdomain, isolated student records, and customizable brand color themes.
                        </p>
                    </Card>

                    <!-- Feature 6 -->
                    <Card class="p-6 space-y-3">
                        <div class="w-10 h-10 bg-rose-50 dark:bg-rose-950 text-rose-600 flex items-center justify-center font-bold">
                            <ShieldCheck class="w-5 h-5" />
                        </div>
                        <h4 class="font-bold text-base text-slate-900 dark:text-white">Multi-Role Access Controls</h4>
                        <p class="text-xs text-slate-500 leading-relaxed">
                            Fine-grained permissions for Headmasters, Subject Teachers, Class Teachers, Accountants / Bursars, Parents, and Students.
                        </p>
                    </Card>
                </div>
            </div>
        </section>

        <!-- Pricing Section in Ghana Cedis -->
        <section id="pricing" class="py-20 px-4 sm:px-6 lg:px-8 max-w-7xl mx-auto space-y-12">
            <div class="text-center space-y-3 max-w-2xl mx-auto">
                <h2 class="text-3xl sm:text-4xl font-bold font-display text-slate-900 dark:text-white tracking-tight">
                    Simple, Transparent Pricing in Ghana Cedis (GH₵)
                </h2>
                <p class="text-sm text-slate-500">
                    Use CLIFF SCHOOLS free for 1 full academic term (approx. 90 days). Choose your package and subscribe on a flexible monthly basis thereafter.
                </p>
            </div>

            <!-- Pricing Cards (3 Tiers) -->
            <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
                <!-- Starter Plan -->
                <Card class="p-6 sm:p-8 space-y-6 relative border-slate-200 dark:border-slate-800">
                    <div>
                        <h3 class="font-bold text-lg text-slate-900 dark:text-white">Starter Basic</h3>
                        <p class="text-xs text-slate-500 mt-1">Ideal for small Kindergarten & Primary schools</p>
                        <div class="mt-4 flex items-baseline gap-1">
                            <span class="text-3xl font-black font-mono text-slate-900 dark:text-white">GH₵250</span>
                            <span class="text-xs text-slate-400">/ month</span>
                        </div>
                    </div>

                    <ul class="space-y-3 text-xs text-slate-600 dark:text-slate-300">
                        <li class="flex items-center gap-2"><CheckCircle2 class="w-4 h-4 text-emerald-500 shrink-0" /> Up to 250 Students</li>
                        <li class="flex items-center gap-2"><CheckCircle2 class="w-4 h-4 text-emerald-500 shrink-0" /> Primary School Roll Call Tracker</li>
                        <li class="flex items-center gap-2"><CheckCircle2 class="w-4 h-4 text-emerald-500 shrink-0" /> Standard Terminal Report Cards</li>
                        <li class="flex items-center gap-2"><CheckCircle2 class="w-4 h-4 text-emerald-500 shrink-0" /> Invoicing & Receipts (GH₵)</li>
                        <li class="flex items-center gap-2"><CheckCircle2 class="w-4 h-4 text-emerald-500 shrink-0" /> Email Support</li>
                    </ul>

                    <Link href="/register-school?plan=starter" class="block">
                        <Button variant="outline" size="md" class="w-full rounded-none font-bold">
                            Start 1 Term Free Trial
                        </Button>
                    </Link>
                </Card>

                <!-- Growth Plan (Most Popular) -->
                <Card class="p-6 sm:p-8 space-y-6 relative border-2 border-indigo-600 shadow-xl bg-white dark:bg-slate-900">
                    <div class="absolute -top-3.5 left-1/2 -translate-x-1/2 bg-indigo-600 text-white text-[10px] font-bold uppercase tracking-wider px-3 py-1">
                        MOST POPULAR
                    </div>

                    <div>
                        <h3 class="font-bold text-lg text-slate-900 dark:text-white">Growth Standard</h3>
                        <p class="text-xs text-slate-500 mt-1">For Primary & JHS combined institutions</p>
                        <div class="mt-4 flex items-baseline gap-1">
                            <span class="text-3xl font-black font-mono text-indigo-600 dark:text-indigo-400">GH₵650</span>
                            <span class="text-xs text-slate-400">/ month</span>
                        </div>
                    </div>

                    <ul class="space-y-3 text-xs text-slate-600 dark:text-slate-300">
                        <li class="flex items-center gap-2"><CheckCircle2 class="w-4 h-4 text-indigo-600 shrink-0" /> Up to 750 Students</li>
                        <li class="flex items-center gap-2"><CheckCircle2 class="w-4 h-4 text-indigo-600 shrink-0" /> Primary + JHS with BECE Scale</li>
                        <li class="flex items-center gap-2"><CheckCircle2 class="w-4 h-4 text-indigo-600 shrink-0" /> SBA Continuous Assessment</li>
                        <li class="flex items-center gap-2"><CheckCircle2 class="w-4 h-4 text-indigo-600 shrink-0" /> MTN MoMo Automated Tuition</li>
                        <li class="flex items-center gap-2"><CheckCircle2 class="w-4 h-4 text-indigo-600 shrink-0" /> Parent SMS Broadcasts</li>
                        <li class="flex items-center gap-2"><CheckCircle2 class="w-4 h-4 text-indigo-600 shrink-0" /> Custom School Watermarked Reports</li>
                    </ul>

                    <Link href="/register-school?plan=growth" class="block">
                        <Button variant="primary" size="md" class="w-full rounded-none font-bold shadow-md">
                            Start 1 Term Free Trial
                        </Button>
                    </Link>
                </Card>

                <!-- Enterprise Pro -->
                <Card class="p-6 sm:p-8 space-y-6 relative border-slate-200 dark:border-slate-800">
                    <div>
                        <h3 class="font-bold text-lg text-slate-900 dark:text-white">Enterprise Pro</h3>
                        <p class="text-xs text-slate-500 mt-1">For Senior High Schools, Boarding & Multi-Campus</p>
                        <div class="mt-4 flex items-baseline gap-1">
                            <span class="text-3xl font-black font-mono text-slate-900 dark:text-white">GH₵1,200</span>
                            <span class="text-xs text-slate-400">/ month</span>
                        </div>
                    </div>

                    <ul class="space-y-3 text-xs text-slate-600 dark:text-slate-300">
                        <li class="flex items-center gap-2"><CheckCircle2 class="w-4 h-4 text-emerald-500 shrink-0" /> Up to 3,000 Students</li>
                        <li class="flex items-center gap-2"><CheckCircle2 class="w-4 h-4 text-emerald-500 shrink-0" /> WASSCE 9-Point Scale & Programs</li>
                        <li class="flex items-center gap-2"><CheckCircle2 class="w-4 h-4 text-emerald-500 shrink-0" /> Boarding House & Bed Manager</li>
                        <li class="flex items-center gap-2"><CheckCircle2 class="w-4 h-4 text-emerald-500 shrink-0" /> Custom Subdomain & Whitelabel</li>
                        <li class="flex items-center gap-2"><CheckCircle2 class="w-4 h-4 text-emerald-500 shrink-0" /> Dedicated Account Manager</li>
                    </ul>

                    <Link href="/register-school?plan=enterprise" class="block">
                        <Button variant="outline" size="md" class="w-full rounded-none font-bold">
                            Start 1 Term Free Trial
                        </Button>
                    </Link>
                </Card>
            </div>
        </section>

        <!-- Footer -->
        <footer class="bg-slate-900 text-white py-12 px-4 sm:px-8 border-t border-slate-800 text-xs">
            <div class="max-w-7xl mx-auto flex flex-col sm:flex-row items-center justify-between gap-6">
                <div class="flex items-center gap-3">
                    <div class="w-8 h-8 rounded-none bg-indigo-600 flex items-center justify-center text-white font-bold">
                        <School class="w-4 h-4" />
                    </div>
                    <div>
                        <span class="font-bold text-sm text-white">CLIFF SCHOOLS</span>
                        <p class="text-[11px] text-slate-400">Enterprise Cloud School Management Platform for Ghana</p>
                    </div>
                </div>

                <div class="flex items-center gap-6 text-slate-400">
                    <Link href="/dashboard" class="hover:text-white">Demo Portal</Link>
                    <Link href="/saas/dashboard" class="hover:text-white">SaaS Panel</Link>
                    <Link href="/register-school" class="hover:text-white">Register School</Link>
                </div>

                <p class="text-slate-500 text-[11px]">
                    © 2026 CLIFF SCHOOLS. All rights reserved.
                </p>
            </div>
        </footer>
    </div>
</template>
