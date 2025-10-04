import 'package:recipe_social_media/models/recipe.dart';
import 'package:recipe_social_media/supabase/supabase_config.dart';

class RecipeService {
  static Future<Recipe?> getRecipeById(String id) async {
    try {
      final data = await SupabaseService.selectSingle(
        'recipes',
        filters: {'id': id},
      );
      return data != null ? Recipe.fromJson(data) : null;
    } catch (e) {
      throw Exception('Failed to get recipe: $e');
    }
  }

  static Future<List<Recipe>> getAllRecipes() async {
    try {
      final data = await SupabaseService.select(
        'recipes',
        orderBy: 'created_at',
        ascending: false,
      );
      return data.map((json) => Recipe.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to get recipes: $e');
    }
  }

  static Future<List<Recipe>> getRecipesByAuthor(String authorId) async {
    try {
      final data = await SupabaseService.select(
        'recipes',
        filters: {'author_id': authorId},
        orderBy: 'created_at',
        ascending: false,
      );
      return data.map((json) => Recipe.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to get recipes by author: $e');
    }
  }

  static Future<List<Recipe>> getRecipesByTag(String tag) async {
    try {
      final data = await SupabaseConfig.client
          .from('recipes')
          .select()
          .contains('tags', [tag])
          .order('created_at', ascending: false);
      return (data as List).map((json) => Recipe.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to get recipes by tag: $e');
    }
  }

  static Future<Recipe> createRecipe(Map<String, dynamic> recipeData) async {
    try {
      final result = await SupabaseService.insert('recipes', recipeData);
      return Recipe.fromJson(result.first);
    } catch (e) {
      throw Exception('Failed to create recipe: $e');
    }
  }

  static Future<Recipe> updateRecipe(String id, Map<String, dynamic> updates) async {
    try {
      updates['updated_at'] = DateTime.now().toIso8601String();
      final result = await SupabaseService.update(
        'recipes',
        updates,
        filters: {'id': id},
      );
      return Recipe.fromJson(result.first);
    } catch (e) {
      throw Exception('Failed to update recipe: $e');
    }
  }

  static Future<void> deleteRecipe(String id) async {
    try {
      await SupabaseService.delete('recipes', filters: {'id': id});
    } catch (e) {
      throw Exception('Failed to delete recipe: $e');
    }
  }

  static Future<Recipe> toggleLike(String recipeId, String userId, bool isLiked) async {
    try {
      if (isLiked) {
        await SupabaseConfig.client.from('recipe_likes').delete().match({'recipe_id': recipeId, 'user_id': userId});
      } else {
        await SupabaseConfig.client.from('recipe_likes').insert({'recipe_id': recipeId, 'user_id': userId});
      }
      
      final recipe = await getRecipeById(recipeId);
      return recipe!;
    } catch (e) {
      throw Exception('Failed to toggle like: $e');
    }
  }

  static Future<Recipe> toggleSave(String recipeId, String userId, bool isSaved) async {
    try {
      if (isSaved) {
        await SupabaseConfig.client.from('recipe_saves').delete().match({'recipe_id': recipeId, 'user_id': userId});
      } else {
        await SupabaseConfig.client.from('recipe_saves').insert({'recipe_id': recipeId, 'user_id': userId});
      }
      
      final recipe = await getRecipeById(recipeId);
      return recipe!;
    } catch (e) {
      throw Exception('Failed to toggle save: $e');
    }
  }

  static Future<List<Recipe>> searchRecipes(String query) async {
    try {
      final data = await SupabaseConfig.client
          .from('recipes')
          .select()
          .or('title.ilike.%$query%,description.ilike.%$query%')
          .order('created_at', ascending: false);
      return (data as List).map((json) => Recipe.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to search recipes: $e');
    }
  }
}
