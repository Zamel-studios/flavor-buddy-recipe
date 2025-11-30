import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

/// SharedPreferences Helper Class
/// Handles all data persistence for the app
class PrefsHelper {
  // Keys for storing data
  static const String _favoritesKey = 'favorite_recipes_ids';
  static const String _shoppingListKey = 'shopping_list_items';
  static const String _todaysRecipeKey = 'todays_recipe_id';
  static const String _todaysRecipeDateKey = 'todays_recipe_date';
  
  // ==================== FAVORITES ====================
  
  /// Get all favorite recipe IDs from SharedPreferences
  static Future<Set<int>> getFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final List<String>? favoritesList = prefs.getStringList(_favoritesKey);
      
      if (favoritesList == null || favoritesList.isEmpty) {
        return <int>{};
      }
      
      return favoritesList.map((id) => int.parse(id)).toSet();
    } catch (e) {
      print('Error loading favorites: $e');
      return <int>{};
    }
  }
  
  /// Save favorite recipe IDs to SharedPreferences
  static Future<bool> saveFavorites(Set<int> favorites) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final List<String> favoritesList = favorites.map((id) => id.toString()).toList();
      return await prefs.setStringList(_favoritesKey, favoritesList);
    } catch (e) {
      print('Error saving favorites: $e');
      return false;
    }
  }
  
  /// Toggle a recipe's favorite status
  static Future<bool> toggleFavorite(int recipeId) async {
    try {
      final favorites = await getFavorites();
      
      if (favorites.contains(recipeId)) {
        favorites.remove(recipeId);
      } else {
        favorites.add(recipeId);
      }
      
      return await saveFavorites(favorites);
    } catch (e) {
      print('Error toggling favorite: $e');
      return false;
    }
  }
  
  /// Check if a recipe is favorited
  static Future<bool> isFavorite(int recipeId) async {
    final favorites = await getFavorites();
    return favorites.contains(recipeId);
  }
  
  // ==================== SHOPPING LIST ====================
  
  /// Get shopping list from SharedPreferences
  static Future<List<Map<String, dynamic>>> getShoppingList() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? listJson = prefs.getString(_shoppingListKey);
      
      if (listJson == null || listJson.isEmpty) {
        return _getDefaultShoppingList();
      }
      
      final List<dynamic> decoded = json.decode(listJson);
      return decoded.map((item) => Map<String, dynamic>.from(item)).toList();
    } catch (e) {
      print('Error loading shopping list: $e');
      return _getDefaultShoppingList();
    }
  }
  
  /// Save shopping list to SharedPreferences
  static Future<bool> saveShoppingList(List<Map<String, dynamic>> list) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String listJson = json.encode(list);
      return await prefs.setString(_shoppingListKey, listJson);
    } catch (e) {
      print('Error saving shopping list: $e');
      return false;
    }
  }
  
  /// Default shopping list items
  static List<Map<String, dynamic>> _getDefaultShoppingList() {
    return [
      {'item': 'Eggs (dozen)', 'checked': false, 'category': 'Dairy'},
      {'item': 'Milk (1L)', 'checked': false, 'category': 'Dairy'},
      {'item': 'All-purpose flour', 'checked': false, 'category': 'Baking'},
    ];
  }
  
  // ==================== TODAY'S RECIPE ====================
  
  /// Get today's recipe ID
  static Future<int?> getTodaysRecipe() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? today = _getTodayString();
      final String? savedDate = prefs.getString(_todaysRecipeDateKey);
      
      // Check if it's a new day
      if (savedDate != today) {
        // New day, clear today's recipe
        return null;
      }
      
      return prefs.getInt(_todaysRecipeKey);
    } catch (e) {
      print('Error loading today\'s recipe: $e');
      return null;
    }
  }
  
  /// Save today's recipe
  static Future<bool> saveTodaysRecipe(int recipeId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String today = _getTodayString();
      
      await prefs.setInt(_todaysRecipeKey, recipeId);
      await prefs.setString(_todaysRecipeDateKey, today);
      
      return true;
    } catch (e) {
      print('Error saving today\'s recipe: $e');
      return false;
    }
  }
  
  /// Get today's date as string (YYYY-MM-DD)
  static String _getTodayString() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }
  
  // ==================== CLEAR ALL DATA ====================
  
  /// Clear all app data (for testing or reset)
  static Future<bool> clearAllData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.clear();
    } catch (e) {
      print('Error clearing data: $e');
      return false;
    }
  }
}