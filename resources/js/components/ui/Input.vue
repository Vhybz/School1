<script setup lang="ts">
import { ref, computed } from 'vue';

interface Props {
    modelValue?: string | number | null;
    type?: 'text' | 'email' | 'tel' | 'number' | 'password' | 'date' | 'url';
    label?: string;
    placeholder?: string;
    error?: string;
    hint?: string;
    disabled?: boolean;
    required?: boolean;
    id?: string;
    maxlength?: number;
    minlength?: number;
    min?: number | string;
    max?: number | string;
    pattern?: string;
    inputmode?: 'text' | 'decimal' | 'numeric' | 'tel' | 'search' | 'email' | 'url';
    noWhitespace?: boolean;
    trim?: boolean;
    showCounter?: boolean;
    isName?: boolean;
}

const props = withDefaults(defineProps<Props>(), {
    modelValue: '',
    type: 'text',
    disabled: false,
    required: false,
    noWhitespace: false,
    trim: true,
    showCounter: false,
    isName: false,
});

const emit = defineEmits<{
    (e: 'update:modelValue', value: string | number): void;
    (e: 'blur', event: FocusEvent): void;
}>();

const inputId = computed(() => props.id || `input-${Math.random().toString(36).substring(2, 9)}`);

const sanitizeValue = (val: string): string => {
    let sanitized = val;

    // 1. Name-specific filtering: ONLY letters, spaces, hyphens, and apostrophes allowed
    if (props.isName) {
        // Strip any characters that are NOT unicode letters, spaces, hyphens, or apostrophes
        sanitized = sanitized.replace(/[^\p{L}\s\-']/gu, '');
        // Collapse multiple consecutive spaces
        sanitized = sanitized.replace(/\s{2,}/g, ' ');
    }

    // 2. Remove all whitespace if requested (e.g. for student IDs, passwords, codes)
    if (props.noWhitespace) {
        sanitized = sanitized.replace(/\s+/g, '');
    } else if (props.trim) {
        // Prevent leading whitespace or leading hyphens
        sanitized = sanitized.replace(/^[\s\-]+/, '');
    }

    // 3. Data type specific sanitization
    if (props.type === 'number') {
        // Allow only digits and optional single decimal point or minus
        sanitized = sanitized.replace(/[^0-9.-]/g, '');
    } else if (props.type === 'tel') {
        // Allow only telephone characters (+, digits, spaces, hyphens, parens)
        sanitized = sanitized.replace(/[^0-9+()\-\s]/g, '');
    }

    // 4. Length enforcement
    if (props.maxlength && sanitized.length > props.maxlength) {
        sanitized = sanitized.substring(0, props.maxlength);
    }

    return sanitized;
};

const handleInput = (event: Event) => {
    const target = event.target as HTMLInputElement;
    const clean = sanitizeValue(target.value);
    
    // Update input display if modified by sanitization
    if (target.value !== clean) {
        target.value = clean;
    }

    emit('update:modelValue', clean);
};

const handleBlur = (event: FocusEvent) => {
    const target = event.target as HTMLInputElement;
    let val = target.value;
    if (props.trim) {
        val = val.trim();
        target.value = val;
        emit('update:modelValue', val);
    }
    emit('blur', event);
};

const currentLength = computed(() => {
    if (props.modelValue === null || props.modelValue === undefined) return 0;
    return String(props.modelValue).length;
});
</script>

<template>
    <div class="w-full">
        <!-- Label & Counter Row -->
        <div v-if="label || (showCounter && maxlength)" class="flex items-center justify-between mb-1.5">
            <label
                v-if="label"
                :for="inputId"
                class="block text-xs font-semibold text-slate-700 dark:text-slate-200 uppercase tracking-wider"
            >
                {{ label }}
                <span v-if="required" class="text-rose-500 ml-0.5">*</span>
            </label>

            <span
                v-if="showCounter && maxlength"
                class="text-[10px] font-mono text-slate-400 dark:text-slate-500"
            >
                {{ currentLength }}/{{ maxlength }}
            </span>
        </div>

        <!-- Input Wrapper -->
        <div class="relative rounded-xl shadow-xs">
            <!-- Prefix Slot / Icon -->
            <div
                v-if="$slots.prefix"
                class="absolute inset-y-0 left-0 pl-3.5 flex items-center pointer-events-none text-slate-400"
            >
                <slot name="prefix" />
            </div>

            <input
                :id="inputId"
                :type="type"
                :value="modelValue"
                :placeholder="placeholder"
                :disabled="disabled"
                :required="required"
                :maxlength="maxlength"
                :minlength="minlength"
                :min="min"
                :max="max"
                :pattern="pattern"
                :inputmode="inputmode"
                :class="[
                    'block w-full text-sm rounded-xl transition-all duration-150 ease-in-out',
                    'border bg-white dark:bg-slate-900 text-slate-900 dark:text-white placeholder-slate-400 dark:placeholder-slate-500',
                    'focus:outline-none focus:ring-2 focus:ring-offset-0 disabled:bg-slate-50 dark:disabled:bg-slate-800 disabled:text-slate-400 disabled:cursor-not-allowed',
                    $slots.prefix ? 'pl-10' : 'pl-3.5',
                    $slots.suffix ? 'pr-10' : 'pr-3.5',
                    'py-2.5',
                    error
                        ? 'border-rose-300 focus:border-rose-500 focus:ring-rose-500/20 text-rose-900 dark:text-rose-200'
                        : 'border-slate-300 dark:border-slate-700 focus:border-indigo-500 focus:ring-indigo-500/20 hover:border-slate-400 dark:hover:border-slate-600',
                ]"
                @input="handleInput"
                @blur="handleBlur"
            />

            <!-- Suffix Slot / Icon -->
            <div
                v-if="$slots.suffix"
                class="absolute inset-y-0 right-0 pr-3.5 flex items-center pointer-events-none text-slate-400"
            >
                <slot name="suffix" />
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
