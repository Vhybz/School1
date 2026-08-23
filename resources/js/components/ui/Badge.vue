<script setup lang="ts">
import { computed } from 'vue';

interface Props {
    variant?: 'primary' | 'success' | 'warning' | 'danger' | 'purple' | 'cyan' | 'neutral' | 'outline';
    size?: 'sm' | 'md' | 'lg';
    dot?: boolean;
}

const props = withDefaults(defineProps<Props>(), {
    variant: 'primary',
    size: 'md',
    dot: false,
});

const variantClasses = computed(() => {
    switch (props.variant) {
        case 'primary':
            return 'bg-indigo-50 text-indigo-700 border-indigo-200/60 dark:bg-indigo-950/40 dark:text-indigo-300 dark:border-indigo-800';
        case 'success':
            return 'bg-emerald-50 text-emerald-700 border-emerald-200/60 dark:bg-emerald-950/40 dark:text-emerald-300 dark:border-emerald-800';
        case 'warning':
            return 'bg-amber-50 text-amber-700 border-amber-200/60 dark:bg-amber-950/40 dark:text-amber-300 dark:border-amber-800';
        case 'danger':
            return 'bg-rose-50 text-rose-700 border-rose-200/60 dark:bg-rose-950/40 dark:text-rose-300 dark:border-rose-800';
        case 'purple':
            return 'bg-purple-50 text-purple-700 border-purple-200/60 dark:bg-purple-950/40 dark:text-purple-300 dark:border-purple-800';
        case 'cyan':
            return 'bg-cyan-50 text-cyan-700 border-cyan-200/60 dark:bg-cyan-950/40 dark:text-cyan-300 dark:border-cyan-800';
        case 'neutral':
            return 'bg-slate-100 text-slate-700 border-slate-200 dark:bg-slate-800 dark:text-slate-300 dark:border-slate-700';
        case 'outline':
            return 'bg-transparent text-slate-600 border-slate-300 dark:text-slate-300 dark:border-slate-700';
        default:
            return 'bg-slate-100 text-slate-700 border-slate-200';
    }
});

const dotColor = computed(() => {
    switch (props.variant) {
        case 'primary': return 'bg-indigo-500';
        case 'success': return 'bg-emerald-500';
        case 'warning': return 'bg-amber-500';
        case 'danger': return 'bg-rose-500';
        case 'purple': return 'bg-purple-500';
        case 'cyan': return 'bg-cyan-500';
        default: return 'bg-slate-400';
    }
});

const sizeClasses = computed(() => {
    switch (props.size) {
        case 'sm': return 'px-2 py-0.5 text-[11px]';
        case 'md': return 'px-2.5 py-1 text-xs';
        case 'lg': return 'px-3 py-1.5 text-sm';
        default: return 'px-2.5 py-1 text-xs';
    }
});
</script>

<template>
    <span
        :class="[
            'inline-flex items-center gap-1.5 font-medium rounded-full border leading-none shrink-0',
            variantClasses,
            sizeClasses,
        ]"
    >
        <span v-if="dot" :class="['w-1.5 h-1.5 rounded-full shrink-0', dotColor]" />
        <slot />
    </span>
</template>
