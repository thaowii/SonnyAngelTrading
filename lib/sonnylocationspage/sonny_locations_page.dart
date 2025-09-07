import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sonny/addpage/add.dart';
import 'package:sonny/homepage/home_screen.dart';
import 'package:sonny/models/venues_db.dart';
import 'package:sonny/providers/position_provider.dart';

class SonnyLocationsPage extends StatelessWidget {
  const SonnyLocationsPage({super.key, required this.stores});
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
          'STORES',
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
              // Do nothing because currently on locations page.
            },
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart, color: Colors.black),
            onPressed: () {
              _navigateToPage(context, Icons.shopping_cart, stores);
            },
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            child: Consumer<PositionProvider>(
              builder: (BuildContext context, PositionProvider value, Widget? child) {
                return ListView.builder(
                  itemCount: stores.all.length,
                  itemBuilder: (BuildContext context, int index){
                    return Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Card(
                        elevation: 3.0,
                        child: ListTile(
                          leading: const Icon(Icons.location_pin),
                          title: Text(stores.nearestTo(
                            latitude: value.latitude,
                            longitude: value.longitude
                          )[index].name),
                          subtitle: Text(
                            '${stores.nearestTo(
                              latitude: value.latitude,
                              longitude: value.longitude
                            )[index].distanceInMiles(
                              latitude: value.latitude,
                              longitude: value.longitude
                            ).round()} miles away'
                          ),
                        ),
                      ),
                    );
                  }
                );
              }
            )
          )
        ],
      ),
    );
  }

  Future<void> _navigateToPage(BuildContext context, IconData icon, stores) async {
    final Widget page = switch (icon) {
      Icons.location_on => SonnyLocationsPage(stores: stores,),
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