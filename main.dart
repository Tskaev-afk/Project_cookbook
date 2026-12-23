import 'package:flutter/material.dart';

void main() {
  runApp(const CookBookApp());
}

class Recipe {
  final String id;
  final String title;
  final String category;
  final String image;
  final String description;
  final List<String> ingredients;
  final List<String> steps;

  Recipe({
    required this.id,
    required this.title,
    required this.category,
    required this.image,
    required this.description,
    required this.ingredients,
    required this.steps,
  });
}

class ShoppingItem {
  String name;
  bool checked;

  ShoppingItem(this.name, {this.checked = false});
}

final List<Recipe> initialRecipes = [
  Recipe(
    id: '1',
    title: 'Панкейки',
    category: 'Завтраки',
    image: 'https://images.unsplash.com/photo-1528207776546-365bb710ee93?w=800',
    description: 'Пышные и нежные панкейки для вкусного завтрака.',
    ingredients: [
      'Молоко — 200 мл',
      'Мука — 150 г',
      'Яйцо — 1 шт.',
      'Сахар — 2 ст. л.',
    ],
    steps: [
      'Смешайте яйцо, молоко и сахар.',
      'Добавьте муку.',
      'Перемешайте тесто.',
      'Приготовьте панкейки на сковороде.',
    ],
  ),
  Recipe(
    id: '2',
    title: 'Паста с сыром',
    category: 'Обед',
    image: 'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?w=800',
    description: 'Вкусная паста с нежным сырным соусом.',
    ingredients: ['Макароны — 200 г', 'Сыр — 100 г', 'Молоко — 100 мл'],
    steps: [
      'Отварите макароны.',
      'Нагрейте молоко.',
      'Добавьте сыр.',
      'Смешайте соус с макаронами.',
    ],
  ),
  Recipe(
    id: '3',
    title: 'Сырники',
    category: 'Завтраки',
    image: 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=800',
    description: 'Домашние сырники из творога.',
    ingredients: [
      'Творог — 300 г',
      'Яйцо — 1 шт.',
      'Мука — 3 ст. л.',
      'Сахар — 2 ст. л.',
    ],
    steps: [
      'Разомните творог.',
      'Добавьте яйцо, сахар и муку.',
      'Сформируйте сырники.',
      'Приготовьте до золотистой корочки.',
    ],
  ),
  Recipe(
    id: '4',
    title: 'Овощной салат',
    category: 'Обед',
    image: 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=800',
    description: 'Свежий и лёгкий салат из овощей.',
    ingredients: [
      'Огурец — 1 шт.',
      'Помидор — 2 шт.',
      'Зелень',
      'Оливковое масло',
    ],
    steps: [
      'Нарежьте овощи.',
      'Добавьте зелень.',
      'Заправьте маслом.',
      'Перемешайте салат.',
    ],
  ),
  Recipe(
    id: '5',
    title: 'Шоколадный кекс',
    category: 'Десерты',
    image: 'https://images.unsplash.com/photo-1606313564200-e75d5e30476c?w=800',
    description: 'Нежный шоколадный десерт.',
    ingredients: [
      'Мука — 150 г',
      'Какао — 2 ст. л.',
      'Сахар — 100 г',
      'Яйца — 2 шт.',
    ],
    steps: [
      'Смешайте сухие ингредиенты.',
      'Добавьте яйца.',
      'Перемешайте тесто.',
      'Выпекайте до готовности.',
    ],
  ),
  Recipe(
    id: '6',
    title: 'Фруктовый смузи',
    category: 'Напитки',
    image: 'https://images.unsplash.com/photo-1502741224143-90386d7f8c82?w=800',
    description: 'Освежающий фруктовый напиток.',
    ingredients: ['Банан — 1 шт.', 'Молоко — 200 мл', 'Йогурт — 100 г'],
    steps: [
      'Очистите банан.',
      'Нарежьте фрукты.',
      'Добавьте молоко и йогурт.',
      'Взбейте блендером.',
    ],
  ),
];

class CookBookApp extends StatefulWidget {
  const CookBookApp({super.key});

  @override
  State<CookBookApp> createState() => _CookBookAppState();
}

class _CookBookAppState extends State<CookBookApp> {
  final List<Recipe> recipes = [...initialRecipes];
  final Set<String> favorites = {};
  final List<ShoppingItem> shopping = [];

  int selectedIndex = 0;

  void toggleFavorite(String id) {
    setState(() {
      if (favorites.contains(id)) {
        favorites.remove(id);
      } else {
        favorites.add(id);
      }
    });
  }

  void addShopping(String name) {
    if (name.trim().isEmpty) return;
    setState(() => shopping.add(ShoppingItem(name.trim())));
  }

  void addIngredients(List<String> ingredients) {
    setState(() {
      for (final item in ingredients) {
        shopping.add(ShoppingItem(item));
      }
    });
  }

