<script setup lang="ts">
import { ref, computed } from 'vue';
import { Head, router, usePage } from '@inertiajs/vue3';
import AppLayout from '@/layouts/AppLayout.vue';
import Card from '@/components/ui/Card.vue';
import Badge from '@/components/ui/Badge.vue';
import Button from '@/components/ui/Button.vue';
import Input from '@/components/ui/Input.vue';
import Modal from '@/components/ui/Modal.vue';
import Select from '@/components/ui/Select.vue';
import {
    Bell,
    Plus,
    Pin,
    Calendar,
    User,
    Sparkles,
    Heart,
    MessageSquare,
    Share2,
    Send,
    Award,
    BookOpen,
    Trophy,
    Flame,
    CheckCircle2,
    Clock,
    Search,
    SlidersHorizontal,
    Tag,
    Camera,
    Image,
    Sparkle,
    Video,
    Film,
    Play,
    ShieldAlert,
    Lock,
} from 'lucide-vue-next';

interface CommentItem {
    id: number;
    user_name: string;
    role: string;
    avatar_url: string;
    text: string;
    created_at: string;
}

interface PostItem {
    id: number;
    title: string;
    content: string;
    category: 'announcement' | 'achievement' | 'homework' | 'sports' | 'moment' | 'general';
    audience: string;
    level: string;
    is_pinned: boolean;
    likes_count: number;
    comments: CommentItem[];
    image_url: string | null;
    video_url: string | null;
    date: string;
    author: {
        name: string;
        role: string;
        avatar_url: string;
    };
}

interface Props {
    announcements: PostItem[];
    schoolLevels: any[];
}

const props = defineProps<Props>();

const activeCategory = ref<string>('ALL');
const searchQuery = ref('');
const isCreateModalOpen = ref(false);
const expandedComments = ref<Record<number, boolean>>({});
const newCommentTexts = ref<Record<number, string>>({});
const likedPosts = ref<Record<number, boolean>>({});

// Active user from session/persona
const page = usePage();
const activePersonaName = ref('Dr. Michael Sterling');
const activePersonaRole = ref('Headmaster');
const activePersonaAvatar = ref('https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150&auto=format&fit=crop&q=80');

// Read active persona from local storage if set
if (typeof window !== 'undefined') {
    const savedRole = localStorage.getItem('active_test_role');
    if (savedRole === 'teacher') {
        activePersonaName.value = 'Emmanuel Osei';
        activePersonaRole.value = 'Senior Science Master';
        activePersonaAvatar.value = 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150&auto=format&fit=crop&q=80';
    } else if (savedRole === 'parent') {
        activePersonaName.value = 'David Annan';
        activePersonaRole.value = 'Parent (JHS 3)';
        activePersonaAvatar.value = 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=150&auto=format&fit=crop&q=80';
    } else if (savedRole === 'student') {
        activePersonaName.value = 'Kofi Annan Jr.';
        activePersonaRole.value = 'Student (JHS 3-A)';
        activePersonaAvatar.value = 'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=150&auto=format&fit=crop&q=80';
    }
}

const isAdminUser = computed(() => {
    const roleLower = (activePersonaRole.value || '').toLowerCase();
    return (
        roleLower.includes('headmaster') ||
        roleLower.includes('admin') ||
        roleLower.includes('principal') ||
        roleLower.includes('super')
    );
});

const newPost = ref({
    title: '',
    content: '',
    category: 'announcement',
    audience_type: 'ALL',
    image_url: '',
    video_url: '',
    is_pinned: false,
});

const mediaTypeTab = ref<'photo' | 'video'>('photo');

const photoPresets = [
    { label: '🔬 Science Lab Workshop', url: 'https://images.unsplash.com/photo-1577896851231-70ef18881754?w=900&auto=format&fit=crop&q=80' },
    { label: '🎭 Cultural Heritage Day', url: 'https://images.unsplash.com/photo-1511632765486-a01980e01a18?w=900&auto=format&fit=crop&q=80' },
    { label: '🏆 Prize Giving Gala', url: 'https://images.unsplash.com/photo-1523240795612-9a054b0db644?w=900&auto=format&fit=crop&q=80' },
    { label: '⚽ Sports & Athletics', url: 'https://images.unsplash.com/photo-1526676037777-05a232554f77?w=900&auto=format&fit=crop&q=80' },
    { label: '📚 Reading Club & Library', url: 'https://images.unsplash.com/photo-1521587760476-6c12a4b040da?w=900&auto=format&fit=crop&q=80' },
];

const videoPresets = [
    {
        label: '🔬 Smart Solar Irrigation Demo (45s)',
        video: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
        poster: 'https://images.unsplash.com/photo-1581092160607-ee22621dd758?w=900&auto=format&fit=crop&q=80',
    },
    {
        label: '🎶 Youth Choir Anthem (1m)',
        video: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyBlazes.mp4',
        poster: 'https://images.unsplash.com/photo-1516450360452-9312f5e86fc7?w=900&auto=format&fit=crop&q=80',
    },
    {
        label: '🏃 100m Inter-House Sprint (30s)',
        video: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4',
        poster: 'https://images.unsplash.com/photo-1526676037777-05a232554f77?w=900&auto=format&fit=crop&q=80',
    },
];

