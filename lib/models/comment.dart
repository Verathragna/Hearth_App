class Comment {
  final String id;
  final String recipeId;
  final String authorId;
  final String authorName;
  final String? authorProfileImage;
  final String content;
  final int likes;
  final DateTime createdAt;
  final List<Comment> replies;
  final bool isLiked;

  const Comment({
    required this.id,
    required this.recipeId,
    required this.authorId,
    required this.authorName,
    this.authorProfileImage,
    required this.content,
    required this.likes,
    required this.createdAt,
    this.replies = const [],
    this.isLiked = false,
  });

  factory Comment.fromJson(Map<String, dynamic> json) => Comment(
    id: json['id'] as String,
    recipeId: json['recipe_id'] as String,
    authorId: json['author_id'] as String,
    authorName: json['author_name'] as String,
    authorProfileImage: json['author_profile_image'] as String?,
    content: json['content'] as String,
    likes: json['likes'] as int? ?? 0,
    createdAt: DateTime.parse(json['created_at'] as String),
    replies: (json['replies'] as List? ?? [])
        .map((e) => Comment.fromJson(e as Map<String, dynamic>))
        .toList(),
    isLiked: json['is_liked'] as bool? ?? false,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'recipe_id': recipeId,
    'author_id': authorId,
    'author_name': authorName,
    'author_profile_image': authorProfileImage,
    'content': content,
    'likes': likes,
    'created_at': createdAt.toIso8601String(),
    'replies': replies.map((e) => e.toJson()).toList(),
    'is_liked': isLiked,
  };

  Comment copyWith({
    String? id,
    String? recipeId,
    String? authorId,
    String? authorName,
    String? authorProfileImage,
    String? content,
    int? likes,
    DateTime? createdAt,
    List<Comment>? replies,
    bool? isLiked,
  }) => Comment(
    id: id ?? this.id,
    recipeId: recipeId ?? this.recipeId,
    authorId: authorId ?? this.authorId,
    authorName: authorName ?? this.authorName,
    authorProfileImage: authorProfileImage ?? this.authorProfileImage,
    content: content ?? this.content,
    likes: likes ?? this.likes,
    createdAt: createdAt ?? this.createdAt,
    replies: replies ?? this.replies,
    isLiked: isLiked ?? this.isLiked,
  );
}