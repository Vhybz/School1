<script setup lang="ts">
interface Props {
    title?: string;
    subtitle?: string;
    hoverable?: boolean;
    compact?: boolean;
    bordered?: boolean;
}

withDefaults(defineProps<Props>(), {
    hoverable: false,
    compact: false,
    bordered: true,
});
</script>

<template>
    <div
        :class="[
            'bg-white dark:bg-slate-900 rounded-none transition-all duration-200',
            bordered ? 'border border-slate-200/80 dark:border-slate-800 shadow-sm shadow-slate-100/50 dark:shadow-none' : '',
            hoverable ? 'hover:border-slate-300 dark:hover:border-slate-700 hover:shadow-md' : '',
        ]"
    >
        <!-- Header -->
        <div
            v-if="title || $slots.header || $slots.actions"
            :class="[
                'flex items-center justify-between border-b border-slate-100 dark:border-slate-800/80',
                compact ? 'px-4 py-3' : 'px-6 py-4',
            ]"
        >
            <slot name="header">
                <div>
                    <h3 class="text-base font-semibold text-slate-900 dark:text-white tracking-tight">
                        {{ title }}
                    </h3>
                    <p v-if="subtitle" class="text-xs text-slate-500 dark:text-slate-400 mt-0.5">
                        {{ subtitle }}
                    </p>
                </div>
            </slot>

            <div v-if="$slots.actions" class="flex items-center gap-2">
                <slot name="actions" />
            </div>
        </div>

        <!-- Body Content -->
        <div :class="[compact ? 'p-4' : 'p-6']">
            <slot />
        </div>

        <!-- Footer -->
        <div
            v-if="$slots.footer"
            :class="[
                'bg-slate-50/70 dark:bg-slate-800/40 rounded-none border-t border-slate-100 dark:border-slate-800/80',
                compact ? 'px-4 py-2.5' : 'px-6 py-3.5',
            ]"
        >
            <slot name="footer" />
        </div>
    </div>
</template>
