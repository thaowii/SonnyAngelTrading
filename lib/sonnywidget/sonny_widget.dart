import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter/material.dart';
import 'package:sonny/models/sonny_angel.dart';
import 'package:sonny/popup_widgets/main_popup.dart';

class SonnyWidget extends StatelessWidget {
  const SonnyWidget({super.key});

  final String dataPath = './assets/sonny_angels.json';

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, SonnyAngel>>(
      future: _loadCollection(dataPath),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (snapshot.hasData) {

          // {key: 'sonny3.png', value: SonnyAngel}
          final Map<String, SonnyAngel> sonnyCollection = snapshot.data!;
          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 25.0,
              mainAxisSpacing: 25.0,
              children: List.generate(6, (index) {
                SonnyAngel? current = sonnyCollection['sonny${index + 1}.png'];

                return Semantics(
                  label: 'Click for ${current?.name} Sonny Angel description.',
                  child:
                    GestureDetector(
                      onTap: () {
                        _showCustomPopup(context, current!);
                      },
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Colors.white,
                        ),
                        child: Image.asset(
                          'assets/images/sonny${index + 1}.png',
                          fit: BoxFit.contain,
                          semanticLabel: '${current?.name} Sonny Angel',
                         ),
                      ),
                    ),
                );

              }),
            ),
          );

        } else {
          return const Center(child: Text('No data available'));
        }
      },
    );
  }

  // When an image is clicked on, this displays the popup for the Sonny angel
  void _showCustomPopup(BuildContext context, SonnyAngel selected ) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return PopupWidget(selected);
      },
    );
  }

  // Loads the JSON file/JSON string
  Future<Map<String, SonnyAngel>> _loadCollection(String dataPath) async {
    return _decodeSonnyAngelsJson(await rootBundle.loadString(dataPath));
  }

  // Converts JSON data to a Map where the image is the key and the value
  // is the SonnyAngel object for that image.
  // Ex.) {key: 'sonny1.png', value: SonnyAngel}
  static Map<String, SonnyAngel> _decodeSonnyAngelsJson(String jsonString) {
    final List<dynamic> jsonData = jsonDecode(jsonString);
    return {
      for (var item in jsonData)
        item['image']: SonnyAngel.fromJson(item)
    };
  }
}
