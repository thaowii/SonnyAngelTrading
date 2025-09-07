import 'package:flutter/material.dart';
import 'package:sonny/homepage/home_screen.dart';
import 'package:sonny/models/venues_db.dart';
import 'package:sonny/sonnylocationspage/sonny_locations_page.dart';
import 'package:sonny/trade/trade_widget.dart';

class AddPage extends StatelessWidget {
  const AddPage({super.key, required this.stores});
  final VenuesDB stores;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE9A5AA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFE9A5AA),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'TRADE',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.home, color: Colors.black),
          onPressed: () {
            _navigateToPage(context, Icons.home, stores);
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.location_on, color: Colors.black),
            onPressed: () {
              _navigateToPage(context, Icons.location_on, stores);
            },
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart, color: Colors.black),
            onPressed: () {
              // commented out because already on page
              // _navigateToPage(context, Icons.shopping_cart, stores);
            },
          ),
        ],
      ),
      body: const TradeWidget(imagePath: '', name: '',),
    );
  }

  Future<void> _navigateToPage(BuildContext context, IconData icon, VenuesDB stores) async {
    final Widget page = switch (icon) {
      Icons.location_on => SonnyLocationsPage(stores: stores),
      Icons.shopping_cart => AddPage(stores: stores,),
      Icons.home => HomeScreen(stores: stores,),
      _ => throw ArgumentError('Unknown icon: $icon')
    };

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }
}