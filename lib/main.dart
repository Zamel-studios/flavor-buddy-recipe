import 'package:flutter/material.dart';
import 'package:recipe_app/recipies.dart';
import 'package:recipe_app/today_recipie.dart';
import 'dart:math' as math;
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
// import 'package:recipe_app/daily_recipe.dart';

// ============================================
// 📝 EDIT THIS SECTION TO CUSTOMIZE YOUR APP
// ============================================

// App Configuration
const String APP_NAME = "Delicious Recipes";
const String APP_SUBTITLE = "Cook like a real chef";
const String APP_ICON = "🍳";
const Color PRIMARY_COLOR = Colors.deepOrange;
const Color SECONDARY_COLOR = Colors.amber;
const String APP_DESCRIPTION = "Your favorite recipes collection";

// Recipe Data - Now supports up to 16 ingredients and 20 recipes
// Data is imported from recipies.dart

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize SharedPreferences
  await SharedPreferences.getInstance();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  // Recipe Data - Now supports up to 16 ingredients and 20 recipes
  // Data is imported from recipies.dart// Recipe Data - Now supports up to 16 ingredients and 20 recipes
  // Data is imported from recipies.dart// Recipe Data - Now supports up to 16 ingredients and 20 recipes
  // Data is imported from recipies.dart// Recipe Data - Now supports up to 16 ingredients and 20 recipes
  // Data is imported from recipies.dart// Recipe Data - Now supports up to 16 ingredients and 20 recipes
  // Data is imported from recipies.dart// Recipe Data - Now supports up to 16 ingredients and 20 recipes
  // Data is imported from recipies.dart// Recipe Data - Now supports up to 16 ingredients and 20 recipes
  // Data is imported from recipies.dart// Recipe Data - Now supports up to 16 ingredients and 20 recipes
  // Data is imported from recipies.dart
  Widget build(BuildContext context) {
    return MaterialApp(
      title: APP_NAME,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: PRIMARY_COLOR,
        colorScheme: ColorScheme.fromSeed(
          seedColor: PRIMARY_COLOR,
          secondary: SECONDARY_COLOR,
        ),
        useMaterial3: true,
      ),
      home: MainNavigationScreen(),
    );
  }
}

// Recipe Data - Now supports up to 16 ingredients and 20 recipes
// Data is imported from recipies.dart// Recipe Data - Now supports up to 16 ingredients and 20 recipes
// Data is imported from recipies.dart// Recipe Data - Now supports up to 16 ingredients and 20 recipes
// Data is imported from recipies.dart

// Recipe Data - Now supports up to 16 ingredients and 20 recipes
// Data is imported from recipies.dart
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  _MainNavigationScreenState createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    RecipeListScreen(),
    TodaysRecipeScreen(recipes: RECIPES),
    MyFavoriteScreenCustomized(),
    ShoppingListScreen(),
    CookingTipsScreen(),
    // ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
    bottomNavigationBar: Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: PRIMARY_COLOR,
        unselectedItemColor: Colors.grey,
        selectedFontSize: 12,
        unselectedFontSize: 11,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant_menu),
            label: 'Recipes',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.auto_awesome),
            label: 'Daily',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Shopping',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.lightbulb), label: 'Tips'),
          // BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
      ),
    );
  }
}

class RecipeListScreen extends StatefulWidget {
  const RecipeListScreen({super.key});

  @override
  _RecipeListScreenState createState() => _RecipeListScreenState();
}

