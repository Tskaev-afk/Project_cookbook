
import 'package:flutter/material.dart';

void main() {
  runApp(const CookBookApp());
}

const Color ink = Color(0xFF171717);
const Color muted = Color(0xFF858585);
const Color paper = Color(0xFFFFFFFF);
const Color line = Color(0xFFEEEEEE);

class Recipe {
  String title;
  String category;
  String emoji;
  int minutes;
  List<String> ingredients;
  String instructions;
  bool isFavorite;
  bool isMine;

  Recipe({
    required this.title,
    required this.category,
    required this.emoji,
    required this.minutes,
    required this.ingredients,
    required this.instructions,
    this.isFavorite = false,
    this.isMine = false,
  });
}

class ShoppingItem {
  String name;
  bool checked;

  ShoppingItem(this.name, {this.checked = false});
}

class CookBookApp extends StatelessWidget {
  const CookBookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CookBook',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: paper,
        colorScheme: ColorScheme.fromSeed(
          seedColor: ink,
          surface: paper,
        ),
        fontFamily: 'Roboto',
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;
  String category = 'Все';
  String search = '';

  final searchController = TextEditingController();

  final List<String> categories = [
    'Все',
    'Завтраки',
    'Обеды',
    'Ужины',
    'Десерты',
    'Напитки',
  ];

  final List<Recipe> recipes = [
    Recipe(
      title: 'Панкейки',
      category: 'Завтраки',
      emoji: '🥞',
      minutes: 20,
      ingredients: [
        '2 яйца',
        '200 мл молока',
        '150 г муки',
        '2 ст. л. сахара',
        '1 ч. л. разрыхлителя',
        'Щепотка соли',
      ],
      instructions:
          '1. Смешай яйца, молоко и сахар.\n\n'
          '2. Добавь муку, соль и разрыхлитель.\n\n'
          '3. Перемешай до однородной массы.\n\n'
          '4. Обжаривай небольшие панкейки на сковороде с двух сторон.',
    ),
    Recipe(
      title: 'Паста с томатами',
      category: 'Обеды',
      emoji: '🍝',
      minutes: 25,
      ingredients: [
        '200 г пасты',
        '2 помидора',
        '2 зубчика чеснока',
        'Оливковое масло',
        'Соль',
        'Базилик',
      ],
      instructions:
          '1. Отвари пасту до готовности.\n\n'
          '2. Нарежь помидоры и чеснок.\n\n'
          '3. Обжарь чеснок на масле, добавь помидоры.\n\n'
          '4. Добавь пасту и перемешай с соусом.\n\n'
          '5. Укрась базиликом.',
    ),
    Recipe(
      title: 'Сырники',
      category: 'Завтраки',
      emoji: '🧀',
      minutes: 30,
      ingredients: [
        '400 г творога',
        '1 яйцо',
        '3 ст. л. муки',
        '2 ст. л. сахара',
        'Ваниль',
      ],
      instructions:
          '1. Разомни творог вилкой.\n\n'
          '2. Добавь яйцо, сахар и муку.\n\n'
          '3. Сформируй небольшие сырники.\n\n'
          '4. Обжарь на сковороде до золотистой корочки.',
    ),
    Recipe(
      title: 'Овощной салат',
      category: 'Ужины',
      emoji: '🥗',
      minutes: 15,
      ingredients: [
        '2 огурца',
        '2 помидора',
        '1 болгарский перец',
        'Оливковое масло',
        'Соль',
      ],
      instructions:
          '1. Нарежь все овощи.\n\n'
          '2. Смешай в большой миске.\n\n'
          '3. Добавь масло и соль.\n\n'
          '4. Аккуратно перемешай.',
    ),
    Recipe(
      title: 'Шоколадный кекс',
      category: 'Десерты',
      emoji: '🍫',
      minutes: 40,
      ingredients: [
        '150 г муки',
        '100 г сахара',
        '2 яйца',
        '100 мл молока',
        '30 г какао',
        '1 ч. л. разрыхлителя',
      ],
      instructions:
          '1. Смешай сухие ингредиенты.\n\n'
          '2. Добавь яйца и молоко.\n\n'
          '3. Перемешай тесто.\n\n'
          '4. Перелей в форму и выпекай до готовности.',
    ),
    Recipe(
      title: 'Клубничный смузи',
      category: 'Напитки',
      emoji: '🍓',
      minutes: 5,
      ingredients: [
        '150 г клубники',
        '1 банан',
        '200 мл молока',
        'Мёд по вкусу',
      ],
      instructions:
          '1. Помой клубнику.\n\n'
          '2. Нарежь банан.\n\n'
          '3. Положи всё в блендер.\n\n'
          '4. Добавь молоко и взбей до однородности.',
    ),
  ];

