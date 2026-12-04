// lib/features/videos/models/video_model.dart

class VideoModel {
  final String id;
  final String title;
  final String description;
  final String thumbnailUrl;
  final String videoUrl;
  final String duration;
  final String publishedDate;
  final String views;
  final String category;
  final bool isBookmarked;
  final bool isLiked;

  VideoModel({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnailUrl,
    required this.videoUrl,
    required this.duration,
    required this.publishedDate,
    required this.views,
    required this.category,
    this.isBookmarked = false,
    this.isLiked = false,
  });

  VideoModel copyWith({
    String? id,
    String? title,
    String? description,
    String? thumbnailUrl,
    String? videoUrl,
    String? duration,
    String? publishedDate,
    String? views,
    String? category,
    bool? isBookmarked,
    bool? isLiked,
  }) {
    return VideoModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      videoUrl: videoUrl ?? this.videoUrl,
      duration: duration ?? this.duration,
      publishedDate: publishedDate ?? this.publishedDate,
      views: views ?? this.views,
      category: category ?? this.category,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      isLiked: isLiked ?? this.isLiked,
    );
  }
}
