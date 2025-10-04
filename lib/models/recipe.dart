class Recipe {
  final String id;
  final String title;
  final String description;
  final List<String> imageUrls;
  final List<Ingredient> ingredients;
  final List<String> instructions;
  final int prepTimeMinutes;
  final int cookTimeMinutes;
  final int servings;
  final String difficulty; // 'Easy', 'Medium', 'Hard'
  final List<String> tags;
  final String authorId;
  final String authorName;
  final String? authorProfileImage;
  final int likes;
  final int comments;
  final int saves;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isLiked;
  final bool isSaved;

  const Recipe({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrls,
    required this.ingredients,
    required this.instructions,
    required this.prepTimeMinutes,
    required this.cookTimeMinutes,
    required this.servings,
    required this.difficulty,
    required this.tags,
    required this.authorId,
    required this.authorName,
    this.authorProfileImage,
    required this.likes,
    required this.comments,
    required this.saves,
    required this.createdAt,
    required this.updatedAt,
    this.isLiked = false,
    this.isSaved = false,
  });

  int get totalTimeMinutes => prepTimeMinutes + cookTimeMinutes;

  factory Recipe.fromJson(Map<String, dynamic> json) => Recipe(
    id: json['id'] as String,
    title: json['title'] as String,
    description: json['description'] as String,
    imageUrls: (json['image_urls'] as List).cast<String>(),
    ingredients: (json['ingredients'] as List)
        .map((e) => Ingredient.fromJson(e as Map<String, dynamic>))
        .toList(),
    instructions: (json['instructions'] as List).cast<String>(),
    prepTimeMinutes: json['prep_time_minutes'] as int,
    cookTimeMinutes: json['cook_time_minutes'] as int,
    servings: json['servings'] as int,
    difficulty: json['difficulty'] as String,
    tags: (json['tags'] as List).cast<String>(),
    authorId: json['author_id'] as String,
    authorName: json['author_name'] as String,
    authorProfileImage: json['author_profile_image'] as String?,
    likes: json['likes'] as int? ?? 0,
    comments: json['comments'] as int? ?? 0,
    saves: json['saves'] as int? ?? 0,
    createdAt: DateTime.parse(json['created_at'] as String),
    updatedAt: DateTime.parse(json['updated_at'] as String),
    isLiked: json['is_liked'] as bool? ?? false,
    isSaved: json['is_saved'] as bool? ?? false,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'image_urls': imageUrls,
    'ingredients': ingredients.map((e) => e.toJson()).toList(),
    'instructions': instructions,
    'prep_time_minutes': prepTimeMinutes,
    'cook_time_minutes': cookTimeMinutes,
    'servings': servings,
    'difficulty': difficulty,
    'tags': tags,
    'author_id': authorId,
    'author_name': authorName,
    'author_profile_image': authorProfileImage,
    'likes': likes,
    'comments': comments,
    'saves': saves,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
    'is_liked': isLiked,
    'is_saved': isSaved,
  };

  Recipe copyWith({
    String? id,
    String? title,
    String? description,
    List<String>? imageUrls,
    List<Ingredient>? ingredients,
    List<String>? instructions,
    int? prepTimeMinutes,
    int? cookTimeMinutes,
    int? servings,
    String? difficulty,
    List<String>? tags,
    String? authorId,
    String? authorName,
    String? authorProfileImage,
    int? likes,
    int? comments,
    int? saves,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isLiked,
    bool? isSaved,
  }) => Recipe(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description ?? this.description,
    imageUrls: imageUrls ?? this.imageUrls,
    ingredients: ingredients ?? this.ingredients,
    instructions: instructions ?? this.instructions,
    prepTimeMinutes: prepTimeMinutes ?? this.prepTimeMinutes,
    cookTimeMinutes: cookTimeMinutes ?? this.cookTimeMinutes,
    servings: servings ?? this.servings,
    difficulty: difficulty ?? this.difficulty,
    tags: tags ?? this.tags,
    authorId: authorId ?? this.authorId,
    authorName: authorName ?? this.authorName,
    authorProfileImage: authorProfileImage ?? this.authorProfileImage,
    likes: likes ?? this.likes,
    comments: comments ?? this.comments,
    saves: saves ?? this.saves,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    isLiked: isLiked ?? this.isLiked,
    isSaved: isSaved ?? this.isSaved,
  );
}

class Ingredient {
  final String name;
  final String amount;
  final String unit;

  const Ingredient({
    required this.name,
    required this.amount,
    required this.unit,
  });

  factory Ingredient.fromJson(Map<String, dynamic> json) => Ingredient(
    name: json['name'] as String,
    amount: json['amount'] as String,
    unit: json['unit'] as String,
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    'amount': amount,
    'unit': unit,
  };

  @override
  String toString() => '$amount $unit $name'.trim();
}