  void addRecipe(Recipe recipe) {
    setState(() => recipes.add(recipe));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
        recipes: recipes,
        favorites: favorites,
        onFavorite: toggleFavorite,
        onShopping: addIngredients,
      ),
      FavoritesPage(
        recipes: recipes,
        favorites: favorites,
        onFavorite: toggleFavorite,
        onShopping: addIngredients,
      ),
      ShoppingPage(
        items: shopping,
        onAdd: addShopping,
        onToggle: (index) {
          setState(() => shopping[index].checked = !shopping[index].checked);
        },
        onDelete: (index) {
          setState(() => shopping.removeAt(index));
        },
      ),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CookBook',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.black,
          surface: Colors.white,
        ),
      ),
      home: Scaffold(
        body: IndexedStack(index: selectedIndex, children: pages),
        bottomNavigationBar: NavigationBar(
          selectedIndex: selectedIndex,
          backgroundColor: Colors.white,
          indicatorColor: Colors.grey.shade200,
          onDestinationSelected: (index) {
            setState(() => selectedIndex = index);
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Главная',
            ),
            NavigationDestination(
              icon: Icon(Icons.favorite_border),
              selectedIcon: Icon(Icons.favorite),
              label: 'Избранное',
            ),
            NavigationDestination(
              icon: Icon(Icons.shopping_bag_outlined),
              selectedIcon: Icon(Icons.shopping_bag),
              label: 'Покупки',
            ),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  final List<Recipe> recipes;
  final Set<String> favorites;
  final Function(String) onFavorite;
  final Function(List<String>) onShopping;

  const HomePage({
    super.key,
    required this.recipes,
    required this.favorites,
    required this.onFavorite,
    required this.onShopping,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String search = '';
  String category = 'Все';

  final categories = ['Все', 'Завтраки', 'Обед', 'Десерты', 'Напитки'];

  @override
  Widget build(BuildContext context) {
    final filtered = widget.recipes.where((recipe) {
      final matchesSearch = recipe.title.toLowerCase().contains(
        search.toLowerCase(),
      );
      final matchesCategory = category == 'Все' || recipe.category == category;
      return matchesSearch && matchesCategory;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'CookBook',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddRecipePage(
                    onSave: (recipe) {
                      widget.recipes.add(recipe);
                      setState(() {});
                    },
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Что приготовим сегодня?',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 18),
          TextField(
            onChanged: (value) => setState(() => search = value),
            decoration: InputDecoration(
              hintText: 'Найти рецепт...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.grey.shade100,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 22),
          const Text(
            'Категории',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: categories.map((item) {
                final selected = category == item;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(item),
                    selected: selected,
                    selectedColor: Colors.black,
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : Colors.black,
                    ),
                    onSelected: (_) => setState(() => category = item),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 22),
          const Text(
            'Все рецепты',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          if (filtered.isEmpty)
            const Padding(
              padding: EdgeInsets.all(25),
              child: Center(child: Text('Ничего не найдено')),
            ),
          ...filtered.map(
            (recipe) => RecipeCard(
              recipe: recipe,
              isFavorite: widget.favorites.contains(recipe.id),
              onFavorite: () => widget.onFavorite(recipe.id),
              onTap: () => openRecipe(context, recipe),
            ),
          ),
        ],
      ),
    );
  }

  void openRecipe(BuildContext context, Recipe recipe) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RecipePage(
          recipe: recipe,
          isFavorite: widget.favorites.contains(recipe.id),
          onFavorite: () => widget.onFavorite(recipe.id),
          onShopping: () => widget.onShopping(recipe.ingredients),
        ),
      ),
    );
  }
}

class RecipeCard extends StatelessWidget {
  final Recipe recipe;
  final bool isFavorite;
  final VoidCallback onFavorite;
  final VoidCallback onTap;

  const RecipeCard({
    super.key,
    required this.recipe,
    required this.isFavorite,
    required this.onFavorite,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            RecipeImage(url: recipe.image, width: 112, height: 112),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      recipe.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      recipe.category,
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      recipe.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
            IconButton(
              onPressed: onFavorite,
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? Colors.black : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RecipeImage extends StatelessWidget {
  final String url;
  final double width;
  final double height;

  const RecipeImage({
    super.key,
    required this.url,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      width: width,
      height: height,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return SizedBox(
          width: width,
          height: height,
          child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: width,
          height: height,
          color: Colors.grey.shade200,
          child: const Icon(Icons.restaurant, size: 35),
        );
      },
    );
  }
}

class RecipePage extends StatelessWidget {
  final Recipe recipe;
  final bool isFavorite;
  final VoidCallback onFavorite;
  final VoidCallback onShopping;

  const RecipePage({
    super.key,
    required this.recipe,
    required this.isFavorite,
    required this.onFavorite,
    required this.onShopping,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(recipe.title),
        backgroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: onFavorite,
            icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: RecipeImage(
              url: recipe.image,
              width: double.infinity,
              height: 230,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            recipe.title,
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(recipe.description),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Ингредиенты',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {
                  onShopping();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Добавлено в список покупок')),
                  );
                },
                child: const Text('В покупки'),
              ),
            ],
          ),
          ...recipe.ingredients.map(
            (item) => ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.circle, size: 8),
              title: Text(item),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Приготовление',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ...recipe.steps.asMap().entries.map(
            (entry) => ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                child: Text('${entry.key + 1}'),
              ),
              title: Text(entry.value),
            ),
          ),
        ],
      ),
    );
  }
}

