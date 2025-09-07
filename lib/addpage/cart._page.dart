import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sonny/models/sonny_angel.dart';
import 'package:sonny/providers/shop.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  // Treated like a stack
  final List<SonnyAngel> _removedItems = [];

  // What's currently displayed on the screen
  List<SonnyAngel> _cartState = [];
  
  // Keeps track of undos and redos
  int _currentIndex = -1;

  @override
  void initState() {
    super.initState();
    _cartState = List.from(context.read<Shop>().cart);
  }

  void _removeFromCart(SonnyAngel sonny) {
    setState(() {
      _removedItems.add(sonny);
      _cartState.remove(sonny);
      _currentIndex = _removedItems.length - 1;
      context.read<Shop>().removeFromCart(sonny);
    });
  }

  void _undo() {
    // If there are things to undo, _currentIndex >= 0.
    // If nothing has been removed, there is nothing to undo.
    if (_currentIndex >= 0) {
      setState(() {
        final sonny = _removedItems[_currentIndex];
        _cartState.add(sonny);
        context.read<Shop>().addToCart(sonny);
        _currentIndex--;
      });
    }
  }

  void _redo() {
    if (_currentIndex + 1 < _removedItems.length) {
      setState(() {
        _currentIndex++;
        final sonny = _removedItems[_currentIndex];
        _cartState.remove(sonny);
        context.read<Shop>().removeFromCart(sonny);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFE9A5AA),
        title: const Text(
          "My Cart",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Consumer<Shop>(
        builder: (context, value, child) {
          return ListView.builder(
            itemCount: _cartState.length,
            itemBuilder: (context, index) {
              final SonnyAngel sonny = _cartState[index];
              final String sonnyName = sonny.name;
              return Container(
                decoration: const BoxDecoration(color: Colors.white),
                margin: const EdgeInsets.only(left: 20, top: 20, right: 20),
                child: ListTile(
                  title: Text(sonnyName),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => _removeFromCart(sonny),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: _undo,
            backgroundColor: const Color(0xFFE9A5AA),
            child: const Icon(Icons.undo),
          ),
          const SizedBox(width: 10),
          FloatingActionButton(
            onPressed: _redo,
            backgroundColor: const Color(0xFFE9A5AA),
            child: const Icon(Icons.redo),
          ),
        ],
      ),
    );
  }

}