<script setup lang="ts">
import { ref, onMounted, onUnmounted } from 'vue';

interface Props {
    align?: 'left' | 'right';
    width?: '48' | '56' | '64' | '72';
}

const props = withDefaults(defineProps<Props>(), {
    align: 'right',
    width: '56',
});

const open = ref(false);
const dropdownRef = ref<HTMLElement | null>(null);

const toggle = () => {
    open.value = !open.value;
};

const close = (e?: MouseEvent) => {
    if (dropdownRef.value && e && !dropdownRef.value.contains(e.target as Node)) {
        open.value = false;
    } else if (!e) {
        open.value = false;
    }
};

onMounted(() => {
    document.addEventListener('click', close);
});

onUnmounted(() => {
    document.removeEventListener('click', close);
});

const widthClass = {
    '48': 'w-48',
    '56': 'w-56',
    '64': 'w-64',
    '72': 'w-72',
}[props.width];

const alignmentClass = props.align === 'left' ? 'left-0 origin-top-left' : 'right-0 origin-top-right';
</script>

<template>
    <div ref="dropdownRef" class="relative inline-block text-left">
        <div @click="toggle">
            <slot name="trigger" :open="open" />
        </div>

        <Transition
            enter-active-class="transition duration-150 ease-out"
            enter-from-class="transform scale-95 opacity-0 -translate-y-1"
            enter-to-class="transform scale-100 opacity-100 translate-y-0"
            leave-active-class="transition duration-100 ease-in"
            leave-from-class="transform scale-100 opacity-100 translate-y-0"
            leave-to-class="transform scale-95 opacity-0 -translate-y-1"
        >
            <div
                v-if="open"
                :class="[
                    'absolute z-50 mt-2 rounded-2xl bg-white dark:bg-slate-900 shadow-xl border border-slate-200/80 dark:border-slate-800 p-1.5 focus:outline-none',
                    widthClass,
                    alignmentClass,
                ]"
                @click="open = false"
            >
                <slot name="content" />
            </div>
        </Transition>
    </div>
</template>
