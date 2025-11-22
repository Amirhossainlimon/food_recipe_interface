import 'package:flutter/material.dart';
import 'recipe_service.dart';
import 'recipe.dart';

class RecipeScreen extends StatefulWidget {
  const RecipeScreen({super.key});

  @override
  State<RecipeScreen> createState() => _RecipeScreenState();
}

class _RecipeScreenState extends State<RecipeScreen> {
  late Future<List<Recipe>> recipes;

  @override
  void initState() {
    super.initState();
    recipes = RecipeService().loadRecipes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Foody Hub"),
      backgroundColor:Colors.pinkAccent ,
      ),
      body: FutureBuilder(
        future: recipes,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          final recipeList = snapshot.data!;

          return ListView.builder(
            itemCount: recipeList.length,
            itemBuilder: (context, index) {
              return Card(
                child: ListTile(
                  title: Text(recipeList[index].title),
                  subtitle: Text("Ingredients count: ${recipeList[index].ingredients.length}"),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
