import '../models/blog_model.dart';

class BlogMockData {
  BlogMockData._();

  static final _authorName = 'Dr. Emily Carter';
  static final _authorTitle = 'Clinical Psychologist & Wellness Coach';
  static final _authorAvatar =
      'https://images.unsplash.com/photo-1573497019940-1c28c88b4f3e?w=200&q=80';

  static final _defaultParagraphs = [
    'In behavioral health, the real work happens in the moments between the crisis, the conversation, the team huddles, and the documentation. Those moments are where staff need clarity, tools, connection, and support.',
  ];

  static List<BlogModel> blogs = [
    BlogModel(
      id: 'b1',
      title: 'Why We Built the MBG Community of Practice App',
      fullTitle:
          'Why We Built the MBG Community of Practice App: A Tool Designed for Real-World Behavioral Health Work',
      description:
          'A look at the purpose behind the app and how it supports connection, learning and growth.',
      category: 'Community',
      imageUrl:
          'https://images.unsplash.com/photo-1573497019940-1c28c88b4f3e?w=1000&q=80',
      publishedAt: 'Apr 18, 2025',
      readingTime: '5 min read',
      keywords: ['community', 'purpose', 'app', 'connection', 'growth'],
      authorName: _authorName,
      authorTitle: _authorTitle,
      authorAvatarUrl: _authorAvatar,
      bodyParagraphs: [
        'In behavioral health, the real work happens in the moments between the crisis, the conversation, the team huddles, and the documentation. Those moments are where staff need clarity, tools, connection, and support. The MBG Community of Practice App was built to meet those needs.',
        "For years, I've worked alongside professionals who carry the emotional weight of trauma-informed care, crisis response, harm reduction, medical respite coordination, and complex case management. I've seen people give their entire hearts to the work, even as systems demand more than any one person should carry.",
        'This app was created because behavioral health professionals deserve a place that supports them the way they support everyone else.',
      ],
    ),
    BlogModel(
      id: 'b2',
      title: 'Bringing Behavioral Health Professionals Together',
      description:
          "Exploring the power of a supportive community in today's mental health landscape.",
      category: 'Wellness',
      imageUrl:
          'https://images.unsplash.com/photo-1521737604893-d14cc237f11d?w=800&q=80',
      publishedAt: 'Apr 16, 2025',
      readingTime: '6 min read',
      keywords: ['wellness', 'support', 'community', 'mental health'],
      authorName: _authorName,
      authorTitle: _authorTitle,
      authorAvatarUrl: _authorAvatar,
      bodyParagraphs: _defaultParagraphs,
    ),
    BlogModel(
      id: 'b3',
      title: 'Supporting the Helpers: Self-Care in Behavioral Health Work',
      description:
          'Simple, realistic strategies to care for yourself while caring for others.',
      category: 'Self-Care',
      imageUrl:
          'https://images.unsplash.com/photo-1544027993-37dbfe43562a?w=800&q=80',
      publishedAt: 'Apr 5, 2025',
      readingTime: '5 min read',
      keywords: ['self-care', 'helpers', 'burnout', 'wellbeing'],
      authorName: _authorName,
      authorTitle: _authorTitle,
      authorAvatarUrl: _authorAvatar,
      bodyParagraphs: _defaultParagraphs,
    ),
    BlogModel(
      id: 'b4',
      title: 'A Closer Look at the Case Study Library',
      description:
          'Real-world scenarios to help you build confidence and clinical skills in your practice.',
      category: 'Learning',
      imageUrl:
          'https://images.unsplash.com/photo-1454165804606-c3d57bc86b40?w=800&q=80',
      publishedAt: 'Apr 10, 2025',
      readingTime: '7 min read',
      keywords: ['learning', 'case study', 'clinical', 'skills'],
      authorName: _authorName,
      authorTitle: _authorTitle,
      authorAvatarUrl: _authorAvatar,
      bodyParagraphs: _defaultParagraphs,
    ),
    BlogModel(
      id: 'b5',
      title: 'Growing Your Skills Through Peer Learning',
      description:
          'Practical ways to learn from colleagues, exchange knowledge and grow professionally.',
      category: 'Professional Growth',
      imageUrl:
          'https://images.unsplash.com/photo-1517048676732-d65bc937f952?w=800&q=80',
      publishedAt: 'Apr 8, 2025',
      readingTime: '6 min read',
      keywords: ['professional', 'peer learning', 'skills', 'growth'],
      authorName: _authorName,
      authorTitle: _authorTitle,
      authorAvatarUrl: _authorAvatar,
      bodyParagraphs: _defaultParagraphs,
    ),
    BlogModel(
      id: 'b6',
      title: 'Building Sustainable Wellbeing at Work',
      description:
          'Helpful approaches to maintaining wellbeing and balance in demanding professional roles.',
      category: 'Wellness',
      imageUrl:
          'https://images.unsplash.com/photo-1499750310107-5fef28a66643?w=800&q=80',
      publishedAt: 'Apr 2, 2025',
      readingTime: '4 min read',
      keywords: ['wellness', 'wellbeing', 'balance', 'work'],
      authorName: _authorName,
      authorTitle: _authorTitle,
      authorAvatarUrl: _authorAvatar,
      bodyParagraphs: _defaultParagraphs,
    ),
  ];
}
