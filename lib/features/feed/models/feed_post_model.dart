enum PostCategory {
  all(label: 'All Updates'),
  notices(label: '📢 Notices'),
  moments(label: '📸 Moments'),
  videos(label: '🎥 Video Clips'),
  sports(label: '🏆 Sports');

  final String label;
  const PostCategory({required this.label});
}

class FeedPost {
  final String id;
  final String authorName;
  final String authorRole;
  final String authorAvatar;
  final String timestamp;
  final String title;
  final String content;
  final PostCategory category;
  final String? imageUrl;
  final String? videoUrl;
  final String? videoThumbnail;
  final String? videoDuration;
  final bool isPinned;
  final int likesCount;
  final int commentsCount;
  final bool isLiked;

  const FeedPost({
    required this.id,
    required this.authorName,
    required this.authorRole,
    required this.authorAvatar,
    required this.timestamp,
    required this.title,
    required this.content,
    required this.category,
    this.imageUrl,
    this.videoUrl,
    this.videoThumbnail,
    this.videoDuration,
    this.isPinned = false,
    this.likesCount = 0,
    this.commentsCount = 0,
    this.isLiked = false,
  });

  bool get isVideo => videoUrl != null && videoUrl!.isNotEmpty;

  FeedPost copyWith({
    String? id,
    String? authorName,
    String? authorRole,
    String? authorAvatar,
    String? timestamp,
    String? title,
    String? content,
    PostCategory? category,
    String? imageUrl,
    String? videoUrl,
    String? videoThumbnail,
    String? videoDuration,
    bool? isPinned,
    int? likesCount,
    int? commentsCount,
    bool? isLiked,
  }) {
    return FeedPost(
      id: id ?? this.id,
      authorName: authorName ?? this.authorName,
      authorRole: authorRole ?? this.authorRole,
      authorAvatar: authorAvatar ?? this.authorAvatar,
      timestamp: timestamp ?? this.timestamp,
      title: title ?? this.title,
      content: content ?? this.content,
      category: category ?? this.category,
      imageUrl: imageUrl ?? this.imageUrl,
      videoUrl: videoUrl ?? this.videoUrl,
      videoThumbnail: videoThumbnail ?? this.videoThumbnail,
      videoDuration: videoDuration ?? this.videoDuration,
      isPinned: isPinned ?? this.isPinned,
      likesCount: likesCount ?? this.likesCount,
      commentsCount: commentsCount ?? this.commentsCount,
      isLiked: isLiked ?? this.isLiked,
    );
  }
}
