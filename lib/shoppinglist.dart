// REPLACE _ShoppingListScreenState class with this version

import 'package:flutter/material.dart';
import 'package:recipe_app/main.dart';
import 'package:recipe_app/prefs_helper.dart';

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
    final list = await PrefsHelper.getShoppingList();
    setState(() {
      shoppingList = list;
      _isLoading = false;
    });
  }

  Future<void> _saveList() async {
    await PrefsHelper.saveShoppingList(shoppingList);
  }

  Future<void> _addItem() async {
    if (_itemController.text.trim().isEmpty) return;
    
    setState(() {
      shoppingList.add({
        'item': _itemController.text.trim(),
        'checked': false,
        'category': 'Other',
      });
    });
    await _saveList();
    _itemController.clear();
    Navigator.pop(context);
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Item added to shopping list'), backgroundColor: Colors.green),
      );
    }
  }

  Future<void> _removeItem(int index) async {
    setState(() {
      shoppingList.removeAt(index);
    });
    await _saveList();
  }

  Future<void> _clearChecked() async {
    setState(() {
      shoppingList.removeWhere((item) => item['checked'] == true);
    });
    await _saveList();
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Checked items cleared'), backgroundColor: Colors.orange),
      );
    }
  }

  void _showAddDialog() {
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
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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
        body: Center(child: CircularProgressIndicator()),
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
              onPressed: _clearChecked,
              tooltip: 'Clear checked items',
            ),
          IconButton(
            icon: Icon(Icons.add),
            onPressed: _showAddDialog,
            tooltip: 'Add item',
          ),
        ],
      ),
      body: shoppingList.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_cart_outlined, size: 100, color: Colors.grey.shade300),
                  SizedBox(height: 24),
                  Text(
                    'Shopping List Empty',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.grey),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Add items to get started!',
                    style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                  ),
                  SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: _showAddDialog,
                    icon: Icon(Icons.add),
                    label: Text('Add First Item'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: PRIMARY_COLOR,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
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
                          decoration: item['checked'] ? TextDecoration.lineThrough : null,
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
                          item['checked'] ? Icons.check_circle : Icons.shopping_basket,
                          color: item['checked'] ? Colors.green : PRIMARY_COLOR,
                        ),
                      ),
                      onChanged: (value) async {
                        setState(() {
                          item['checked'] = value!;
                        });
                        await _saveList();
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: shoppingList.isNotEmpty
          ? FloatingActionButton.extended(
              onPressed: _showAddDialog,
              backgroundColor: PRIMARY_COLOR,
              icon: Icon(Icons.add),
              label: Text('Add Item'),
            )
          : null,
    );
  }
}