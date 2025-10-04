class User {
  final String id;
  final String username;
  final String displayName;
  final String email;
  final String? profileImageUrl;
  final String? bio;
  final int followers;
  final int following;
  final int recipesCount;
  final DateTime createdAt;

  const User({
    required this.id,
    required this.username,
    required this.displayName,
    required this.email,
    this.profileImageUrl,
    this.bio,
    required this.followers,
    required this.following,
    required this.recipesCount,
    required this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json['id'] as String,
    username: json['username'] as String,
    displayName: json['display_name'] as String,
    email: json['email'] as String,
    profileImageUrl: json['profile_image_url'] as String?,
    bio: json['bio'] as String?,
    followers: json['followers'] as int? ?? 0,
    following: json['following'] as int? ?? 0,
    recipesCount: json['recipes_count'] as int? ?? 0,
    createdAt: json['created_at'] != null ? DateTime.parse(json['created_at'] as String) : DateTime.now(),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'username': username,
    'display_name': displayName,
    'email': email,
    'profile_image_url': profileImageUrl,
    'bio': bio,
    'followers': followers,
    'following': following,
    'recipes_count': recipesCount,
    'created_at': createdAt.toIso8601String(),
  };
}