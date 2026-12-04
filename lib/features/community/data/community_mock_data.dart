import '../models/community_details_models.dart';

/// Temporary mock data for Community Details UI preview.
/// Replace this data source with API data when ready.
class CommunityMockData {
  CommunityMockData._();

  // Sample members
  static final CommunityMember _emilyCarter = CommunityMember(
    id: 101,
    name: 'Dr. Emily Carter',
    avatarUrl:
        'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200&q=80',
    role: 'Admin',
    isAdmin: true,
  );

  static final CommunityMember _jessicaMiller = CommunityMember(
    id: 102,
    name: 'Jessica Miller',
    avatarUrl:
        'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=200&q=80',
    role: 'Member',
    isAdmin: false,
  );

  static final CommunityMember _danielBrooks = CommunityMember(
    id: 103,
    name: 'Daniel Brooks',
    avatarUrl:
        'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200&q=80',
    role: 'Member',
    isAdmin: false,
  );

  static final CommunityMember _marcusReed = CommunityMember(
    id: 104,
    name: 'Marcus Reed',
    avatarUrl:
        'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200&q=80',
    role: 'Member',
    isAdmin: false,
  );

  static final CommunityMember _aishaPatel = CommunityMember(
    id: 105,
    name: 'Aisha Patel',
    avatarUrl:
        'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=200&q=80',
    role: 'Moderator',
    isAdmin: false,
  );

  // Primary sample community
  static CommunityDetails get sample => CommunityDetails(
    id: 6,
    name: 'Support Stronger Communities',
    category: 'Outreach Social Workers',
    description:
        'Share experiences, ask questions, find resources, and support each other in the important work you do.',
    bannerImageUrl:
        'https://images.unsplash.com/photo-1552664730-d307ca884978?w=800&q=80',
    memberCount: 892,
    isJoined: true,
    isAdmin: false,
    posts: _samplePosts,
    resources: _sampleResources,
    events: _sampleEvents,
    members: _sampleMembers,
  );

  // Discussion posts
  static final List<CommunityPost> _samplePosts = [
    CommunityPost(
      id: 1,
      author: _emilyCarter,
      title: 'Welcome to Outreach Social Workers Group! 👋',
      body:
          'This is a supportive space to share field experiences, ask questions, find resources, and encourage each other in the important work you do. Together, we can create stronger, healthier communities.',
      createdAt: DateTime.now().subtract(Duration(hours: 3)),
      isPinned: true,
      likeCount: 48,
      commentCount: 12,
      isLiked: false,
    ),
    CommunityPost(
      id: 2,
      author: _jessicaMiller,
      title: '',
      body:
          'I had a challenging outreach visit today, but a simple conversation made a big difference. It reminded me why this work matters. How do you all stay grounded after tough days?',
      createdAt: DateTime.now().subtract(Duration(hours: 2)),
      isPinned: false,
      likeCount: 24,
      commentCount: 8,
      isLiked: true,
    ),
    CommunityPost(
      id: 3,
      author: _danielBrooks,
      title: '',
      body:
          "Here's a helpful resource I came across on trauma-informed outreach practices. Highly recommend!",
      createdAt: DateTime.now().subtract(Duration(hours: 5)),
      isPinned: false,
      likeCount: 36,
      commentCount: 6,
      isLiked: false,
      linkPreview: CommunityLinkPreview(
        url: 'https://www.nasw.org/article/trauma-informed-outreach-strategies',
        title: 'Trauma-Informed Outreach Strategies for Stronger Communities',
        description:
            'Practical approaches for outreach workers supporting trauma survivors in the field.',
        imageUrl:
            'https://images.unsplash.com/photo-1573497019940-1c28c88b4f3e?w=400&q=80',
        domain: 'www.nasw.org',
      ),
    ),
  ];

  // Resources
  static final List<CommunityResource> _sampleResources = [
    CommunityResource(
      id: 201,
      title: 'Trauma-Informed Outreach Toolkit',
      description:
          'A complete guide for outreach workers supporting trauma survivors.',
      url: 'https://www.nasw.org/trauma-toolkit',
    ),
    CommunityResource(
      id: 202,
      title: 'Community Resource Mapping Template',
      description:
          'An editable template to map local housing, food, and health resources.',
      fileUrl: 'https://www.nasw.org/resource-map-template',
    ),
    CommunityResource(
      id: 203,
      title: 'De-escalation Best Practices',
      description:
          'Field-tested approaches for safe and supportive de-escalation.',
      url: 'https://www.nasw.org/deescalation-guide',
    ),
  ];

  // Upcoming events
  static List<CommunityEvent> get _sampleEvents => [
    CommunityEvent(
      id: 301,
      title: 'Field Workers Roundtable',
      description:
          'Monthly peer discussion for outreach professionals to share wins and challenges.',
      startsAt: DateTime.now().add(Duration(days: 3)),
      location: 'Zoom',
      meetingUrl: 'https://zoom.us/j/9999999999',
    ),
    CommunityEvent(
      id: 302,
      title: 'Trauma-Informed Care Workshop',
      description:
          'A workshop on practical trauma-informed approaches in outreach work.',
      startsAt: DateTime.now().add(Duration(days: 10)),
      location: 'Community Center, Room 204',
    ),
  ];

  // Community members
  static final List<CommunityMember> _sampleMembers = [
    _emilyCarter,
    _jessicaMiller,
    _danielBrooks,
    _marcusReed,
    _aishaPatel,
  ];
}