const toastMessage = ref('');
const showToast = ref(false);

const triggerToast = (msg: string) => {
    toastMessage.value = msg;
    showToast.value = true;
    setTimeout(() => (showToast.value = false), 3500);
};

const handleCreatePost = () => {
    if (newPost.value.video_url && !isAdminUser.value) {
        triggerToast('Only school administrators are authorized to post video clips.');
        return;
    }

    router.post('/announcements', {
        ...newPost.value,
        author_name: activePersonaName.value,
        author_role: activePersonaRole.value,
        author_avatar: activePersonaAvatar.value,
    }, {
        onSuccess: () => {
            isCreateModalOpen.value = false;
            triggerToast('Post & Media published to Mmeredane Estate feed!');
            newPost.value = {
                title: '',
                content: '',
                category: 'announcement',
                audience_type: 'ALL',
                image_url: '',
                video_url: '',
                is_pinned: false,
            };
        },
        onError: (errors) => {
            if (errors.video_url) {
                triggerToast(errors.video_url);
            }
        },
    });
};

const toggleLike = (post: PostItem) => {
    likedPosts.value[post.id] = !likedPosts.value[post.id];
    if (likedPosts.value[post.id]) {
        post.likes_count++;
    } else {
        post.likes_count--;
    }
    router.post(`/announcements/${post.id}/like`, {}, { preserveScroll: true });
};

const toggleComments = (postId: number) => {
    expandedComments.value[postId] = !expandedComments.value[postId];
};

const submitComment = (postId: number) => {
    const text = newCommentTexts.value[postId]?.trim();
    if (!text) return;

    router.post(`/announcements/${postId}/comment`, {
        text,
        user_name: activePersonaName.value,
        role: activePersonaRole.value,
        avatar_url: activePersonaAvatar.value,
    }, {
        preserveScroll: true,
        onSuccess: () => {
            newCommentTexts.value[postId] = '';
            expandedComments.value[postId] = true;
            triggerToast('Comment added!');
        },
    });
};

const categoryBadgeConfig = (cat: string, isVideo = false) => {
    if (isVideo) {
        return { label: '🎥 Video Reel', variant: 'purple' as const, bg: 'bg-purple-50 text-purple-700 dark:bg-purple-950/60 dark:text-purple-300' };
    }
    switch (cat) {
        case 'moment':
            return { label: '📸 Special Moment', variant: 'purple' as const, bg: 'bg-rose-50 text-rose-700 dark:bg-rose-950/60 dark:text-rose-300' };
        case 'achievement':
            return { label: '🏆 Achievement', variant: 'success' as const, bg: 'bg-emerald-50 text-emerald-700 dark:bg-emerald-950/60 dark:text-emerald-300' };
        case 'homework':
            return { label: '📚 Class / Homework', variant: 'warning' as const, bg: 'bg-amber-50 text-amber-700 dark:bg-amber-950/60 dark:text-amber-300' };
        case 'sports':
            return { label: '⚽ Sports & Gala', variant: 'purple' as const, bg: 'bg-purple-50 text-purple-700 dark:bg-purple-950/60 dark:text-purple-300' };
        case 'general':
            return { label: '💡 Discussion', variant: 'slate' as const, bg: 'bg-slate-100 text-slate-700 dark:bg-slate-800 dark:text-slate-300' };
        default:
            return { label: '📢 Official Notice', variant: 'primary' as const, bg: 'bg-indigo-50 text-indigo-700 dark:bg-indigo-950/60 dark:text-indigo-300' };
    }
};

const filteredPosts = computed(() => {
    return props.announcements.filter((p) => {
        let matchesCategory = true;
        if (activeCategory.value === 'videos') {
            matchesCategory = Boolean(p.video_url);
        } else if (activeCategory.value !== 'ALL') {
            matchesCategory = p.category === activeCategory.value;
        }

        const matchesSearch =
            p.title.toLowerCase().includes(searchQuery.value.toLowerCase()) ||
            p.content.toLowerCase().includes(searchQuery.value.toLowerCase()) ||
            p.author.name.toLowerCase().includes(searchQuery.value.toLowerCase());
        return matchesCategory && matchesSearch;
    });
});
</script>

