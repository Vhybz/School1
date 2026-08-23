<script setup lang="ts">
import { computed } from 'vue';

interface OptionItem {
    value: string | number;
    label: string;
    disabled?: boolean;
}

interface Props {
    modelValue?: string | number | null;
    options: (OptionItem | string | number)[];
    label?: string;
    placeholder?: string;
    error?: string;
    hint?: string;
    disabled?: boolean;
    required?: boolean;
    id?: string;
}

const props = withDefaults(defineProps<Props>(), {
    modelValue: '',
    disabled: false,
    required: false,
});

const emit = defineEmits<{
    (e: 'update:modelValue', value: string | number): void;
}>();

const selectId = computed(() => props.id || `select-${Math.random().toString(36).substring(2, 9)}`);

const formattedOptions = computed(() => {
    return props.options.map((opt) => {
        if (typeof opt === 'object' && opt !== null) {
            return opt as OptionItem;
        }
        return {
            value: opt,
            label: String(opt),
        };
    });
});

const handleChange = (event: Event) => {
    const target = event.target as HTMLSelectElement;
    emit('update:modelValue', target.value);
};
</script>

<template>
    <div class="w-full">
        <!-- Label -->
        <label
            v-if="label"
            :for="selectId"
            class="block text-xs font-semibold text-slate-700 dark:text-slate-200 mb-1.5 uppercase tracking-wider"
        >
            {{ label }}
            <span v-if="required" class="text-rose-500 ml-0.5">*</span>
        </label>

        <!-- Select Field -->
        <div class="relative rounded-xl shadow-xs">
            <select
                :id="selectId"
                :value="modelValue"
                :disabled="disabled"
                :required="required"
                :class="[
                    'block w-full text-sm rounded-xl transition-all duration-150 ease-in-out appearance-none',
                    'border bg-white dark:bg-slate-900 text-slate-900 dark:text-white',
                    'focus:outline-none focus:ring-2 focus:ring-offset-0 disabled:bg-slate-50 disabled:text-slate-400 disabled:cursor-not-allowed',
                    'pl-3.5 pr-10 py-2.5',
                    error
                        ? 'border-rose-300 focus:border-rose-500 focus:ring-rose-500/20 text-rose-900'
                        : 'border-slate-300 dark:border-slate-700 focus:border-indigo-500 focus:ring-indigo-500/20 hover:border-slate-400 dark:hover:border-slate-600',
                ]"
                @change="handleChange"
            >
                <option v-if="placeholder" value="" disabled selected>
                    {{ placeholder }}
                </option>
                <option
                    v-for="opt in formattedOptions"
                    :key="opt.value"
                    :value="opt.value"
                    :disabled="opt.disabled"
                >
                    {{ opt.label }}
                </option>
            </select>

            <!-- Custom Dropdown Arrow -->
            <div class="absolute inset-y-0 right-0 pr-3.5 flex items-center pointer-events-none text-slate-400">
                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7" />
                </svg>
            </div>
        </div>

        <!-- Validation Error Message -->
        <p v-if="error" class="mt-1.5 text-xs text-rose-500 font-medium">
            {{ error }}
        </p>

        <!-- Hint Text -->
        <p v-else-if="hint" class="mt-1.5 text-xs text-slate-500 dark:text-slate-400">
            {{ hint }}
        </p>
    </div>
</template>
