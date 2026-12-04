class CommunityModel {
  final String id;
  final String title;
  final String description;
  final String memberCount;
  final String imageUrl;
  final bool isJoined;

  CommunityModel({
    required this.id,
    required this.title,
    required this.description,
    required this.memberCount,
    required this.imageUrl,
    this.isJoined = false,
  });

  CommunityModel copyWith({
    String? id,
    String? title,
    String? description,
    String? memberCount,
    String? imageUrl,
    bool? isJoined,
  }) {
    return CommunityModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      memberCount: memberCount ?? this.memberCount,
      imageUrl: imageUrl ?? this.imageUrl,
      isJoined: isJoined ?? this.isJoined,
    );
  }
}
