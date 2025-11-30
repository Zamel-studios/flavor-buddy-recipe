import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'dart:async';
import 'prefs_helper.dart';

const Color PRIMARY_COLOR = Colors.deepOrange;
const Color SECONDARY_COLOR = Colors.amber;

class TodaysRecipeScreen extends StatefulWidget {
  final List<Map<String, dynamic>> recipes;
  
  const TodaysRecipeScreen({super.key, required this.recipes});

  @override
  _TodaysRecipeScreenState createState() => _TodaysRecipeScreenState();
}

class _TodaysRecipeScreenState extends State<TodaysRecipeScreen> with SingleTickerProviderStateMixin {
  late AnimationController _spinController;
  Map<String, dynamic>? _todaysRecipe;
  bool _isSpinning = false;
  bool _isLoading = true;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _spinController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 3),
    );
    _loadTodaysRecipe();
  }

  @override
  void dispose() {
    _spinController.dispose();
    super.dispose();
  }

  Future<void> _loadTodaysRecipe() async {
    final recipeId = await PrefsHelper.getTodaysRecipe();
    
    if (recipeId != null) {
      // Find the recipe
      final recipe = widget.recipes.firstWhere(
        (r) => r['id'] == recipeId,
        orElse: () => widget.recipes[0],
      );
      
      setState(() {
        _todaysRecipe = recipe;
        _isLoading = false;
      });
    } else {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _spinWheel() async {
    if (_isSpinning) return;
    
    setState(() {
      _isSpinning = true;
    });

    // Generate random index
    final random = math.Random();
    final randomIndex = random.nextInt(widget.recipes.length);
    
    // Calculate total rotations (5-8 full spins + final position)
    final totalSpins = 5 + random.nextDouble() * 3;
    final finalPosition = (randomIndex / widget.recipes.length) * 2 * math.pi;
    final totalRotation = (totalSpins * 2 * math.pi) + finalPosition;

    // Animate the spin
    _spinController.reset();
    await _spinController.animateTo(
      1.0,
      duration: Duration(seconds: 3),
      curve: Curves.easeOutCubic,
    );

    // Set the selected recipe
    final selectedRecipe = widget.recipes[randomIndex];
    await PrefsHelper.saveTodaysRecipe(selectedRecipe['id']);

    setState(() {
      _todaysRecipe = selectedRecipe;
      _selectedIndex = randomIndex;
      _isSpinning = false;
    });

    // Show celebration
    _showCelebration();
  }

  void _showCelebration() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Text('🎉', style: TextStyle(fontSize: 32)),
            SizedBox(width: 12),
            Expanded(child: Text('Today\'s Recipe!')),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _todaysRecipe!['image'],
              style: TextStyle(fontSize: 80),
            ),
            SizedBox(height: 16),
            Text(
              _todaysRecipe!['name'],
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8),
            Text(
              _todaysRecipe!['description'],
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // Navigate to recipe detail
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: PRIMARY_COLOR,
              foregroundColor: Colors.white,
            ),
            child: Text('View Recipe'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Today\'s Recipe'),
        backgroundColor: PRIMARY_COLOR,
        foregroundColor: Colors.white,
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                children: [
                  // Header
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(24),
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
                    child: Column(
                      children: [
                        Text(
                          '🎲',
                          style: TextStyle(fontSize: 60),
                        ),
                        SizedBox(height: 16),
                        Text(
                          'Spin the Wheel!',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Discover a random recipe for today',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white70,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 32),

                  // Wheel
                  AnimatedBuilder(
                    animation: _spinController,
                    builder: (context, child) {
                      return Transform.rotate(
                        angle: _spinController.value * 6 * math.pi,
                        child: child,
                      );
                    },
                    child: Container(
                      width: 300,
                      height: 300,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            SECONDARY_COLOR,
                            PRIMARY_COLOR,
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: PRIMARY_COLOR.withOpacity(0.5),
                            blurRadius: 30,
                            offset: Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Stack(
                        children: [
                          // Center circle
                          Center(
                            child: Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black26,
                                    blurRadius: 10,
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Text(
                                  '🍳',
                                  style: TextStyle(fontSize: 50),
                                ),
                              ),
                            ),
                          ),
                          // Recipe icons around the wheel
                          ...List.generate(8, (index) {
                            final angle = (index / 8) * 2 * math.pi;
                            final x = 150 + 100 * math.cos(angle) - 20;
                            final y = 150 + 100 * math.sin(angle) - 20;
                            
                            return Positioned(
                              left: x,
                              top: y,
                              child: Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                ),
                                child: Center(
                                  child: Text(
                                    widget.recipes[index % widget.recipes.length]['image'],
                                    style: TextStyle(fontSize: 24),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 40),

                  // Spin Button
                  ElevatedButton(
                    onPressed: _isSpinning ? null : _spinWheel,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: PRIMARY_COLOR,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(horizontal: 48, vertical: 20),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 8,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (_isSpinning)
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        else
                          Icon(Icons.refresh, size: 28),
                        SizedBox(width: 12),
                        Text(
                          _isSpinning ? 'Spinning...' : 'Spin the Wheel!',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 32),

                  // Today's Recipe (if selected)
                  if (_todaysRecipe != null) ...[
                    Container(
                      margin: EdgeInsets.all(24),
                      padding: EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 20,
                            offset: Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Text(
                            '✨ Today\'s Selected Recipe',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: PRIMARY_COLOR,
                            ),
                          ),
                          SizedBox(height: 16),
                          Text(
                            _todaysRecipe!['image'],
                            style: TextStyle(fontSize: 80),
                          ),
                          SizedBox(height: 16),
                          Text(
                            _todaysRecipe!['name'],
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 8),
                          Text(
                            _todaysRecipe!['description'],
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade600,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _buildInfoChip(Icons.timer, _todaysRecipe!['prepTime']),
                              _buildInfoChip(Icons.restaurant, _todaysRecipe!['cookTime']),
                              _buildInfoChip(Icons.star, _todaysRecipe!['rating'].toString()),
                            ],
                          ),
                          SizedBox(height: 16),
                          // ElevatedButton.icon(
                          //   onPressed: () {
                          //     // Navigate to recipe detail
                          //   },
                          //   icon: Icon(Icons.arrow_forward),
                          //   label: Text('View Full Recipe'),
                          //   style: ElevatedButton.styleFrom(
                          //     backgroundColor: PRIMARY_COLOR,
                          //     foregroundColor: Colors.white,
                          //     padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                          //     shape: RoundedRectangleBorder(
                          //       borderRadius: BorderRadius.circular(16),
                          //     ),
                          //   ),
                          // ),
                               //   icon: Icon(Icons.arrow_forward),
                          //   label: Text('View Full Recipe'),
                          //   style: ElevatedButton.styleFrom(
                          //     backgroundColor: PRIMARY_COLOR,
                          //     foregroundColor: Colors.white,
                          //     padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                          //     shape: RoundedRectangleBorder(
                          //       borderRadius: BorderRadius.circular(16),
                          //     ),
                          //   ),
                          // ),     //   icon: Icon(Icons.arrow_forward),
                          //   label: Text('View Full Recipe'),
                          //   style: ElevatedButton.styleFrom(
                          //     backgroundColor: PRIMARY_COLOR,
                          //     foregroundColor: Colors.white,
                          //     padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                          //     shape: RoundedRectangleBorder(
                          //       borderRadius: BorderRadius.circular(16),
                          //     ),
                          //   ),
                          // ),     //   icon: Icon(Icons.arrow_forward),
                          //   label: Text('View Full Recipe'),
                          //   style: ElevatedButton.styleFrom(
                          //     backgroundColor: PRIMARY_COLOR,
                          //     foregroundColor: Colors.white,
                          //     padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                          //     shape: RoundedRectangleBorder(
                          //       borderRadius: BorderRadius.circular(16),
                          //     ),
                          //   ),
                          // ),     //   icon: Icon(Icons.arrow_forward),
                          //   label: Text('View Full Recipe'),
                          //   style: ElevatedButton.styleFrom(
                          //     backgroundColor: PRIMARY_COLOR,
                          //     foregroundColor: Colors.white,
                          //     padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                          //     shape: RoundedRectangleBorder(
                          //       borderRadius: BorderRadius.circular(16),
                          //     ),
                          //   ),
                          // ),     //   icon: Icon(Icons.arrow_forward),
                          //   label: Text('View Full Recipe'),
                          //   style: ElevatedButton.styleFrom(
                          //     backgroundColor: PRIMARY_COLOR,
                          //     foregroundColor: Colors.white,
                          //     padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                          //     shape: RoundedRectangleBorder(
                          //       borderRadius: BorderRadius.circular(16),
                          //     ),
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                  ],

                  SizedBox(height: 32),
                ],
              ),
            ),
    );
  }

  Widget _buildInfoChip(IconData icon, String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: PRIMARY_COLOR.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: PRIMARY_COLOR),
          SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: PRIMARY_COLOR,
            ),
          ),
        ],
      ),
    );
  }
}
