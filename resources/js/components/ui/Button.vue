<script setup lang="ts">
import { computed } from 'vue';
import { Loader2 } from 'lucide-vue-next';

interface Props {
    variant?: 'primary' | 'secondary' | 'outline' | 'ghost' | 'danger' | 'success' | 'soft';
    size?: 'xs' | 'sm' | 'md' | 'lg';
    type?: 'button' | 'submit' | 'reset';
    loading?: boolean;
    disabled?: boolean;
    block?: boolean;
}

const props = withDefaults(defineProps<Props>(), {
    variant: 'primary',
    size: 'md',
    type: 'button',
    loading: false,
    disabled: false,
    block: false,
});

const emit = defineEmits<{
    (e: 'click', event: MouseEvent): void;
}>();

const variantClasses = computed(() => {
    switch (props.variant) {
        case 'primary':
            return 'bg-indigo-600 text-white shadow-sm hover:bg-indigo-500 active:bg-indigo-700 focus-visible:ring-indigo-500';
        case 'secondary':
            return 'bg-slate-900 text-white shadow-sm hover:bg-slate-800 active:bg-black focus-visible:ring-slate-800 dark:bg-slate-100 dark:text-slate-900 dark:hover:bg-white';
        case 'outline':
            return 'border border-slate-300 bg-white text-slate-700 hover:bg-slate-50 active:bg-slate-100 focus-visible:ring-indigo-500 dark:border-slate-700 dark:bg-slate-800 dark:text-slate-200 dark:hover:bg-slate-700';
        case 'soft':
            return 'bg-indigo-50 text-indigo-700 hover:bg-indigo-100 active:bg-indigo-200 focus-visible:ring-indigo-500 dark:bg-indigo-950/50 dark:text-indigo-300 dark:hover:bg-indigo-900/50';
        case 'ghost':
            return 'text-slate-600 hover:bg-slate-100 hover:text-slate-900 active:bg-slate-200 focus-visible:ring-slate-400 dark:text-slate-300 dark:hover:bg-slate-800 dark:hover:text-white';
        case 'danger':
            return 'bg-rose-600 text-white shadow-sm hover:bg-rose-500 active:bg-rose-700 focus-visible:ring-rose-500';
        case 'success':
            return 'bg-emerald-600 text-white shadow-sm hover:bg-emerald-500 active:bg-emerald-700 focus-visible:ring-emerald-500';
        default:
            return 'bg-indigo-600 text-white hover:bg-indigo-500';
    }
});

const sizeClasses = computed(() => {
    switch (props.size) {
        case 'xs':
            return 'px-2.5 py-1.5 text-xs rounded-lg gap-1.5';
        case 'sm':
            return 'px-3 py-1.5 text-sm rounded-xl gap-1.5';
        case 'md':
            return 'px-4 py-2.5 text-sm rounded-xl gap-2 font-medium';
        case 'lg':
            return 'px-5 py-3 text-base rounded-2xl gap-2.5 font-semibold';
        default:
            return 'px-4 py-2 text-sm rounded-xl gap-2';
    }
});
</script>

<template>
    <button
        :type="type"
        :disabled="disabled || loading"
        :class="[
            'inline-flex items-center justify-center transition-all duration-150 ease-in-out cursor-pointer select-none font-medium focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-offset-2 disabled:opacity-50 disabled:cursor-not-allowed disabled:pointer-events-none',
            variantClasses,
            sizeClasses,
            block ? 'w-full' : '',
        ]"
        @click="emit('click', $event)"
    >
        <Loader2 v-if="loading" class="w-4 h-4 animate-spin shrink-0" />
        <slot name="prefix" v-else />
        <slot />
        <slot name="suffix" />
    </button>
</template>