class _RecipeListScreenState extends State<RecipeListScreen>
    with TickerProviderStateMixin {
  String searchQuery = '';
  String selectedCategory = 'All';
  // late AnimationController _animationController;
  // late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    // _animationController = AnimationController(
    //   vsync: this,
    //   duration: Duration(milliseconds: 800),
    // );
    // _fadeAnimation = CurvedAnimation(
    //   parent: _animationController,
    //   curve: Curves.easeInOut,
    // );
    // _animationController.forward();
  }

  @override
  void dispose() {
    // _animationController.dispose();
    super.dispose();
  }

  List<String> get categories {
    if (RECIPES.isEmpty) return ['All'];
    Set<String> cats = {'All'};
    for (var recipe in RECIPES) {
      cats.add(recipe['category'] as String);
    }
    return cats.toList();
  }

  List<Map<String, dynamic>> get filteredRecipes {
    if (RECIPES.isEmpty) return [];
    return RECIPES.where((recipe) {
      bool matchesCategory =
          selectedCategory == 'All' || recipe['category'] == selectedCategory;
      bool matchesSearch = recipe['name'].toString().toLowerCase().contains(
        searchQuery.toLowerCase(),
      );
      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280,
            floating: false,
            pinned: true,
            backgroundColor: PRIMARY_COLOR,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                APP_NAME,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
     shadows: [
       Shadow(
         offset: Offset(0, 1),
         blurRadius: 3,
         color: Colors.black26,
       ),
                  ],
                ),
  ),
  background: Container(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          PRIMARY_COLOR,
          PRIMARY_COLOR.withOpacity(0.8),
          SECONDARY_COLOR.withOpacity(0.6),
                    ],
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
   children: [
     SizedBox(height: 40),
     TweenAnimationBuilder(
       tween: Tween<double>(begin: 0, end: 1),
       duration: Duration(milliseconds: 1000),
       builder: (context, double value, child) {
         return Transform.scale(
           scale: value,
           child: Text(APP_ICON, style: TextStyle(fontSize: 80)),
         );
       },
     ),
     SizedBox(height: 8),
    
      //  opacity: _fadeAnimation,
       Text(
         APP_SUBTITLE,
         style: TextStyle(
           color: Colors.white,
           fontSize: 18,
           fontWeight: FontWeight.w300,
           letterSpacing: 2,
                        ),
                      ),
                    
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [PRIMARY_COLOR.withOpacity(0.1), Colors.white],
           ),
         ),
         child: Column(
           children: [
             Padding(
               padding: EdgeInsets.all(16),
         child: Container(
           decoration: BoxDecoration(
             color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
         color: Colors.black12,
         blurRadius: 10,
         offset: Offset(0, 5),
       ),
      ],
    ),
    child: TextField(
      onChanged: (value) =>
          setState(() => searchQuery = value),
      decoration: InputDecoration(
        hintText: 'Search delicious recipes...',
        prefixIcon: Icon(Icons.search, color: PRIMARY_COLOR),
        suffixIcon: searchQuery.isNotEmpty
            ? IconButton(
                                  icon: Icon(Icons.clear),
     onPressed: () =>
         setState(() => searchQuery = ''),
                                )
                              : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: Colors.white,
      ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 60,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
     padding: EdgeInsets.symmetric(horizontal: 12),
     itemCount: categories.length,
     itemBuilder: (context, index) {
       String cat = categories[index];
       bool isSelected = cat == selectedCategory;
       return Padding(
         padding: EdgeInsets.symmetric(horizontal: 4),
         child: AnimatedContainer(
           duration: Duration(milliseconds: 300),
           child: FilterChip(
             label: Text(
                                cat,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
                                ),
         ),
         selected: isSelected,
         onSelected: (selected) {
           setState(() => selectedCategory = cat);
         },
     backgroundColor: Colors.white,
     selectedColor: PRIMARY_COLOR,
     checkmarkColor: Colors.white,
     labelStyle: TextStyle(
       color: isSelected
           ? Colors.white
           : Colors.black87,
     ),
     elevation: isSelected ? 8 : 2,
                              shadowColor: PRIMARY_COLOR.withOpacity(0.5),
            padding: EdgeInsets.symmetric(
                                horizontal: 16,
                          vertical: 12,
                        ),
                   ),
              ),
            );
                   },
                 ),
                  ),
                  SizedBox(height: 8),
                ],
              ),
            ),
          ),
          filteredRecipes.isEmpty
              ? SliverFillRemaining(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('😔', style: TextStyle(fontSize: 80)),
                        SizedBox(height: 16),
                        Text(
          'No recipes found',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.grey,
          ),
        ),
        SizedBox(height: 8),
        Text(
          'Try a different search',
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
              ],
                    ),
                  ),
                )
              : SliverPadding(
                  padding: EdgeInsets.all(16),
                  sliver: SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.75,
                      crossAxisSpacing: 16,
                 mainAxisSpacing: 16,
               ),
               delegate: SliverChildBuilderDelegate((context, index) {
                 return   RecipeCard(recipe: filteredRecipes[index]);
              
               
                    }, childCount: filteredRecipes.length),
                  ),
                ),
        ],
      ),
    );
  }
}

class RecipeCard extends StatefulWidget {
  final Map<String, dynamic> recipe;

  const RecipeCard({super.key, required this.recipe});

  @override
  _RecipeCardState createState() => _RecipeCardState();
}

