import '../models/video_model.dart';

class VideosMockData {
  VideosMockData._();

  static List<VideoModel> videos = [
    VideoModel(
      id: 'v1',
      title: 'Building a Stronger Community in Mental Health Care',
      description:
          'Learn how community connection improves outcomes and supports growth.',
      thumbnailUrl:
          'https://images.unsplash.com/photo-1573497019940-1c28c88b4f3e?w=800&q=80',
      videoUrl: 'https://www.youtube.com/watch?v=pvXmKkTzIoQ',
      duration: '8:24',
      publishedDate: 'Apr 18, 2025',
      views: '1.2K views',
      category: 'Community',
    ),
    VideoModel(
      id: 'v2',
      title: 'Self-Care Strategies for Behavioral Health Professionals',
      description:
          'Simple, realistic practices to care for yourself while caring for others.',
      thumbnailUrl:
          'https://images.unsplash.com/photo-1544027993-37dbfe43562a?w=800&q=80',
      videoUrl: 'https://www.youtube.com/watch?v=rkZl2gsLUp4',
      duration: '6:15',
      publishedDate: 'Apr 5, 2025',
      views: '980 views',
      category: 'Wellness',
    ),
    VideoModel(
      id: 'v3',
      title: 'A Closer Look at Real-World Case Studies',
      description:
          'Explore real-world scenarios to build confidence and clinical skills.',
      thumbnailUrl:
          'https://images.unsplash.com/photo-1454165804606-c3d57bc86b40?w=800&q=80',
      videoUrl: 'https://www.youtube.com/watch?v=TFbv757kup4',
      duration: '10:32',
      publishedDate: 'Apr 10, 2025',
      views: '1.5K views',
      category: 'Case Studies',
    ),
    VideoModel(
      id: 'v4',
      title: 'Bringing Behavioral Health Professionals Together',
      description:
          "Discover the power of a supportive community in today's mental health landscape.",
      thumbnailUrl:
          'https://images.unsplash.com/photo-1521737604893-d14cc237f11d?w=800&q=80',
      videoUrl: 'https://www.youtube.com/watch?v=E2L4s6mdKUc',
      duration: '7:48',
      publishedDate: 'Apr 8, 2025',
      views: '1.1K views',
      category: 'Learning',
    ),
  ];
}
