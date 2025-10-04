import 'package:recipe_social_media/models/comment.dart';
import 'package:recipe_social_media/supabase/supabase_config.dart';

class CommentService {
  static Future<Comment?> getCommentById(String id) async {
    try {
      final data = await SupabaseService.selectSingle(
        'comments',
        filters: {'id': id},
      );
      return data != null ? Comment.fromJson(data) : null;
    } catch (e) {
      throw Exception('Failed to get comment: $e');
    }
  }

  static Future<List<Comment>> getCommentsByRecipe(String recipeId) async {
    try {
      final data = await SupabaseService.select(
        'comments',
        filters: {'recipe_id': recipeId, 'parent_id': null},
        orderBy: 'created_at',
        ascending: false,
      );
      
      final comments = data.map((json) => Comment.fromJson(json)).toList();
      
      for (int i = 0; i < comments.length; i++) {
        final replies = await getReplies(comments[i].id);
        comments[i] = comments[i].copyWith(replies: replies);
      }
      
      return comments;
    } catch (e) {
      throw Exception('Failed to get comments: $e');
    }
  }

  static Future<List<Comment>> getReplies(String parentId) async {
    try {
      final data = await SupabaseService.select(
        'comments',
        filters: {'parent_id': parentId},
        orderBy: 'created_at',
        ascending: true,
      );
      return data.map((json) => Comment.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to get replies: $e');
    }
  }

  static Future<Comment> createComment(Map<String, dynamic> commentData) async {
    try {
      final result = await SupabaseService.insert('comments', commentData);
      return Comment.fromJson(result.first);
    } catch (e) {
      throw Exception('Failed to create comment: $e');
    }
  }

  static Future<Comment> updateComment(String id, Map<String, dynamic> updates) async {
    try {
      final result = await SupabaseService.update(
        'comments',
        updates,
        filters: {'id': id},
      );
      return Comment.fromJson(result.first);
    } catch (e) {
      throw Exception('Failed to update comment: $e');
    }
  }

  static Future<void> deleteComment(String id) async {
    try {
      await SupabaseService.delete('comments', filters: {'id': id});
    } catch (e) {
      throw Exception('Failed to delete comment: $e');
    }
  }

  static Future<Comment> toggleLike(String commentId, String userId, bool isLiked) async {
    try {
      if (isLiked) {
        await SupabaseConfig.client.from('comment_likes').delete().match({'comment_id': commentId, 'user_id': userId});
      } else {
        await SupabaseConfig.client.from('comment_likes').insert({'comment_id': commentId, 'user_id': userId});
      }
      
      final comment = await getCommentById(commentId);
      return comment!;
    } catch (e) {
      throw Exception('Failed to toggle like: $e');
    }
  }
}