class _RecipeCardState extends State<RecipeCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                RecipeDetailScreen(recipe: widget.recipe),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
                  return FadeTransition(
                    opacity: animation,
                    child: ScaleTransition(
                      scale: Tween<double>(begin: 0.8, end: 1.0).animate(
         CurvedAnimation(
           parent: animation,
           curve: Curves.easeOutCubic,
         ),
                      ),
                      child: child,
                    ),
                  );
                },
            transitionDuration: Duration(milliseconds: 400),
          ),
        );
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        transform: Matrix4.identity()..scale(_isPressed ? 0.95 : 1.0),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
              colors: [Colors.white, Colors.grey.shade50],
            ),
            boxShadow: [
   BoxShadow(
     color: PRIMARY_COLOR.withOpacity(_isPressed ? 0.2 : 0.15),
     blurRadius: _isPressed ? 12 : 20,
     offset: Offset(0, _isPressed ? 4 : 8),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
      Expanded(
        flex: 3,
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                colors: [
                  PRIMARY_COLOR.withOpacity(0.8),
                  SECONDARY_COLOR.withOpacity(0.6),
                ],
              ),
            ),
            child: Center(
              child: Hero(
                tag: 'emoji_${widget.recipe['id']}',
                child: Text(
                  widget.recipe['image'],
                  style: TextStyle(fontSize: 70),
                ),
              ),
            ),
          ),
        ),
   Expanded(
     flex: 3,
     child: Padding(
       padding: EdgeInsets.all(12),
       child:  Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      widget.recipe['name'],
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    ),

    SizedBox(height: 6),

    // === Rating Row ===
    Row(
      children: [
        Icon(Icons.star, size: 14, color: Colors.amber),
        SizedBox(width: 4),
        Text(
          widget.recipe['rating'].toString(),
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(width: 10),

        Icon(Icons.local_fire_department,
            size: 12, color: Colors.redAccent),
        SizedBox(width: 3),
        Text(
          widget.recipe['calories'],
          style: TextStyle(fontSize: 9),
        ),
      ],
    ),

    SizedBox(height: 6),

    // === Prep Time Row ===
    Row(
      children: [
        Icon(
          Icons.timer,
          size: 12,
          color: Colors.grey.shade600,
        ),
        SizedBox(width: 4),
        Text(
          widget.recipe['prepTime'],
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    ),
  ],
)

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

class RecipeDetailScreen extends StatefulWidget {
  final Map<String, dynamic> recipe;

  const RecipeDetailScreen({super.key, required this.recipe});

  @override
  _RecipeDetailScreenState createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late bool _isFavorite;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _isFavorite = _MyFavoriteScreenCustomizedState.isFavorite(widget.recipe['id']);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _toggleFavorite() {
    setState(() {
      _isFavorite = !_isFavorite;
      _MyFavoriteScreenCustomizedState.toggleFavorite(widget.recipe['id']);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isFavorite ? 'Added to favorites' : 'Removed from favorites',
        ),
        // Recipe Data - Now supports up to 16 ingredients and 20 recipes
// Data is imported from recipies.dart// Recipe Data - Now supports up to 16 ingredients and 20 recipes
// Data is imported from recipies.dart

        duration: Duration(seconds: 2),
        backgroundColor: _isFavorite ? const Color.fromARGB(255, 74, 174, 78) : const Color.fromARGB(255, 190, 107, 101),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            floating: false,
            pinned: true,
            backgroundColor: const Color.fromARGB(255, 225, 98, 59),
            leading: IconButton(
              icon: Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.arrow_back, color: PRIMARY_COLOR),
              ),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                icon: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 179, 162, 162),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: _isFavorite ? const Color.fromARGB(255, 236, 65, 53) : PRIMARY_COLOR,
                  ),
                ),
                onPressed: _toggleFavorite,
              ),
              SizedBox(width: 8),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      PRIMARY_COLOR,
            PRIMARY_COLOR.withOpacity(0.8),
            SECONDARY_COLOR.withOpacity(0.6),
          ],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 60),
          Hero(
            tag: 'emoji_${widget.recipe['id']}',
            child: Text(
     widget.recipe['image'],
     style: TextStyle(fontSize: 120),
             ),
           ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.recipe['name'],
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              widget.recipe['description'],
              style: TextStyle(
       fontSize: 16,
       color: Colors.grey.shade600,
     ),
   ),
   SizedBox(height: 16),
   Row(
     children: [
       Icon(Icons.star, color: Colors.amber, size: 20),
       SizedBox(width: 4),
       Text(
         widget.recipe['rating'].toString(),
         style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
        ),
      ),
      SizedBox(width: 16),
                            Container(
                              padding: EdgeInsets.symmetric(
              horizontal: 12,
                                vertical: 6,
      ),
      decoration: BoxDecoration(
        color: PRIMARY_COLOR.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        widget.recipe['difficulty'],
        style: TextStyle(
                                  color: const Color.fromARGB(255, 227, 94, 54),
            fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
 ),
                        SizedBox(height: 24),
 Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
 MyInfoocardd(
                              icon: Icons.timer_outlined,
 label: 'Prep',
 value: widget.recipe['prepTime'],
                              color: Colors.blue,
 ),
                            MyInfoocardd(
                              icon: Icons.restaurant,
                              label: 'Cook',
                              value: widget.recipe['cookTime'],
 color: Colors.orange,
                            ),
                            MyInfoocardd(
                              icon: Icons.people_outline,
                              label: 'Servings',
 value: widget.recipe['servings'],
                              color: const Color.fromARGB(255, 88, 178, 91),
                            ),
                            MyInfoocardd(
                              icon: Icons.local_fire_department,
                              label: 'Calories',
                              value: widget.recipe['calories'],
                              color: Colors.red,
                            ),


                            //    _buildInfoCard(
                            //   icon: Icons.local_fire_department,
                            //   label: 'Calories',
                            //   value: widget.recipe['calories'],
                            //   color: Colors.red,
                            // ),
                          ],
                        ),
                        SizedBox(height: 22),

                        // Start Cooking Button
                        Container(
                          width: double.infinity,
                          height: 60,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
          MaterialPageRoute(
                                  builder: (context) =>
                           CookingTimmerMyCustomScreen(recipe: widget.recipe),
                          ),
                );
              },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: PRIMARY_COLOR,
                      foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        elevation: 8,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(Icons.play_circle_outline, size: 32),
      SizedBox(width: 12),
      Text(
        'Start Cooking',
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
                ),
              ],
            ),
          ),
          ),

                        SizedBox(height: 24),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: (widget.recipe['tags'] as List)
                              .map(
               (tag) => Container(
                 padding: EdgeInsets.symmetric(
                   horizontal: 16,
                   vertical: 8,
                 ),
                 decoration: BoxDecoration(
                   gradient: LinearGradient(
                     colors: [
                       SECONDARY_COLOR,Color.fromARGB(255, 240, 185, 19),
                                        PRIMARY_COLOR.withOpacity(0.2),
                                      ],
                       ),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      // strokeAlign: ,
                                      color: PRIMARY_COLOR.withOpacity(0.3),
                                    ),
                                  ),
                                  child: Text(
                                    tag,
                                    style: TextStyle(
                                      color: PRIMARY_COLOR,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    color: Colors.grey.shade100,
                    child: TabBar(
                      controller: _tabController,
                      labelColor: PRIMARY_COLOR,
                      unselectedLabelColor: Colors.grey,
                      indicatorColor: PRIMARY_COLOR,
                      indicatorWeight: 4,
                      labelStyle: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      tabs: [
                        Tab(text: 'Ingredients '),
                        Tab(text: 'Instructions '),
                        Tab(text: 'Tips  '),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: MediaQuery.of(context).size.height * 0.6,
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildIngredientsTab(),
                  _buildInstructionsTab(),
                  tipsCaaaaardd(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget MyInfoocardd({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 32),
          SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
          ),
          SizedBox(height: 3),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIngredientsTab() {
    return ListView.builder(
      padding: EdgeInsets.all(24),
      itemCount: (widget.recipe['ingredients'] as List).length,
      itemBuilder: (context, index) {
        return TweenAnimationBuilder(
          tween: Tween<double>(begin: 0, end: 1),
          duration: Duration(milliseconds: 400 + (index * 50)),
          builder: (context, double value, child) {
            return Transform.translate(
              offset: Offset((1 - value) * 50, 0),
              child: Opacity(
                opacity: value,
                child: Container(
                  margin: EdgeInsets.only(bottom: 16),
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [PRIMARY_COLOR, SECONDARY_COLOR],
                          ),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.check, color: Colors.white, size: 20),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          widget.recipe['ingredients'][index],
                          style: TextStyle(fontSize: 16, height: 1.4),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildInstructionsTab() {
    return ListView.builder(
      padding: EdgeInsets.all(22),
      itemCount: (widget.recipe['instructions'] as List).length,
      itemBuilder: (context, index) {
        return TweenAnimationBuilder(
          tween: Tween<double>(begin: 0, end: 1),
          duration: Duration(milliseconds: 400 + (index * 50)),
          builder: (context, double value, child) {
            return Transform.translate(
              offset: Offset((1 - value) * 50, 0),
              child: Opacity(
                opacity: value,
                child: Container(
                  margin: EdgeInsets.only(bottom: 20),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [PRIMARY_COLOR, SECONDARY_COLOR],
                          ),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color:   Color.fromARGB(255, 241, 88, 41).withOpacity(0.4),
                              blurRadius: 8,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            '${index + 1}',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 10,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Text(
                            widget.recipe['instructions'][index],
                            style: TextStyle(fontSize: 16, height: 1.5),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget tipsCaaaaardd() {
    return ListView.builder(
      padding: EdgeInsets.all(24),
      itemCount: (widget.recipe['tips'] as List).length,
      itemBuilder: (context, index) {
        return TweenAnimationBuilder(
          tween: Tween<double>(begin: 0, end: 1),
          duration: Duration(milliseconds: 400 + (index * 50)),
          builder: (context, double value, child) {
            return Transform.scale(
              scale: value,
              child: Opacity(
                opacity: value,
                child: Container(
                  margin: EdgeInsets.only(bottom: 16),
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        SECONDARY_COLOR.withOpacity(0.2),
                        PRIMARY_COLOR.withOpacity(0.1),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: PRIMARY_COLOR.withOpacity(0.3),
                      width: 2,
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [PRIMARY_COLOR, SECONDARY_COLOR],
                          ),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.lightbulb,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          widget.recipe['tips'][index],
                          style: TextStyle(
                            fontSize: 16,
                            height: 1.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

// COOKING TIMER SCREEN - NEW FEATURE
class CookingTimmerMyCustomScreen extends StatefulWidget {
  final Map<String, dynamic> recipe;

  const CookingTimmerMyCustomScreen({super.key, required this.recipe});

  @override
  _CookingTimmerMyCustomScreenState createState() => _CookingTimmerMyCustomScreenState();
}

class _CookingTimmerMyCustomScreenState extends State<CookingTimmerMyCustomScreen> {
  int currentStep = 0;
  Timer? _timer;
  int remainingSeconds = 0;
  bool isTimerRunning = false;
  bool isStepCompleted = false;

  List<Map<String, dynamic>> get cookingSteps {
    if (widget.recipe['cookingSteps'] != null) {
      return (widget.recipe['cookingSteps'] as List)
          .cast<Map<String, dynamic>>();
    }
    // Generate default cooking steps from instructions if cookingSteps doesn't exist
    final instructions = widget.recipe['instructions'] as List<dynamic>?;
    if (instructions == null || instructions.isEmpty) {
      return [];
    }

    return instructions
        .map((instruction) {
          return {
            'title': 'Cooking Step',
            'duration': 5, // Default 5 minutes per step
            'description': instruction.toString(),
          };
        })
        .toList()
        .cast<Map<String, dynamic>>();
  }

  @override
  void initState() {
    super.initState();
    if (cookingSteps.isNotEmpty) {
      remainingSeconds = (cookingSteps[currentStep]['duration'] as int) * 60;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void startTimer() {
    setState(() => isTimerRunning = true);
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        if (remainingSeconds > 0) {
          remainingSeconds--;
        } else {
          _timer?.cancel();
          isTimerRunning = false;
          isStepCompleted = true;
        }
      });
    });
  }

  void pauseTimer() {
    _timer?.cancel();
    setState(() => isTimerRunning = false);
  }

  void resetTimer() {
    _timer?.cancel();
    setState(() {
      isTimerRunning = false;
      isStepCompleted = false;
      remainingSeconds = (cookingSteps[currentStep]['duration'] as int) * 60;
    });
  }

  void nextStep() {
    if (currentStep < cookingSteps.length - 1) {
      _timer?.cancel();
      setState(() {
        currentStep++;
        remainingSeconds = (cookingSteps[currentStep]['duration'] as int) * 60;
        isTimerRunning = false;
        isStepCompleted = false;
      });
    }
  }

  void previousStep() {
    if (currentStep > 0) {
      _timer?.cancel();
      setState(() {
        currentStep--;
        remainingSeconds = (cookingSteps[currentStep]['duration'] as int) * 60;
        isTimerRunning = false;
        isStepCompleted = false;
      });
    }
  }

  String formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int secs = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  int get totalDuration {
    return cookingSteps.fold(0, (sum, step) => sum + (step['duration'] as int));
  }

  int get elapsedDuration {
    int elapsed = 0;
    for (int i = 0; i < currentStep; i++) {
      elapsed += cookingSteps[i]['duration'] as int;
    }
    elapsed +=
        (cookingSteps[currentStep]['duration'] as int) -
        (remainingSeconds ~/ 60);
    return elapsed;
  }

  @override
  Widget build(BuildContext context) {
    if (cookingSteps.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: Text('Cooking Timer'),
          backgroundColor: PRIMARY_COLOR,
          foregroundColor: Colors.white,
        ),
        body: Center(child: Text('No cooking steps available for this recipe')),
      );
    }

    final step = cookingSteps[currentStep];
    final progress = (currentStep + 1) / cookingSteps.length;

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text('Cooking: ${widget.recipe['name']}'),
        backgroundColor: PRIMARY_COLOR,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Progress Bar
          Container(
            color: PRIMARY_COLOR,
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Step ${currentStep + 1} of ${cookingSteps.length}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${elapsedDuration}m / ${totalDuration}m',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 10,
                    backgroundColor: Colors.white30,
                    valueColor: AlwaysStoppedAnimation<Color>(SECONDARY_COLOR),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  children: [
                    // Step Title Card
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            PRIMARY_COLOR,
                            PRIMARY_COLOR.withOpacity(0.8),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: PRIMARY_COLOR.withOpacity(0.3),
                            blurRadius: 20,
                            offset: Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Text(
                            step['title'],
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 8),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white30,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '${step['duration']} minutes',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 32),

                    // Timer Display
                    Container(
                      width: 250,
                      height: 250,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            SECONDARY_COLOR.withOpacity(0.3),
                            PRIMARY_COLOR.withOpacity(0.2),
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 30,
                            offset: Offset(0, 15),
                          ),
                        ],
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: 230,
                            height: 230,
                            child: CircularProgressIndicator(
                              value: isStepCompleted
                                  ? 1.0
                                  : (((step['duration'] as int) * 60 -
                                            remainingSeconds) /
                                        ((step['duration'] as int) * 60)),
                              strokeWidth: 12,
                              backgroundColor: Colors.white,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                isStepCompleted ? Colors.green : PRIMARY_COLOR,
                              ),
                            ),
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (isStepCompleted)
                                Icon(
                                  Icons.check_circle,
                                  size: 60,
                                  color: Colors.green,
                                )
                              else
                                Text(
                                  formatTime(remainingSeconds),
                                  style: TextStyle(
                                    fontSize: 56,
                                    fontWeight: FontWeight.bold,
                                    color: PRIMARY_COLOR,
                                  ),
                                ),
                              SizedBox(height: 8),
                              Text(
                                isStepCompleted ? 'Complete!' : 'Remaining',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.grey.shade600,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 32),

                    // Timer Controls
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (!isTimerRunning && !isStepCompleted)
                          ElevatedButton(
                            onPressed: startTimer,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(
                                horizontal: 39,
                                vertical: 20,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              elevation: 8,
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.play_arrow, size: 28),
                                SizedBox(width: 8),
                                Text(
                                  'Start',
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        if (isTimerRunning)
                          ElevatedButton(
                            onPressed: pauseTimer,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(
                                horizontal: 38,
                                vertical: 20,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              elevation: 8,
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.pause, size: 28),
                                SizedBox(width: 8),
                                Text(
                                  'Pause  ',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                           //// edit here in future  purpopso
                           //// edit here in future  purpopso
                           //// edit here in future  purpopso
                           //// edit here in future  purpopso

                           //// edit here in future  purpopso
                        if (!isTimerRunning &&
                            remainingSeconds < (step['duration'] as int) * 60)
                          SizedBox(width: 15),
                        if (!isTimerRunning &&
                            remainingSeconds < (step['duration'] as int) * 60)
                          ElevatedButton(
                            onPressed: resetTimer,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(
                                horizontal: 30,
                                vertical: 20,
                              ),                           //// edit here in future  purpopso

                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              elevation: 8,
                            ),
                            child: Icon(Icons.refresh, size: 28),
                          ),
                      ],
                    ),                           //// edit here in future  purpopso


                    SizedBox(height: 32),
                    // SizedBox(height:2),
                    // SizedBox(height:2),
                    // SizedBox(height:2),

                    // Step Description
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: const Color.fromRGBO(196, 189, 189, 1),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 15,
                            offset: Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.description,
                                color: PRIMARY_COLOR,
                                size: 24,
                              ),
                              SizedBox(width: 12),
                              Text(
                                'Instructions    ',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: PRIMARY_COLOR,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 15),
                          Text(
                            step['description'],
                            style: TextStyle(
                              fontSize: 16,
                              height: 1.6,
                              color: Colors.grey.shade800,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 22),

                    // Navigation Buttons
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: currentStep > 0 ? previousStep : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey.shade200,
                              foregroundColor: Colors.grey.shade700,
                              padding: EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              elevation: 0,
                    //                                            SizedBox(height: 32),
                    // SizedBox(height: 32),
                    // SizedBox(height: 32),
                    // SizedBox(height: 32),
                    // SizedBox(height: 32),
       // SizedBox(height: 32),

                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.arrow_back),
                                SizedBox(width: 8),
                                Text(
                                  'Previous',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 14),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: currentStep < cookingSteps.length - 1
                                ? nextStep
                                : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: PRIMARY_COLOR,
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              elevation: 4,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Next',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(width: 8),
                                Icon(Icons.arrow_forward),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    if (currentStep == cookingSteps.length - 1)
                      Padding(
                        padding: EdgeInsets.only(top: 16),
                        child: Container(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  title: Row(
                                    children: [
                                      Icon(
                                        Icons.celebration,
                                        color: PRIMARY_COLOR,
                                        size: 32,
                                      ),
                                      SizedBox(width: 12),
                                      Text('Cooking Complete!'),
                                    ],
                                  ),
                                  content: Text(
                                    'Congratulations! You\'ve finished cooking ${widget.recipe['name']}. Enjoy your meal!',
                                    style: TextStyle(fontSize: 16),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                        Navigator.pop(context);
                                        Navigator.pop(context);
                                      },
                                      child: Text(
                                        'Done',
                                        style: TextStyle(fontSize: 16),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(vertical: 18),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              elevation: 5,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.check_circle, size: 24),
                                SizedBox(width: 12),
                                Text(
                                  'Finish Cooking',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// FAVORITES SCREEN - WITH SHARED PREFERENCES
class MyFavoriteScreenCustomized extends StatefulWidget {
  const MyFavoriteScreenCustomized({super.key});

  @override
  _MyFavoriteScreenCustomizedState createState() => _MyFavoriteScreenCustomizedState();
}

class _MyFavoriteScreenCustomizedState extends State<MyFavoriteScreenCustomized> {
  static Set<int> favoriteRecipeIds = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? favoritesJson = prefs.getStringList('favorites');
    if (favoritesJson != null) {
      setState(() {
        favoriteRecipeIds = favoritesJson.map((e) => int.parse(e)).toSet();
        _isLoading = false;
      });
    } else {
      setState(() {
        _isLoading = false;
      });
    }
  }

  static Future<void> saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      'favorites',
      favoriteRecipeIds.map((e) => e.toString()).toList(),
    );
  }

  List<Map<String, dynamic>> get favoriteRecipes {
    return RECIPES
        .where((recipe) => favoriteRecipeIds.contains(recipe['id']))
        .toList();
  }

  static Future<void> toggleFavorite(int recipeId) async {
    if (favoriteRecipeIds.contains(recipeId)) {
      favoriteRecipeIds.remove(recipeId);
    } else {
      favoriteRecipeIds.add(recipeId);
    }
    await saveFavorites();
  }

  static bool isFavorite(int recipeId) {
    return favoriteRecipeIds.contains(recipeId);
  }

  void _removeFavorite(int recipeId) async {
    setState(() {
      favoriteRecipeIds.remove(recipeId);
    });
    await saveFavorites();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Removed from favorites'),
        duration: Duration(seconds: 2),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: Text('My Favorites'),
          backgroundColor: PRIMARY_COLOR,
          foregroundColor: Colors.white,
        ),
        body: Center(child: CircularProgressIndicator(color: PRIMARY_COLOR)),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('My Favorites'),
        backgroundColor: PRIMARY_COLOR,
        foregroundColor: Colors.white,
      ),
      body: favoriteRecipes.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 100,
                    color: Colors.grey.shade300,
                  ),
                  SizedBox(height: 24),
                  Text(
                    'No Favorites Yet',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Tap the ❤️ icon on recipes to save them!',
                    style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                  ),
                ],
              ),
            )
          : GridView.builder(
              padding: EdgeInsets.all(16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                                    // SizedBox(height: 32),

              ),
              itemCount: favoriteRecipes.length,
              itemBuilder: (context, index) {
                final recipe = favoriteRecipes[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            RecipeDetailScreen(recipe: recipe),
                      ),
                    ).then((_) => setState(() {}));
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: PRIMARY_COLOR.withOpacity(0.15),
                          blurRadius: 20,
                          offset: Offset(0, 8),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 3,
                            child: Stack(
                              children: [
                                Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        PRIMARY_COLOR.withOpacity(0.8),
                                        SECONDARY_COLOR.withOpacity(0.6),
                                      ],
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      recipe['image'],
                                      style: TextStyle(fontSize: 70),
                                    ),
                                  ),
                                ),

                                //    Container(
                                //   width: double.infinity,
                                //   decoration: BoxDecoration(
                                //     gradient: LinearGradient(
                                //       begin: Alignment.topLeft,
                                //       end: Alignment.bottomRight,
                                //       colors: [
                                //         PRIMARY_COLOR.withOpacity(0.8),
                                //         SECONDARY_COLOR.withOpacity(0.6),
                                //       ],
                                //     ),
                                //   ),
                                //   child: Center(
                                //     child: Text(
                                //       recipe['image'],
                                //       style: TextStyle(fontSize: 70),
                                //     ),
                                //   ),
                                // ),
                                Positioned(
                                  top: 8,
                                  right: 8,
                                  child: IconButton(
                                    icon: Container(
                                      padding: EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        Icons.close,
                                        color: Colors.red,
                                        size: 20,
                                      ),
                                    ),
                                    onPressed: () =>
                                        _removeFavorite(recipe['id']),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                              //  Container(
                              //     width: double.infinity,
                              //     decoration: BoxDecoration(
                              //       gradient: LinearGradient(
                              //         begin: Alignment.topLeft,
                              //         end: Alignment.bottomRight,
                              //         colors: [
                              //           PRIMARY_COLOR.withOpacity(0.8),
                              //           SECONDARY_COLOR.withOpacity(0.6),
                              //         ],
                              //       ),   Container(
                                //   width: double.infinity,
                                //   decoration: BoxDecoration(
                                //     gradient: LinearGradient(
                                //       begin: Alignment.topLeft,
                                //       end: Alignment.bottomRight,
                                //       colors: [
                                //         PRIMARY_COLOR.withOpacity(0.8),
                                //         SECONDARY_COLOR.withOpacity(0.6),
                                //       ],
                                //     ),
                                //   ),
                                //   child: Center(
                                //     child: Text(
                                //       recipe['image'],
                                //       style: TextStyle(fontSize: 70),
                                //     ),
                                //   ),
                                // ),
                              //     ),
                              //     child: Center(
                              //       child: Text(
                              //         recipe['image'],
                              //         style: TextStyle(fontSize: 70),
                              //       ),
                              //     ),
                              //   ),
                            flex: 2,
                            child: Padding(
                              padding: EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    recipe['name'],
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.star,
                                        size: 14,
                                        color: Colors.amber,
                                      ),
                                      SizedBox(width: 4),
                                      Text(
                                        recipe['rating'].toString(),
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Spacer(),
                                      Icon(
                                        Icons.favorite,
                                        size: 14,
                                        color: Colors.red,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

// SHOPPING LIST SCREEN - WITH SHARED PREFERENCES
class ShoppingListScreen extends StatefulWidget {
  const ShoppingListScreen({super.key});

  @override
  _ShoppingListScreenState createState() => _ShoppingListScreenState();
}

class _ShoppingListScreenState extends State<ShoppingListScreen> {
  List<Map<String, dynamic>> shoppingList = [];
  bool _isLoading = true;
  final TextEditingController _itemController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadShoppingList();
  }

  Future<void> _loadShoppingList() async {
    final prefs = await SharedPreferences.getInstance();
    final String? shoppingListJson = prefs.getString('shopping_list');
    if (shoppingListJson != null) {
      final List<dynamic> decoded = jsonDecode(shoppingListJson);
      setState(() {
        shoppingList = decoded.cast<Map<String, dynamic>>();
        _isLoading = false;
      });
    } else {
      // Default items
      setState(() {
        shoppingList = [
          {'item': 'Eggs (dozen)', 'checked': false, 'category': 'Dairy'},
          {'item': 'Milk (1L)', 'checked': false, 'category': 'Dairy'},
          {
            'item': 'All-purpose flour (2 cups)',
            'checked': false,
            'category': 'Baking',
          },
          {
            'item': 'Chicken breast (500g)',
            'checked': false,
            'category': 'Meat',
          },
          {'item': 'Olive oil', 'checked': false, 'category': 'Oils'},
        ];
        _isLoading = false;
      });
      await _saveShoppingList();
    }
  }

  Future<void> _saveShoppingList() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('shopping_list', jsonEncode(shoppingList));
  }

  void _addItem() async {
    if (_itemController.text.trim().isEmpty) return;

    setState(() {
      shoppingList.add({
        'item': _itemController.text.trim(),
        'checked': false,
        'category': 'Other',
      });
    });
    await _saveShoppingList();
    _itemController.clear();
    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Item added to shopping list'),
        duration: Duration(seconds: 2),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _removeItem(int index) async {
    setState(() {
      shoppingList.removeAt(index);
    });
    await _saveShoppingList();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Item removed'),
        duration: Duration(seconds: 2),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _clearCheckedItems() async {
    setState(() {
      shoppingList.removeWhere((item) => item['checked'] == true);
    });
    await _saveShoppingList();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Checked items cleared'),
        duration: Duration(seconds: 2),
        backgroundColor: Colors.orange,
      ),
    );
  }

  void _showAddItemDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(Icons.add_shopping_cart, color: PRIMARY_COLOR),
            SizedBox(width: 12),
            Text('Add Item'),
          ],
        ),
        content: TextField(
          controller: _itemController,
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'Enter item name',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            prefixIcon: Icon(Icons.shopping_bag),
          ),
          onSubmitted: (_) => _addItem(),
        ),
        actions: [
          TextButton(
            onPressed: () {
              _itemController.clear();
              Navigator.pop(context);
            },
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: _addItem,
            style: ElevatedButton.styleFrom(
              backgroundColor: PRIMARY_COLOR,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text('Add'),
          ),
        ],
      ),
    );
  }

  int get checkedCount => shoppingList.where((item) => item['checked']).length;
  int get totalCount => shoppingList.length;

  @override
  void dispose() {
    _itemController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: Text('Shopping List'),
          backgroundColor: PRIMARY_COLOR,
          foregroundColor: Colors.white,
        ),
        body: Center(child: CircularProgressIndicator(color: PRIMARY_COLOR)),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Shopping List'),
            Text(
              '$checkedCount / $totalCount items',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
            ),
          ],
        ),
        backgroundColor: PRIMARY_COLOR,
        foregroundColor: Colors.white,
        actions: [
          if (checkedCount > 0)
            IconButton(
              icon: Icon(Icons.clear_all),
              onPressed: _clearCheckedItems,
              tooltip: 'Clear checked items',
            ),
          IconButton(
            icon: Icon(Icons.add),
            onPressed: _showAddItemDialog,
            tooltip: 'Add item',
          ),
        ],
      ),
      body: shoppingList.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 100,
                    color: Colors.grey.shade300,
                  ),
                  SizedBox(height: 24),
                  Text(
                    'Shopping List Empty',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Add items to get started!',
                    style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                  ),
                  SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: _showAddItemDialog,
                    icon: Icon(Icons.add),
                    label: Text('Add First Item'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: PRIMARY_COLOR,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: shoppingList.length,
              itemBuilder: (context, index) {
                final item = shoppingList[index];
                return Dismissible(
                  key: Key('${item['item']}_$index'),
                  background: Container(
                    margin: EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    alignment: Alignment.centerRight,
                    padding: EdgeInsets.only(right: 20),
                    child: Icon(Icons.delete, color: Colors.white),
                  ),
                  direction: DismissDirection.endToStart,
                  onDismissed: (direction) => _removeItem(index),
                  child: Container(
                    margin: EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: CheckboxListTile(
                      title: Text(
                        item['item'],
                        style: TextStyle(
                          fontSize: 16,
                          decoration: item['checked']
                              ? TextDecoration.lineThrough
                              : null,
                          color: item['checked'] ? Colors.grey : Colors.black87,
                        ),
                      ),
                      subtitle: item['category'] != null
                          ? Text(
                              item['category'],
                              style: TextStyle(
                                fontSize: 12,
                                color: PRIMARY_COLOR.withOpacity(0.7),
                              ),
                            )
                          : null,
                      value: item['checked'],
                      activeColor: PRIMARY_COLOR,
                      secondary: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: item['checked']
                              ? Colors.green.withOpacity(0.1)
                              : PRIMARY_COLOR.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          item['checked']
                              ? Icons.check_circle
                              : Icons.shopping_basket,
                          color: item['checked'] ? Colors.green : PRIMARY_COLOR,
                        ),
                      ),
                      onChanged: (value) async {
                        setState(() {
                          item['checked'] = value!;
                        });
                        await _saveShoppingList();
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: shoppingList.isNotEmpty
          ? FloatingActionButton.extended(
              onPressed: _showAddItemDialog,
              backgroundColor: PRIMARY_COLOR,
              icon: Icon(Icons.add),
              label: Text('Add Item'),
            )
          : null,
    );
  }
}

// COOKING TIPS SCREEN
class CookingTipsScreen extends StatelessWidget {
  const CookingTipsScreen({super.key});

  final List<Map<String, dynamic>> tips = const [
    {
      'icon': Icons.kitchen,
      'title': 'Mise en Place',
      'description':
          'Prepare and organize all ingredients before you start cooking. This makes the process smoother and prevents mistakes.',
    },
    {
      'icon': Icons.thermostat,
      'title': 'Temperature Matters',
      'description':
          'Always preheat your oven and pan. Consistent temperature is key to perfect cooking results.',
    },
    {
      'icon': Icons.content_cut,
      'title': 'Sharp Knives',
      'description':
          'Keep your knives sharp. A dull knife is more dangerous and makes prep work harder.',
    },
    {
      'icon': Icons.timer,
      'title': 'Don\'t Rush',
      'description':
          'Good cooking takes time. Follow recipe times and don\'t rush through steps.',
    },
    {
      'icon': Icons.restaurant,
      'title': 'Taste As You Go',
      'description':
          'Always taste your food while cooking. Adjust seasoning and flavors as needed.',
    },
    {
      'icon': Icons.cleaning_services,
      'title': 'Clean While You Cook',
      'description':
          'Clean up as you go. It makes the end process much easier and keeps your workspace organized.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cooking Tips'),
        backgroundColor: PRIMARY_COLOR,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: tips.length,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(bottom: 16),
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  SECONDARY_COLOR.withOpacity(0.2),
                  PRIMARY_COLOR.withOpacity(0.1),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: PRIMARY_COLOR.withOpacity(0.3),
                width: 2,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [PRIMARY_COLOR, SECONDARY_COLOR],
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    tips[index]['icon'] as IconData,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tips[index]['title'] as String,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: PRIMARY_COLOR,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        tips[index]['description'] as String,
                        style: TextStyle(
                          fontSize: 15,
                          height: 1.4,
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // PROFILE SCREEN - DYNAMIC
}