class FavoritesPage extends StatelessWidget {
  final List<Recipe> recipes;
  final Set<String> favorites;
  final Function(String) onFavorite;
  final Function(List<String>) onShopping;

  const FavoritesPage({
    super.key,
    required this.recipes,
    required this.favorites,
    required this.onFavorite,
    required this.onShopping,
  });

  @override
  Widget build(BuildContext context) {
    final items = recipes
        .where((recipe) => favorites.contains(recipe.id))
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Избранное'),
        backgroundColor: Colors.white,
      ),
      body: items.isEmpty
          ? const Center(child: Text('Здесь пока нет избранных рецептов'))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: items.map((recipe) {
                return RecipeCard(
                  recipe: recipe,
                  isFavorite: true,
                  onFavorite: () => onFavorite(recipe.id),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => RecipePage(
                          recipe: recipe,
                          isFavorite: true,
                          onFavorite: () => onFavorite(recipe.id),
                          onShopping: () => onShopping(recipe.ingredients),
                        ),
                      ),
                    );
                  },
                );
              }).toList(),
            ),
    );
  }
}

class ShoppingPage extends StatelessWidget {
  final List<ShoppingItem> items;
  final Function(String) onAdd;
  final Function(int) onToggle;
  final Function(int) onDelete;

  const ShoppingPage({
    super.key,
    required this.items,
    required this.onAdd,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final input = TextEditingController();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Список покупок'),
        backgroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: input,
                    decoration: InputDecoration(
                      hintText: 'Добавить продукт...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onSubmitted: (value) {
                      onAdd(value);
                      input.clear();
                    },
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    onAdd(input.text);
                    input.clear();
                  },
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
          ),
          Expanded(
            child: items.isEmpty
                ? const Center(child: Text('Список пока пуст'))
                : ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return CheckboxListTile(
                        value: item.checked,
                        activeColor: Colors.black,
                        title: Text(
                          item.name,
                          style: TextStyle(
                            decoration: item.checked
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                        onChanged: (_) => onToggle(index),
                        secondary: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () => onDelete(index),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class AddRecipePage extends StatefulWidget {
  final Function(Recipe) onSave;

  const AddRecipePage({super.key, required this.onSave});

  @override
  State<AddRecipePage> createState() => _AddRecipePageState();
}

class _AddRecipePageState extends State<AddRecipePage> {
  final title = TextEditingController();
  final description = TextEditingController();
  final image = TextEditingController();
  final ingredients = TextEditingController();
  final steps = TextEditingController();

  String category = 'Завтраки';

  final categories = ['Завтраки', 'Обед', 'Десерты', 'Напитки'];

  @override
  void dispose() {
    title.dispose();
    description.dispose();
    image.dispose();
    ingredients.dispose();
    steps.dispose();
    super.dispose();
  }

  void save() {
    if (title.text.trim().isEmpty ||
        ingredients.text.trim().isEmpty ||
        steps.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Заполни название, ингредиенты и шаги')),
      );
      return;
    }

    widget.onSave(
      Recipe(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title.text.trim(),
        category: category,
        image: image.text.trim().isEmpty
            ? 'https://images.unsplash.com/photo-1546549032-9571cd6b27df?w=800'
            : image.text.trim(),
        description: description.text.trim(),
        ingredients: ingredients.text
            .split('\n')
            .where((item) => item.trim().isNotEmpty)
            .toList(),
        steps: steps.text
            .split('\n')
            .where((item) => item.trim().isNotEmpty)
            .toList(),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Новый рецепт'),
        backgroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'Название рецепта',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: title,
            decoration: const InputDecoration(
              hintText: 'Например, домашняя пицца',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          const Text('Описание', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          TextField(
            controller: description,
            decoration: const InputDecoration(
              hintText: 'Коротко о блюде',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Ссылка на фотографию',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: image,
            decoration: const InputDecoration(
              hintText: 'https://...',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Категория',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: category,
            decoration: const InputDecoration(border: OutlineInputBorder()),
            items: categories.map((item) {
              return DropdownMenuItem(value: item, child: Text(item));
            }).toList(),
            onChanged: (value) {
              if (value != null) setState(() => category = value);
            },
          ),
          const SizedBox(height: 16),
          const Text(
            'Ингредиенты',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: ingredients,
            maxLines: 5,
            decoration: const InputDecoration(
              hintText: 'Каждый ингредиент с новой строки',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Приготовление',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: steps,
            maxLines: 5,
            decoration: const InputDecoration(
              hintText: 'Каждый шаг с новой строки',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: save,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
              ),
              child: const Text('Сохранить рецепт'),
            ),
          ),
        ],
      ),
    );
  }
}
