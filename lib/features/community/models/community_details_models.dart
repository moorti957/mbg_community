/// =====================================================
/// COMMUNITY DETAILS MODELS
/// =====================================================
library;

class CommunityDetails {
  final int id;
  final String name;
  final String category;
  final String description;
  final String? bannerImageUrl;
  final int memberCount;
  final bool isJoined;
  final bool isAdmin;
  final List<CommunityPost> posts;
  final List<CommunityResource> resources;
  final List<CommunityEvent> events;
  final List<CommunityMember> members;

  CommunityDetails({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    this.bannerImageUrl,
    required this.memberCount,
    required this.isJoined,
    required this.isAdmin,
    required this.posts,
    required this.resources,
    required this.events,
    required this.members,
  });

  factory CommunityDetails.fromJson(Map<String, dynamic> json) {
    return CommunityDetails(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      category: json['category'] as String? ?? '',
      description: json['description'] as String? ?? '',
      bannerImageUrl: json['banner_image_url'] as String?,
      memberCount: json['members_count'] as int? ?? 0,
      isJoined: json['is_joined'] as bool? ?? false,
      isAdmin: json['is_admin'] as bool? ?? false,
      posts: (json['posts'] as List<dynamic>? ?? [])
          .map((e) => CommunityPost.fromJson(e as Map<String, dynamic>))
          .toList(),
      resources: (json['resources'] as List<dynamic>? ?? [])
          .map((e) => CommunityResource.fromJson(e as Map<String, dynamic>))
          .toList(),
      events: (json['events'] as List<dynamic>? ?? [])
          .map((e) => CommunityEvent.fromJson(e as Map<String, dynamic>))
          .toList(),
      members: (json['members'] as List<dynamic>? ?? [])
          .map((e) => CommunityMember.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class CommunityPost {
  final int id;
  final CommunityMember author;
  final String title;
  final String body;
  final DateTime createdAt;
  final bool isPinned;
  final int likeCount;
  final int commentCount;
  final bool isLiked;
  final CommunityLinkPreview? linkPreview;
  final String? imageUrl;

  CommunityPost({
    required this.id,
    required this.author,
    required this.title,
    required this.body,
    required this.createdAt,
    required this.isPinned,
    required this.likeCount,
    required this.commentCount,
    required this.isLiked,
    this.linkPreview,
    this.imageUrl,
  });

  factory CommunityPost.fromJson(Map<String, dynamic> json) {
    return CommunityPost(
      id: json['id'] as int? ?? 0,
      author: CommunityMember.fromJson(
        json['author'] as Map<String, dynamic>? ?? {},
      ),
      title: json['title'] as String? ?? '',
      body: json['body'] as String? ?? '',
      createdAt:
          DateTime.tryParse(json['created_at'] as String? ?? '') ??
          DateTime.now(),
      isPinned: json['is_pinned'] as bool? ?? false,
      likeCount: json['likes_count'] as int? ?? 0,
      commentCount: json['comments_count'] as int? ?? 0,
      isLiked: json['is_liked'] as bool? ?? false,
      linkPreview: json['link_preview'] != null
          ? CommunityLinkPreview.fromJson(
              json['link_preview'] as Map<String, dynamic>,
            )
          : null,
      imageUrl: json['image_url'] as String?,
    );
  }
}

class CommunityLinkPreview {
  final String url;
  final String? title;
  final String? description;
  final String? imageUrl;
  final String domain;

  CommunityLinkPreview({
    required this.url,
    this.title,
    this.description,
    this.imageUrl,
    required this.domain,
  });

  factory CommunityLinkPreview.fromJson(Map<String, dynamic> json) {
    return CommunityLinkPreview(
      url: json['url'] as String? ?? '',
      title: json['title'] as String?,
      description: json['description'] as String?,
      imageUrl: json['image_url'] as String?,
      domain: json['domain'] as String? ?? '',
    );
  }
}

class CommunityMember {
  final int id;
  final String name;
  final String? avatarUrl;
  final String role;
  final bool isAdmin;

  CommunityMember({
    required this.id,
    required this.name,
    this.avatarUrl,
    required this.role,
    required this.isAdmin,
  });

  factory CommunityMember.fromJson(Map<String, dynamic> json) {
    return CommunityMember(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      avatarUrl: json['avatar_url'] as String?,
      role: json['role'] as String? ?? 'member',
      isAdmin: json['is_admin'] as bool? ?? false,
    );
  }
}

class CommunityResource {
  final int id;
  final String title;
  final String? description;
  final String? url;
  final String? fileUrl;

  CommunityResource({
    required this.id,
    required this.title,
    this.description,
    this.url,
    this.fileUrl,
  });

  factory CommunityResource.fromJson(Map<String, dynamic> json) {
    return CommunityResource(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      description: json['description'] as String?,
      url: json['url'] as String?,
      fileUrl: json['file_url'] as String?,
    );
  }
}

class CommunityEvent {
  final int id;
  final String title;
  final String? description;
  final DateTime? startsAt;
  final String? location;
  final String? meetingUrl;

  CommunityEvent({
    required this.id,
    required this.title,
    this.description,
    this.startsAt,
    this.location,
    this.meetingUrl,
  });

  factory CommunityEvent.fromJson(Map<String, dynamic> json) {
    return CommunityEvent(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      description: json['description'] as String?,
      startsAt: json['starts_at'] != null
          ? DateTime.tryParse(json['starts_at'] as String)
          : null,
      location: json['location'] as String?,
      meetingUrl: json['meeting_url'] as String?,
    );
  }
}
