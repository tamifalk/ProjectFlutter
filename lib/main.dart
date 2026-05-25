import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipe App',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const RecipeHomeScreen(),
    );
  }
}

class RecipeHomeScreen extends StatefulWidget {
  const RecipeHomeScreen({super.key});

  @override
  State<RecipeHomeScreen> createState() => _RecipeHomeScreenState();
}

class _RecipeHomeScreenState extends State<RecipeHomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  List _recipes = [];
  bool _isLoading = false;

  Future<void> fetchRecipes(String mealType) async {
    if (mealType.isEmpty) return;

    setState(() {
      _isLoading = true;
    });

    final url = Uri.parse('https://www.themealdb.com/api/json/v1/1/search.php?s=$mealType');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          _recipes = data['meals'] ?? [];
          _isLoading = false;
        });
      } else {
        throw Exception('Error loading data');
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('An error occurred: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe Search 🍳'),
        centerTitle: true,
        backgroundColor: Colors.amber,
      ),
      body: Center(
        child: Container(
          width: 390, // התאמה לגודל מובייל
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: _searchController,
                textAlign: TextAlign.left,
                decoration: InputDecoration(
                  hintText: 'Enter meal type... (e.g., chicken)',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  fetchRecipes(_searchController.text);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('Search Recipe', style: TextStyle(fontSize: 16)),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : _recipes.isEmpty
                        ? const Center(child: Text('No recipes found or no search performed yet'))
                        : ListView.builder(
                            itemCount: _recipes.length,
                            itemBuilder: (context, index) {
                              final recipe = _recipes[index];
                              return Card(
                                margin: const EdgeInsets.symmetric(vertical: 8),
                                child: ListTile(
                                  leading: Image.network(
                                    recipe['strMealThumb'],
                                    width: 50,
                                    height: 50,
                                    fit: BoxFit.cover,
                                  ),
                                  title: Text(recipe['strMeal'], style: const TextStyle(fontWeight: FontWeight.bold)),
                                  subtitle: Text(recipe['strCategory'] ?? ''),
                                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => RecipeDetailScreen(recipe: recipe),
                                      ),
                                    );
                                  },
                                ),
                              );
                            },
                          ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// מסך חדש לחלוטין שמציג את פרטי המתכון הנבחר
class RecipeDetailScreen extends StatelessWidget {
  final Map recipe;

  const RecipeDetailScreen({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(recipe['strMeal']),
        backgroundColor: Colors.amber,
      ),
      body: Center(
        child: Container(
          width: 390, // שמירה על גודל מובייל גם במסך החדש
          child: SingleChildScrollView( // מאפשר גלילה למטה אם ההוראות ארוכות
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // תמונת המתכון הגדולה
                Image.network(
                  recipe['strMealThumb'],
                  height: 250,
                  fit: BoxFit.cover,
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // שם הקטגוריה
                      Text(
                        'Category: ${recipe['strCategory'] ?? 'General'}',
                        style: const TextStyle(fontSize: 18, fontStyle: FontStyle.italic, color: Colors.grey),
                        textAlign: TextAlign.left,
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Instructions:',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.orange),
                        textAlign: TextAlign.left,
                      ),
                      const SizedBox(height: 8),
                      // הוראות ההכנה שמגיעות מה-API
                      Text(
                        recipe['strInstructions'] ?? 'No instructions available for this recipe.',
                        style: const TextStyle(fontSize: 16, height: 1.5),
                        textAlign: TextAlign.left,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}