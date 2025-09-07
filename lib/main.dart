import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';
import 'package:sonny/addpage/cart._page.dart';
import 'package:sonny/providers/shop.dart';
import 'package:sonny/models/venues_db.dart';
import 'package:sonny/providers/position_provider.dart';
import 'dart:convert';
import 'models/sonny_angel.dart';
import 'homepage/loading_screen.dart';

Future<VenuesDB> loadVenuesDB(String dataPath) async {
  return VenuesDB.initializeFromJson(await rootBundle.loadString(dataPath));
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  final secureStorage = FlutterSecureStorage();
  var encryptionKeyString = await secureStorage.read(key: 'encryptionKey');
  if (encryptionKeyString == null) {
    final key = Hive.generateSecureKey();
    encryptionKeyString = base64UrlEncode(key);
    await secureStorage.write(key: 'encryptionKey', value: encryptionKeyString);
  }

  final encryptionKey = base64Url.decode(encryptionKeyString);
  final encryptionCipher = HiveAesCipher(encryptionKey);

  Hive.registerAdapter(SonnyAngelAdapter());
  final Box<SonnyAngel> encryptedBox = await Hive.openBox<SonnyAngel>(
    'sonny_angel_box',
    encryptionCipher: encryptionCipher,
  );

  const dataPath = 'assets/stores.json';
  WidgetsFlutterBinding.ensureInitialized();
  loadVenuesDB(dataPath).then((value) => runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<Shop>(create: (context) => Shop(encryptedBox)),
        ChangeNotifierProvider<PositionProvider>(create: (context) => PositionProvider())
      ],
      child: MyApp(stores: value))));
}

/// this is the main app...
class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.stores});
  final VenuesDB stores;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sonny Trade',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFE9A5AA)),
        useMaterial3: true,
      ),
      home: LoadingScreen(stores: stores),
      debugShowCheckedModeBanner: false,
    );
  }
}
