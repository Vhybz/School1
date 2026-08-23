<script setup lang="ts">
interface Props {
    height?: string;
    width?: string;
    rounded?: 'sm' | 'md' | 'lg' | 'xl' | '2xl' | 'full';
    count?: number;
}

withDefaults(defineProps<Props>(), {
    height: 'h-4',
    width: 'w-full',
    rounded: 'lg',
    count: 1,
});

const roundedClass = {
    sm: 'rounded-sm',
    md: 'rounded-md',
    lg: 'rounded-lg',
    xl: 'rounded-xl',
    '2xl': 'rounded-2xl',
    full: 'rounded-full',
};
</script>

<template>
    <div class="space-y-2 w-full">
        <div
            v-for="i in count"
            :key="i"
            :class="[
                'bg-slate-200 dark:bg-slate-800 animate-pulse overflow-hidden relative',
                height,
                width,
                roundedClass[rounded],
            ]"
        >
            <div class="absolute inset-0 -translate-x-full bg-gradient-to-r from-transparent via-white/20 to-transparent animate-shimmer" />
        </div>
    </div>
</template>
