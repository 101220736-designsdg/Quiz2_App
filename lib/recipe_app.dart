import 'package:flutter/material.dart';
import 'data/recipes.dart';
import 'models/recipe.dart';
import 'screens/recipes_screen.dart';
import 'screens/result_screen.dart';

class RecipeApp extends StatefulWidget {
  const RecipeApp({super.key});

  @override
  State<RecipeApp> createState() => _RecipeAppState();
}

class _RecipeAppState extends State<RecipeApp> {
  String currentScreen = "recipes-screen";

  // selectedRatings is initially filled with empty strings because the rating is not yet given.
  List<String> selectedRatings = List.filled(recipes.length, "");

  String topRecipeName() {
    int bestValue = -1;
    String bestName = "";

    for (int i = 0; i < recipes.length; i++) {
      if (selectedRatings[i].isNotEmpty) {
        int value = emojiToValue[selectedRatings[i]]!;
        if (value > bestValue) {
          bestValue = value;
          bestName = recipes[i].recipeName;
        }
      }
    }
    return bestName.isEmpty ? "No ratings yet" : bestName;
  }

  void _restart() {
    setState(() {
      selectedRatings = List.filled(recipes.length, "");
      currentScreen = "recipes-screen";
    });
  }

  double get averageRating {
    int total = 0;
    int count = 0;

    for (var emoji in selectedRatings) {
      if (emojiToValue.containsKey(emoji)) {
        total += emojiToValue[emoji]!;
        count++;
      }
    }

    return count == 0 ? 0.0 : total / count;
  }

  void _submit() {
    setState(() {
      currentScreen = 'result';
    });
  }

  void _selectRating(int index, String rating) {
    setState(() {
      selectedRatings[index] = rating;
      print(selectedRatings); // For debugging
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget screenWidget;

    if (currentScreen == 'recipes-screen') {
      screenWidget = RecipesScreen(
        onSelectRating: _selectRating,
        onSubmit: _submit,
      );
    } else {
      screenWidget = ResultScreen(
        topRecipeName: topRecipeName(),
        averageRating: averageRating,
        onRestart: _restart,
      );
    }

    return Scaffold(body: screenWidget);
  }
}
