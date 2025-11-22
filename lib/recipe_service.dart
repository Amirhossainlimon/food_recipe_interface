import 'dart:convert';
import 'package:flutter/services.dart';
import 'recipe.dart';

class RecipeService {

  Future<List<Recipe>> loadRecipes() async {
    final data = await rootBundle.loadString("assets/recipe.json");
    final jsonMap = jsonDecode(data);

    return (jsonMap['recipes'] as List)
        .map((e) => Recipe.fromJson(e))
        .toList();
  }
}