<template>
    <AppLayout title="Community Feed, Photos & Video Reels">
        <Head title="Community Feed & Video Reels - Mmeredane Estate JHS & Primary" />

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
                        <span class="inline-flex items-center px-2.5 py-0.5 text-xs font-semibold bg-indigo-100 text-indigo-800 dark:bg-indigo-950/60 dark:text-indigo-300 border border-indigo-200 dark:border-indigo-800">
                            Mmeredane Estate Community
                        </span>
                        <span class="text-xs text-slate-400 font-mono">CAMPUS FEED, REELS & NOTICES</span>
                    </div>
                    <h1 class="text-2xl sm:text-3xl font-bold tracking-tight text-slate-900 dark:text-white font-display">
                        School Posts, Photos & Short Videos
                    </h1>
                    <p class="text-xs sm:text-sm text-slate-500 dark:text-slate-400 mt-0.5">
                        Where teachers and staff share photos of school moments, and administrators upload verified short video clips.
                    </p>
                </div>

                <div class="flex flex-wrap items-center gap-2.5 shrink-0">
                    <!-- Upload Video (Admin Only) -->
                    <Button
                        v-if="isAdminUser"
                        variant="outline"
                        size="sm"
                        class="rounded-none shadow-xs border-purple-200 text-purple-700 dark:text-purple-300"
                        @click="() => { newPost.category = 'moment'; mediaTypeTab = 'video'; isCreateModalOpen = true; }"
                    >
                        <template #prefix><Video class="w-4 h-4 text-purple-600" /></template>
                        Upload Video (Admin)
                    </Button>
                    <span v-else class="text-[11px] font-mono text-slate-400 flex items-center gap-1 bg-slate-100 dark:bg-slate-800 px-2.5 py-1.5 border border-slate-200 dark:border-slate-700">
                        <Lock class="w-3 h-3 text-slate-400" />
                        Videos: Admins Only
                    </span>

                    <Button
                        variant="outline"
                        size="sm"
                        class="rounded-none shadow-xs border-rose-200 text-rose-700 dark:text-rose-300"
                        @click="() => { newPost.category = 'moment'; mediaTypeTab = 'photo'; isCreateModalOpen = true; }"
                    >
                        <template #prefix><Camera class="w-4 h-4 text-rose-500" /></template>
                        Share Photo Moment
                    </Button>
                    <Button variant="primary" size="sm" class="rounded-none shadow-xs" @click="isCreateModalOpen = true">
                        <template #prefix><Plus class="w-4 h-4" /></template>
                        Create Post
                    </Button>
                </div>
            </div>

            <!-- Quick Post Creator Box -->
            <Card class="p-4 sm:p-5 shadow-xs border border-slate-200 dark:border-slate-800">
                <div class="flex items-start gap-3">
                    <img
                        :src="activePersonaAvatar"
                        :alt="activePersonaName"
                        class="w-10 h-10 rounded-none object-cover ring-1 ring-slate-200 dark:ring-slate-700 shrink-0"
                    />
                    <div class="flex-1 space-y-3">
                        <input
                            v-model="newPost.title"
                            type="text"
                            placeholder="Share a photo moment, lab experiment, cultural day celebration, or memo..."
                            class="w-full px-3.5 py-2.5 text-xs sm:text-sm rounded-none border border-slate-200 dark:border-slate-700 bg-slate-50/50 dark:bg-slate-900 text-slate-900 dark:text-white focus:outline-none focus:ring-1 focus:ring-indigo-500 font-medium"
                            @focus="isCreateModalOpen = true"
                        />
                        <div class="flex flex-wrap items-center justify-between gap-2 pt-1">
                            <div class="flex items-center gap-2 text-xs text-slate-500">
                                <span class="font-semibold text-slate-700 dark:text-slate-300">Posting as:</span>
                                <Badge variant="primary" size="sm">{{ activePersonaName }} ({{ activePersonaRole }})</Badge>
                            </div>
                            <div class="flex items-center gap-2">
                                <button
                                    v-if="isAdminUser"
                                    type="button"
                                    class="inline-flex items-center gap-1.5 px-2.5 py-1 text-xs font-semibold text-purple-600 bg-purple-50 dark:bg-purple-950/40 hover:bg-purple-100 transition-colors"
                                    @click="() => { newPost.category = 'moment'; mediaTypeTab = 'video'; isCreateModalOpen = true; }"
                                >
                                    <Video class="w-3.5 h-3.5" />
                                    Add Video (Admin)
                                </button>
                                <button
                                    type="button"
                                    class="inline-flex items-center gap-1.5 px-2.5 py-1 text-xs font-semibold text-rose-600 bg-rose-50 dark:bg-rose-950/40 hover:bg-rose-100 transition-colors"
                                    @click="() => { newPost.category = 'moment'; mediaTypeTab = 'photo'; isCreateModalOpen = true; }"
                                >
                                    <Camera class="w-3.5 h-3.5" />
                                    Add Photo
                                </button>
                                <Button variant="outline" size="xs" class="rounded-none font-bold" @click="isCreateModalOpen = true">
                                    <template #prefix><Plus class="w-3.5 h-3.5" /></template>
                                    Full Post
                                </Button>
                            </div>
                        </div>
                    </div>
                </div>
            </Card>

            <!-- Category Filter Pills & Search -->
            <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-3">
                <!-- Category Tabs -->
                <div class="flex flex-wrap items-center gap-1.5 bg-slate-100 dark:bg-slate-900 p-1 border border-slate-200/80 dark:border-slate-800 rounded-none">
                    <button
                        v-for="cat in [
                            { id: 'ALL', label: 'All Updates' },
                            { id: 'videos', label: '🎥 Short Video Clips' },
                            { id: 'moment', label: '📸 Special Moments' },
                            { id: 'announcement', label: '📢 Notices' },
                            { id: 'achievement', label: '🏆 Achievements' },
                            { id: 'homework', label: '📚 Class Tasks' },
                            { id: 'sports', label: '⚽ Sports' },
                        ]"
                        :key="cat.id"
                        type="button"
                        :class="[
                            'px-3 py-1.5 text-xs font-bold transition-all cursor-pointer rounded-none flex items-center gap-1',
                            activeCategory === cat.id
                                ? 'bg-white dark:bg-slate-800 text-indigo-600 dark:text-indigo-400 shadow-xs'
                                : 'text-slate-500 hover:text-slate-900 dark:hover:text-white',
                        ]"
                        @click="activeCategory = cat.id"
                    >
                        {{ cat.label }}
                    </button>
                </div>

                <!-- Search Input -->
                <div class="relative max-w-xs w-full">
                    <Search class="w-4 h-4 text-slate-400 absolute left-3 top-1/2 -translate-y-1/2" />
                    <input
                        v-model="searchQuery"
                        type="text"
                        placeholder="Search posts, videos, authors..."
                        class="w-full pl-9 pr-4 py-1.5 text-xs rounded-none border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 text-slate-800 dark:text-slate-100 focus:outline-none focus:ring-1 focus:ring-indigo-500"
                    />
                </div>
            </div>

            <!-- Two-Column Layout: Main Feed & Sidebar Spotlight -->
            <div class="grid grid-cols-1 lg:grid-cols-3 gap-6 items-start">
                <!-- Main Feed (2 Columns) -->
                <div class="lg:col-span-2 space-y-5">
                    <div v-if="filteredPosts.length === 0" class="p-12 text-center bg-white dark:bg-slate-900 border border-slate-200 dark:border-slate-800">
                        <Film class="w-8 h-8 text-slate-400 mx-auto mb-2" />
                        <h4 class="font-bold text-sm text-slate-900 dark:text-white">No posts or videos found</h4>
                        <p class="text-xs text-slate-500 mt-1">Be the first to share a video reel or special moment in this category.</p>
                    </div>

                    <!-- Post Card -->
                    <Card
                        v-for="post in filteredPosts"
                        :key="post.id"
                        :class="[
                            'p-5 sm:p-6 space-y-4 relative border transition-all',
                            post.is_pinned
                                ? 'border-l-4 !border-l-indigo-600 bg-indigo-50/15 dark:bg-indigo-950/20 shadow-xs'
                                : 'border-slate-200 dark:border-slate-800',
                        ]"
                    >
                        <!-- Author & Meta Top Bar -->
                        <div class="flex items-start justify-between gap-3">
                            <div class="flex items-center gap-3">
                                <img
                                    :src="post.author.avatar_url"
                                    :alt="post.author.name"
                                    class="w-10 h-10 rounded-none object-cover ring-1 ring-slate-200 dark:ring-slate-700"
                                />
                                <div>
                                    <div class="flex items-center gap-2">
                                        <h3 class="text-sm font-bold text-slate-900 dark:text-white">
                                            {{ post.author.name }}
                                        </h3>
                                        <Badge :variant="post.author.role === 'super_admin' ? 'purple' : post.author.role === 'teacher' ? 'success' : 'primary'" size="xs">
                                            {{ post.author.role.replace('_', ' ').toUpperCase() }}
                                        </Badge>
                                    </div>
                                    <div class="flex items-center gap-2 text-[11px] text-slate-400 font-mono mt-0.5">
                                        <Clock class="w-3 h-3" />
                                        <span>{{ post.date }}</span>
                                    </div>
                                </div>
                            </div>

                            <div class="flex items-center gap-2">
                                <Badge v-if="post.is_pinned" variant="primary" size="sm">
                                    <Pin class="w-3 h-3 mr-1 inline" /> PINNED
                                </Badge>
                                <span :class="['px-2 py-0.5 text-[10px] font-bold uppercase tracking-wider', categoryBadgeConfig(post.category, Boolean(post.video_url)).bg]">
                                    {{ categoryBadgeConfig(post.category, Boolean(post.video_url)).label }}
                                </span>
                            </div>
                        </div>

                        <!-- Post Title & Content -->
                        <div class="space-y-2">
                            <h4 class="text-base sm:text-lg font-bold text-slate-900 dark:text-white font-display leading-snug">
                                {{ post.title }}
                            </h4>
                            <p class="text-xs sm:text-sm text-slate-700 dark:text-slate-300 leading-relaxed whitespace-pre-line">
                                {{ post.content }}
                            </p>
                        </div>

                        <!-- Short Video Player Attachment -->
                        <div v-if="post.video_url" class="relative group overflow-hidden border border-slate-900 bg-black rounded-none">
                            <video
                                :src="post.video_url"
                                :poster="post.image_url || undefined"
                                controls
                                playsinline
                                preload="metadata"
                                class="w-full max-h-[440px] object-contain bg-black"
                            >
                                Your browser does not support HTML5 video streaming.
                            </video>
                            <div class="absolute top-3 left-3 flex items-center gap-1.5 px-2.5 py-1 bg-purple-900/90 backdrop-blur-xs text-white text-[11px] font-bold pointer-events-none">
                                <Video class="w-3.5 h-3.5 text-purple-300" />
                                <span>Campus Video Clip</span>
                            </div>
                        </div>

                        <!-- Photo Attachment / Special Moment Image (If not video) -->
                        <div v-else-if="post.image_url" class="relative group overflow-hidden border border-slate-200 dark:border-slate-800 bg-slate-950">
                            <img
                                :src="post.image_url"
                                :alt="post.title"
                                class="w-full max-h-[380px] sm:max-h-[460px] object-cover transition-transform duration-300 group-hover:scale-[1.02]"
                            />
                            <div class="absolute bottom-3 left-3 flex items-center gap-1.5 px-2.5 py-1 bg-slate-900/85 backdrop-blur-xs text-white text-[11px] font-bold">
                                <Camera class="w-3.5 h-3.5 text-rose-400" />
                                <span>Campus Special Moment</span>
                            </div>
                        </div>

                        <!-- Target Audience Chip -->
                        <div class="flex items-center gap-2 text-xs pt-1">
                            <span class="text-[11px] text-slate-400 font-mono">Visible to:</span>
                            <Badge variant="slate" size="xs">Target: {{ post.audience }}</Badge>
                        </div>

                        <!-- Post Interaction Bar (Likes & Comments) -->
                        <div class="pt-3 border-t border-slate-100 dark:border-slate-800 flex items-center justify-between text-xs">
                            <div class="flex items-center gap-4">
                                <!-- Like Button -->
                                <button
                                    type="button"
                                    :class="[
                                        'flex items-center gap-1.5 font-bold transition-colors cursor-pointer py-1 px-2.5 rounded-none',
                                        likedPosts[post.id]
                                            ? 'text-rose-600 bg-rose-50 dark:bg-rose-950/40'
                                            : 'text-slate-500 hover:text-rose-600 hover:bg-slate-50 dark:hover:bg-slate-800',
                                    ]"
                                    @click="toggleLike(post)"
                                >
                                    <Heart :class="['w-4 h-4', likedPosts[post.id] ? 'fill-current' : '']" />
                                    <span>{{ post.likes_count }} Likes</span>
                                </button>

                                <!-- Comment Trigger -->
                                <button
                                    type="button"
                                    class="flex items-center gap-1.5 font-bold text-slate-500 hover:text-indigo-600 hover:bg-slate-50 dark:hover:bg-slate-800 transition-colors cursor-pointer py-1 px-2.5 rounded-none"
                                    @click="toggleComments(post.id)"
                                >
                                    <MessageSquare class="w-4 h-4" />
                                    <span>{{ (post.comments || []).length }} Comments</span>
                                </button>
                            </div>

                            <button
                                type="button"
                                class="text-slate-400 hover:text-slate-600 dark:hover:text-slate-200 flex items-center gap-1 font-semibold text-[11px]"
                                @click="triggerToast('Post link copied to clipboard!')"
                            >
                                <Share2 class="w-3.5 h-3.5" />
                                Share
                            </button>
                        </div>

                        <!-- Comment Thread Accordion Section -->
                        <div v-if="expandedComments[post.id] || (post.comments && post.comments.length > 0)" class="pt-3 border-t border-slate-100 dark:border-slate-800 space-y-3">
                            <!-- Comment List -->
                            <div v-if="post.comments && post.comments.length > 0" class="space-y-2.5">
                                <div
                                    v-for="comment in post.comments"
                                    :key="comment.id"
                                    class="p-3 bg-slate-50 dark:bg-slate-900 border border-slate-100 dark:border-slate-800 text-xs space-y-1"
                                >
                                    <div class="flex items-center justify-between">
                                        <div class="flex items-center gap-2">
                                            <img
                                                :src="comment.avatar_url"
                                                :alt="comment.user_name"
                                                class="w-5 h-5 rounded-none object-cover"
                                            />
                                            <span class="font-bold text-slate-900 dark:text-white">{{ comment.user_name }}</span>
                                            <span class="text-[10px] text-slate-400 font-mono">({{ comment.role }})</span>
                                        </div>
                                        <span class="text-[10px] text-slate-400 font-mono">{{ comment.created_at }}</span>
                                    </div>
                                    <p class="text-slate-700 dark:text-slate-300 pl-7">{{ comment.text }}</p>
                                </div>
                            </div>

                            <!-- Comment Input -->
                            <div class="flex items-center gap-2 pt-1">
                                <img
                                    :src="activePersonaAvatar"
                                    :alt="activePersonaName"
                                    class="w-7 h-7 rounded-none object-cover ring-1 ring-slate-200 dark:ring-slate-700 shrink-0"
                                />
                                <input
                                    v-model="newCommentTexts[post.id]"
                                    type="text"
                                    placeholder="Write a response as this user..."
                                    class="w-full px-3 py-1.5 text-xs rounded-none border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 text-slate-900 dark:text-white focus:outline-none focus:ring-1 focus:ring-indigo-500"
                                    @keyup.enter="submitComment(post.id)"
                                />
                                <Button variant="primary" size="xs" class="rounded-none shrink-0" @click="submitComment(post.id)">
                                    <template #prefix><Send class="w-3 h-3" /></template>
                                    Send
                                </Button>
                            </div>
                        </div>
                    </Card>
                </div>

                <!-- Right Sidebar Spotlight Widgets (1 Column) -->
                <div class="space-y-5">
                    <!-- Featured Video Clips Spotlight -->
                    <Card class="p-5 space-y-3.5 border-t-4 !border-t-purple-600">
                        <div class="flex items-center justify-between pb-2 border-b border-slate-100 dark:border-slate-800">
                            <div class="flex items-center gap-2">
                                <Video class="w-4 h-4 text-purple-600" />
                                <h3 class="font-bold text-xs uppercase tracking-wider text-slate-900 dark:text-white">
                                    Campus Short Clips
                                </h3>
                            </div>
                            <Badge variant="purple" size="xs">Live Video</Badge>
                        </div>

                        <p class="text-xs text-slate-500">
                            Verified short videos authorized by school administration (experiments, robotics & choir).
                        </p>

                        <div class="space-y-2.5">
                            <div
                                v-for="(vid, vIdx) in videoPresets"
                                :key="vIdx"
                                class="p-2.5 bg-purple-50/50 dark:bg-purple-950/30 border border-purple-100 dark:border-purple-900 flex items-center justify-between gap-3 cursor-pointer hover:border-purple-500 transition-colors"
                                @click="activeCategory = 'videos'"
                            >
                                <div class="flex items-center gap-2.5 min-w-0">
                                    <div class="w-8 h-8 bg-purple-600 text-white flex items-center justify-center shrink-0 shadow-xs">
                                        <Play class="w-4 h-4 fill-current" />
                                    </div>
                                    <span class="text-xs font-bold text-slate-800 dark:text-slate-200 truncate">{{ vid.label }}</span>
                                </div>
                                <span class="text-[10px] text-purple-600 font-mono font-bold shrink-0">WATCH</span>
                            </div>
                        </div>
                    </Card>

                    <!-- Photo Gallery Snapshot Widget -->
                    <Card class="p-5 space-y-3.5">
                        <div class="flex items-center justify-between pb-2 border-b border-slate-100 dark:border-slate-800">
                            <div class="flex items-center gap-2">
                                <Camera class="w-4 h-4 text-rose-500" />
                                <h3 class="font-bold text-xs uppercase tracking-wider text-slate-900 dark:text-white">
                                    Campus Photo Album
                                </h3>
                            </div>
                            <span class="text-[10px] font-mono text-indigo-600 dark:text-indigo-400 font-bold">2026 ALBUM</span>
                        </div>

                        <div class="grid grid-cols-2 gap-2">
                            <div
                                v-for="(photo, pIdx) in photoPresets.slice(0, 4)"
                                :key="pIdx"
                                class="relative group aspect-square overflow-hidden cursor-pointer bg-slate-900 border border-slate-200 dark:border-slate-800"
                                @click="activeCategory = 'moment'"
                            >
                                <img
                                    :src="photo.url"
                                    :alt="photo.label"
                                    class="w-full h-full object-cover transition-transform duration-300 group-hover:scale-110 opacity-90 group-hover:opacity-100"
                                />
                                <div class="absolute inset-0 bg-gradient-to-t from-black/80 via-transparent to-transparent flex items-end p-2">
                                    <span class="text-[10px] font-bold text-white leading-tight truncate">{{ photo.label }}</span>
                                </div>
                            </div>
                        </div>

                        <Button
                            variant="outline"
                            size="xs"
                            class="w-full rounded-none font-bold"
                            @click="activeCategory = 'moment'"
                        >
                            View All Photo Moments
                        </Button>
                    </Card>

                    <!-- Pinned Memos & Bulletin Box -->
                    <Card class="p-5 space-y-4">
                        <div class="flex items-center gap-2 pb-2 border-b border-slate-100 dark:border-slate-800">
                            <Pin class="w-4 h-4 text-indigo-600" />
                            <h3 class="font-bold text-xs uppercase tracking-wider text-slate-900 dark:text-white">
                                Critical Campus Notices
                            </h3>
                        </div>

                        <ul class="space-y-3 text-xs">
                            <li class="space-y-1">
                                <span class="font-bold text-slate-900 dark:text-white block hover:text-indigo-600 cursor-pointer">
                                    Term 2 Mid-Term PTA General Meeting
                                </span>
                                <p class="text-[11px] text-slate-500">Saturday, March 14 • 9:00 AM in Main Hall</p>
                            </li>
                            <li class="space-y-1 pt-2 border-t border-slate-100 dark:border-slate-800">
                                <span class="font-bold text-slate-900 dark:text-white block hover:text-indigo-600 cursor-pointer">
                                    BECE Registration Bio-Data Endorsement
                                </span>
                                <p class="text-[11px] text-slate-500">Deadline: March 15 for all JHS 3 candidates</p>
                            </li>
                        </ul>
                    </Card>

                    <!-- Inter-House Championship Standings -->
                    <Card class="p-5 space-y-4">
                        <div class="flex items-center justify-between pb-2 border-b border-slate-100 dark:border-slate-800">
                            <div class="flex items-center gap-2">
                                <Trophy class="w-4 h-4 text-amber-500" />
                                <h3 class="font-bold text-xs uppercase tracking-wider text-slate-900 dark:text-white">
                                    House Standings
                                </h3>
                            </div>
                            <span class="text-[10px] font-mono text-emerald-600 font-bold">2026 GALA</span>
                        </div>

                        <div class="space-y-2.5 text-xs">
                            <div class="flex items-center justify-between p-2 bg-blue-50/70 dark:bg-blue-950/40 border-l-2 border-blue-600">
                                <span class="font-bold text-slate-900 dark:text-white">1. Aggrey House</span>
                                <span class="font-mono font-bold text-blue-700 dark:text-blue-300">120 Pts</span>
                            </div>
                            <div class="flex items-center justify-between p-2 bg-emerald-50/70 dark:bg-emerald-950/40 border-l-2 border-emerald-600">
                                <span class="font-bold text-slate-900 dark:text-white">2. Nkrumah House</span>
                                <span class="font-mono font-bold text-emerald-700 dark:text-emerald-300">105 Pts</span>
                            </div>
                            <div class="flex items-center justify-between p-2 bg-amber-50/70 dark:bg-amber-950/40 border-l-2 border-amber-600">
                                <span class="font-bold text-slate-900 dark:text-white">3. Yaa Asantewaa</span>
                                <span class="font-mono font-bold text-amber-700 dark:text-amber-300">95 Pts</span>
                            </div>
                            <div class="flex items-center justify-between p-2 bg-purple-50/70 dark:bg-purple-950/40 border-l-2 border-purple-600">
                                <span class="font-bold text-slate-900 dark:text-white">4. Sterling House</span>
                                <span class="font-mono font-bold text-purple-700 dark:text-purple-300">85 Pts</span>
                            </div>
                        </div>
                    </Card>
                </div>
            </div>

            <!-- Modal: Create New Post, Photo or Video -->
            <Modal
                :show="isCreateModalOpen"
                title="Publish School Post, Photo or Video Clip"
                description="Share announcements, video reels, photo memories, or assignments with the school"
                max-width="lg"
                @close="isCreateModalOpen = false"
            >
                <form class="space-y-4" @submit.prevent="handleCreatePost">
                    <Input
                        v-model="newPost.title"
                        label="Post Headline / Title"
                        placeholder="e.g. 🎥 JHS 3 Science Lab Titration Experiment"
                        type="text"
                        :maxlength="140"
                        required
                    />

                    <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                        <Select
                            v-model="newPost.category"
                            label="Post Category"
                            :options="[
                                { value: 'moment', label: '📸 Special Moment & Media' },
                                { value: 'announcement', label: '📢 Official Announcement' },
                                { value: 'achievement', label: '🏆 Academic Achievement' },
                                { value: 'homework', label: '📚 Class Task / Homework' },
                                { value: 'sports', label: '⚽ Sports & Gala' },
                                { value: 'general', label: '💡 General Discussion' },
                            ]"
                            required
                        />

                        <Select
                            v-model="newPost.audience_type"
                            label="Target Audience"
                            :options="[
                                { value: 'ALL', label: 'All School Community' },
                                { value: 'PRIMARY', label: 'Primary Division Only' },
                                { value: 'JHS', label: 'Junior High (JHS) Only' },
                                { value: 'TEACHERS', label: 'Teachers & Faculty Only' },
                                { value: 'PARENTS', label: 'Parents & Guardians' },
                            ]"
                            required
                        />
                    </div>

                    <!-- Media Attachment Selector Tabs (Photo vs Video) -->
                    <div class="space-y-2 p-3 bg-slate-50 dark:bg-slate-900 border border-slate-200 dark:border-slate-700">
                        <div class="flex items-center justify-between pb-1 border-b border-slate-200 dark:border-slate-800">
                            <div class="flex items-center gap-2">
                                <button
                                    type="button"
                                    :class="[
                                        'px-2.5 py-1 text-xs font-bold transition-colors rounded-none flex items-center gap-1.5',
                                        mediaTypeTab === 'video'
                                            ? 'bg-purple-600 text-white'
                                            : 'text-slate-600 hover:text-purple-600',
                                    ]"
                                    @click="mediaTypeTab = 'video'"
                                >
                                    <Video class="w-3.5 h-3.5" />
                                    Short Video Clip
                                    <span v-if="!isAdminUser" class="text-[9px] bg-purple-950 px-1 py-0.2 rounded-none text-purple-200">Admin</span>
                                </button>
                                <button
                                    type="button"
                                    :class="[
                                        'px-2.5 py-1 text-xs font-bold transition-colors rounded-none flex items-center gap-1.5',
                                        mediaTypeTab === 'photo'
                                            ? 'bg-rose-600 text-white'
                                            : 'text-slate-600 hover:text-rose-600',
                                    ]"
                                    @click="mediaTypeTab = 'photo'"
                                >
                                    <Camera class="w-3.5 h-3.5" />
                                    Photo Moment
                                </button>
                            </div>
                            <span class="text-[10px] text-slate-400 font-mono">Optional</span>
                        </div>

                        <!-- Video Input & Presets (Admin Only) -->
                        <div v-if="mediaTypeTab === 'video'" class="space-y-2 pt-1">
                            <div v-if="!isAdminUser" class="p-3 bg-amber-50 dark:bg-amber-950/40 border border-amber-200 dark:border-amber-800 text-xs text-amber-900 dark:text-amber-200 space-y-1">
                                <div class="flex items-center gap-1.5 font-bold">
                                    <ShieldAlert class="w-4 h-4 text-amber-600 shrink-0" />
                                    <span>Administrator Role Required</span>
                                </div>
                                <p class="text-[11px] leading-relaxed text-amber-800 dark:text-amber-300">
                                    Video clip uploads are restricted to School Administrators and Headmasters for content review and storage governance. As a {{ activePersonaRole }}, you can still publish high-resolution photos, homework assignments, and announcements!
                                </p>
                            </div>

                            <div v-else class="space-y-2">
                                <div class="flex items-center justify-between">
                                    <label class="block text-[11px] font-bold text-slate-700 dark:text-slate-300">
                                        Video URL (MP4 Stream)
                                    </label>
                                    <Badge variant="purple" size="xs">Admin Verified</Badge>
                                </div>
                                <input
                                    v-model="newPost.video_url"
                                    type="text"
                                    placeholder="https://... (or select sample video below)"
                                    class="w-full px-3 py-1.5 text-xs rounded-none border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 text-slate-900 dark:text-white focus:outline-none focus:ring-1 focus:ring-purple-500"
                                />
                                <div class="flex flex-wrap items-center gap-1.5">
                                    <span class="text-[10px] font-bold text-slate-500">Sample Reels:</span>
                                    <button
                                        v-for="vPreset in videoPresets"
                                        :key="vPreset.label"
                                        type="button"
                                        class="text-[10px] px-2 py-0.5 bg-white dark:bg-slate-800 border border-purple-200 dark:border-purple-800 text-purple-700 dark:text-purple-300 hover:bg-purple-50 transition-colors"
                                        @click="() => { newPost.video_url = vPreset.video; newPost.image_url = vPreset.poster; newPost.category = 'moment'; }"
                                    >
                                        {{ vPreset.label }}
                                    </button>
                                </div>
                            </div>
                        </div>

                        <!-- Photo Input & Presets -->
                        <div v-else class="space-y-2 pt-1">
                            <label class="block text-[11px] font-bold text-slate-700 dark:text-slate-300">
                                Photo Image URL
                            </label>
                            <input
                                v-model="newPost.image_url"
                                type="text"
                                placeholder="https://... (or select photo preset below)"
                                class="w-full px-3 py-1.5 text-xs rounded-none border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 text-slate-900 dark:text-white focus:outline-none focus:ring-1 focus:ring-rose-500"
                            />
                            <div class="flex flex-wrap items-center gap-1.5">
                                <span class="text-[10px] font-bold text-slate-500">Themes:</span>
                                <button
                                    v-for="pPreset in photoPresets"
                                    :key="pPreset.label"
                                    type="button"
                                    class="text-[10px] px-2 py-0.5 bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 text-slate-700 dark:text-slate-300 hover:border-indigo-500 transition-colors"
                                    @click="() => { newPost.image_url = pPreset.url; newPost.category = 'moment'; }"
                                >
                                    {{ pPreset.label }}
                                </button>
                            </div>
                        </div>
                    </div>

                    <div class="space-y-1">
                        <label class="block text-xs font-bold uppercase tracking-wider text-slate-700 dark:text-slate-300">
                            Post Content & Description
                        </label>
                        <textarea
                            v-model="newPost.content"
                            rows="4"
                            placeholder="Write your story, caption, instructions, or celebration memo here..."
                            class="w-full px-3 py-2 text-xs sm:text-sm rounded-none border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-900 text-slate-900 dark:text-white focus:outline-none focus:ring-1 focus:ring-indigo-500 leading-relaxed"
                            required
                        />
                    </div>

                    <div class="flex items-center gap-2 pt-1">
                        <input
                            id="pin-post"
                            v-model="newPost.is_pinned"
                            type="checkbox"
                            class="w-4 h-4 text-indigo-600 rounded-none border-slate-300 focus:ring-indigo-500"
                        />
                        <label for="pin-post" class="text-xs font-semibold text-slate-700 dark:text-slate-300 cursor-pointer">
                            Pin this post to the top of the noticeboard
                        </label>
                    </div>
                </form>

                <template #footer>
                    <Button variant="ghost" size="sm" @click="isCreateModalOpen = false">Cancel</Button>
                    <Button variant="primary" size="sm" @click="handleCreatePost">Publish to School Feed</Button>
                </template>
            </Modal>
        </div>
    </AppLayout>
</template>