  final List<ShoppingItem> shopping = [];

  List<Recipe> get visibleRecipes {
    return recipes.where((r) {
      final matchesSearch =
          r.title.toLowerCase().contains(search.toLowerCase());

      final matchesCategory =
          category == 'Все' || r.category == category;

      final matchesTab = tab != 1 || r.isFavorite;

      return matchesSearch && matchesCategory && matchesTab;
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void toggleFavorite(Recipe recipe) {
    setState(() {
      recipe.isFavorite = !recipe.isFavorite;
    });
  }

  void addIngredients(Recipe recipe) {
    setState(() {
      for (final ingredient in recipe.ingredients) {
        final exists = shopping.any(
          (item) => item.name.toLowerCase() ==
              ingredient.toLowerCase(),
        );

        if (!exists) {
          shopping.add(ShoppingItem(ingredient));
        }
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Ингредиенты добавлены в покупки'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void showRecipe(Recipe recipe) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: paper,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, updateSheet) {
            return DraggableScrollableSheet(
              expand: false,
              initialChildSize: 0.85,
              maxChildSize: 0.95,
              minChildSize: 0.55,
              builder: (context, controller) {
                return ListView(
                  controller: controller,
                  padding: const EdgeInsets.all(24),
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: line,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),
                    Center(
                      child: Text(
                        recipe.emoji,
                        style: const TextStyle(fontSize: 76),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      recipe.title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Center(
                      child: Text(
                        '${recipe.category}  ·  ${recipe.minutes} минут',
                        style: const TextStyle(color: muted),
                      ),
                    ),
                    const SizedBox(height: 28),
                    const Text(
                      'ИНГРЕДИЕНТЫ',
                      style: TextStyle(
                        fontSize: 13,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...recipe.ingredients.map(
                      (item) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 7),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.circle,
                              size: 7,
                              color: ink,
                            ),
                            const SizedBox(width: 12),
                            Expanded(child: Text(item)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),
                    const Text(
                      'ПРИГОТОВЛЕНИЕ',
                      style: TextStyle(
                        fontSize: 13,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      recipe.instructions,
                      style: const TextStyle(
                        fontSize: 15,
                        height: 1.8,
                        color: Color(0xFF444444),
                      ),
                    ),
                    const SizedBox(height: 28),
                    SizedBox(
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          addIngredients(recipe);
                          Navigator.pop(context);
                        },
                        icon: const Icon(Icons.shopping_bag_outlined),
                        label: const Text('Добавить в список покупок'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ink,
                          foregroundColor: paper,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                  ],
                );
              },
            );
          },
        );
      },
    );
  }

  void addRecipe() {
    final titleController = TextEditingController();
    final ingredientsController = TextEditingController();
    final instructionsController = TextEditingController();
    final minutesController = TextEditingController(text: '20');

    String selectedCategory = 'Завтраки';
    String selectedEmoji = '🍽️';

    final emojis = ['🍽️', '🍳', '🥗', '🍝', '🍰', '🍓', '🍕', '🥑'];

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, updateDialog) {
            return AlertDialog(
              backgroundColor: paper,
              title: const Text(
                'Новый рецепт',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              content: SizedBox(
                width: 400,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        controller: titleController,
                        decoration: const InputDecoration(
                          labelText: 'Название блюда',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 15),
                      DropdownButtonFormField<String>(
                        value: selectedCategory,
                        decoration: const InputDecoration(
                          labelText: 'Категория',
                          border: OutlineInputBorder(),
                        ),
                        items: categories
                            .where((c) => c != 'Все')
                            .map((c) => DropdownMenuItem(
                                  value: c,
                                  child: Text(c),
                                ))
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            updateDialog(() {
                              selectedCategory = value;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 15),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Иконка блюда',
                          style: TextStyle(color: muted),
                        ),
                      ),
                      Wrap(
                        spacing: 8,
                        children: emojis.map((emoji) {
                          return ChoiceChip(
                            label: Text(
                              emoji,
                              style: const TextStyle(fontSize: 20),
                            ),
                            selected: selectedEmoji == emoji,
                            onSelected: (_) {
                              updateDialog(() {
                                selectedEmoji = emoji;
                              });
                            },
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 15),
                      TextField(
                        controller: minutesController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Время приготовления (мин)',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 15),
                      TextField(
                        controller: ingredientsController,
                        maxLines: 4,
                        decoration: const InputDecoration(
                          labelText: 'Ингредиенты',
                          hintText: 'Мука, яйца, молоко...',
                          helperText: 'Разделяй ингредиенты запятыми',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 15),
                      TextField(
                        controller: instructionsController,
                        maxLines: 5,
                        decoration: const InputDecoration(
                          labelText: 'Приготовление',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text(
                    'Отмена',
                    style: TextStyle(color: muted),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    final ingredients = ingredientsController.text
                        .split(',')
                        .map((s) => s.trim())
                        .where((s) => s.isNotEmpty)
                        .toList();

                    final minutes =
                        int.tryParse(minutesController.text) ?? 20;

                    if (titleController.text.trim().isEmpty ||
                        ingredients.isEmpty ||
                        instructionsController.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Заполни название, ингредиенты и рецепт'),
                        ),
                      );
                      return;
                    }

                    setState(() {
                      recipes.insert(
                        0,
                        Recipe(
                          title: titleController.text.trim(),
                          category: selectedCategory,
                          emoji: selectedEmoji,
                          minutes: minutes > 0 ? minutes : 20,
                          ingredients: ingredients,
                          instructions:
                              instructionsController.text.trim(),
                          isMine: true,
                        ),
                      );

                      tab = 0;
                      category = 'Все';
                      search = '';
                      searchController.clear();
                    });

                    Navigator.pop(dialogContext);
                    ScaffoldMessenger.of(this.context).showSnackBar(
                      const SnackBar(
                        content: Text('Твой рецепт сохранён!'),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ink,
                    foregroundColor: paper,
                  ),
                  child: const Text('Сохранить'),
                ),
              ],
            );
          },
        );
      },
    ).then((_) {
      titleController.dispose();
      ingredientsController.dispose();
      instructionsController.dispose();
      minutesController.dispose();
    });
  }

  void addShoppingItem() {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: paper,
          title: const Text('Добавить покупку'),
          content: TextField(
            controller: controller,
            autofocus: true,
            decoration: const InputDecoration(
              hintText: 'Например, молоко',
              border: OutlineInputBorder(),
            ),
            onSubmitted: (_) {
              final value = controller.text.trim();
              if (value.isNotEmpty) {
                setState(() {
                  shopping.add(ShoppingItem(value));
                });
                Navigator.pop(dialogContext);
              }
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Отмена'),
            ),
            ElevatedButton(
              onPressed: () {
                final value = controller.text.trim();
                if (value.isNotEmpty) {
                  setState(() {
                    shopping.add(ShoppingItem(value));
                  });
                }
                Navigator.pop(dialogContext);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: ink,
                foregroundColor: paper,
              ),
              child: const Text('Добавить'),
            ),
          ],
        );
      },
    ).then((_) => controller.dispose());
  }

  Widget recipeCard(Recipe recipe) {
    return InkWell(
      onTap: () => showRecipe(recipe),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: line),
          borderRadius: BorderRadius.circular(16),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 125,
              width: double.infinity,
              color: const Color(0xFFF6F6F6),
              child: Stack(
                children: [
                  Center(
                    child: Text(
                      recipe.emoji,
                      style: const TextStyle(fontSize: 58),
                    ),
                  ),
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      decoration: const BoxDecoration(
                        color: paper,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        visualDensity: VisualDensity.compact,
                        icon: Icon(
                          recipe.isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: recipe.isFavorite ? Colors.red : ink,
                        ),
                        onPressed: () => toggleFavorite(recipe),
                      ),
                    ),
                  ),
                  if (recipe.isMine)
                    Positioned(
                      left: 8,
                      top: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: ink,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'МОЙ РЕЦЕПТ',
                          style: TextStyle(
                            color: paper,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recipe.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    '${recipe.category} · ${recipe.minutes} мин.',
                    style: const TextStyle(
                      fontSize: 11,
                      color: muted,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget recipePage() {
    final list = visibleRecipes;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'COOKBOOK',
                        style: TextStyle(
                          fontSize: 11,
                          letterSpacing: 3,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 7),
                      Text(
                        'Вкус начинается здесь.',
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    onPressed: addRecipe,
                    icon: const Icon(Icons.add_circle_outline, size: 30),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              TextField(
                controller: searchController,
                onChanged: (value) => setState(() => search = value),
                decoration: InputDecoration(
                  hintText: 'Найти рецепт...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: search.isNotEmpty
                      ? IconButton(
                          onPressed: () {
                            searchController.clear();
                            setState(() => search = '');
                          },
                          icon: const Icon(Icons.close),
                        )
                      : null,
                  filled: true,
                  fillColor: const Color(0xFFF6F6F6),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(13),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'КАТЕГОРИИ',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final item = categories[index];
                    final selected = category == item;

                    return ChoiceChip(
                      label: Text(item),
                      selected: selected,
                      onSelected: (_) {
                        setState(() => category = item);
                      },
                      selectedColor: ink,
                      backgroundColor: paper,
                      side: BorderSide(
                        color: selected ? ink : line,
                      ),
                      labelStyle: TextStyle(
                        color: selected ? paper : ink,
                        fontSize: 12,
                      ),
                      showCheckmark: false,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                tab == 1 ? 'ИЗБРАННОЕ' : 'ВСЕ РЕЦЕПТЫ',
                style: const TextStyle(
                  fontSize: 11,
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${list.length} рецептов',
                style: const TextStyle(
                  color: muted,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: list.isEmpty
              ? emptyState(
                  'Рецепты не найдены',
                  'Попробуй изменить поиск или категорию.',
                  Icons.menu_book_outlined,
                )
              : GridView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  gridDelegate:
                      const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 230,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    mainAxisExtent: 210,
                  ),
                  itemCount: list.length,
                  itemBuilder: (context, index) =>
                      recipeCard(list[index]),
                ),
        ),
      ],
    );
  }

  Widget shoppingPage() {
    final done = shopping.where((item) => item.checked).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 25, 20, 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'МОЙ СПИСОК',
                    style: TextStyle(
                      fontSize: 11,
                      letterSpacing: 2,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Покупки',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              IconButton(
                onPressed: addShoppingItem,
                icon: const Icon(Icons.add_circle_outline, size: 30),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF6F6F6),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Выполнено: $done из ${shopping.length}',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      shopping.removeWhere((item) => item.checked);
                    });
                  },
                  child: const Text(
                    'Очистить готовое',
                    style: TextStyle(color: muted, fontSize: 11),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: shopping.isEmpty
              ? emptyState(
                  'Пока ничего нет',
                  'Добавь продукты вручную или из рецепта.',
                  Icons.shopping_basket_outlined,
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                  itemCount: shopping.length,
                  itemBuilder: (context, index) {
                    final item = shopping[index];

                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      decoration: BoxDecoration(
                        border: Border.all(color: line),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: CheckboxListTile(
                        value: item.checked,
                        onChanged: (value) {
                          setState(() {
                            item.checked = value ?? false;
                          });
                        },
                        title: Text(
                          item.name,
                          style: TextStyle(
                            decoration: item.checked
                                ? TextDecoration.lineThrough
                                : null,
                            color: item.checked ? muted : ink,
                          ),
                        ),
                        activeColor: ink,
                        secondary: IconButton(
                          onPressed: () {
                            setState(() {
                              shopping.removeAt(index);
                            });
                          },
                          icon: const Icon(
                            Icons.close,
                            color: muted,
                            size: 19,
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget emptyState(String title, String subtitle, IconData icon) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: muted),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(color: muted, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: tab == 2 ? shoppingPage() : recipePage(),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: paper,
          border: Border(top: BorderSide(color: line)),
        ),
        child: BottomNavigationBar(
          currentIndex: tab,
          onTap: (value) {
            setState(() {
              tab = value;
              if (value == 2) {
                search = '';
                category = 'Все';
                searchController.clear();
              }
            });
          },
          backgroundColor: paper,
          selectedItemColor: ink,
          unselectedItemColor: muted,
          selectedFontSize: 11,
          unselectedFontSize: 11,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.menu_book_outlined),
              activeIcon: Icon(Icons.menu_book),
              label: 'Рецепты',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border),
              activeIcon: Icon(Icons.favorite),
              label: 'Избранное',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag_outlined),
              activeIcon: Icon(Icons.shopping_bag),
              label: 'Покупки',
            ),
          ],
        ),
      ),
    );
  }
}
