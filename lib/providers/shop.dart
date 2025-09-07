import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive/hive.dart';
import 'package:sonny/models/sonny_angel.dart';

class Shop extends ChangeNotifier {
  final String dataPath = 'assets/sonny_angels.json'; // Corrected path format
  late Box<SonnyAngel> _storage;

  // Initialize the SonnyAngel collection and the cart
  List<SonnyAngel> _sonnyMenu = [];

  // customer cart
  List<SonnyAngel> _cart = [];

  // Timer
  late final Timer shopTimer;

  // Constructor
  Shop(Box<SonnyAngel> storage) {
    _initializeBox(storage);
    loadCollection(dataPath);
  }

  // Getter methods
  List<SonnyAngel> get sonnyMenu => _sonnyMenu;
  List<SonnyAngel> get cart => _cart;

  // Add to cart
  void addToCart(SonnyAngel sonny) {
    try {
      // If this sonny angel is already in the box, generate new sonny
      // angel with new uuid. (Allows duplicates in cart)
      int indexOf = _cart.indexWhere((existing) => existing.uuid == sonny.uuid);

      // Sonny angel is not in cart yet
      if (indexOf == -1) {
        _cart.add(sonny);
        _storage.put(sonny.uuid, sonny);
      } else {
        SonnyAngel newDupe = SonnyAngel(name: sonny.name, desc: sonny.desc, limitedEdition: sonny.limitedEdition, traded: sonny.traded, image: sonny.image);
        _cart.add(newDupe);
        _storage.put(newDupe.uuid, newDupe);
      }

      notifyListeners();
    } catch (e) {
      print('Error adding to cart: $e');
    }
  }

  // Remove from cart
  void removeFromCart(SonnyAngel sonny) {
    try {
      _cart.remove(sonny);
      _storage.delete(sonny.uuid);
      notifyListeners();
    } catch (e) {
      print('Error removing from cart: $e');
    }
  }

   Future<void> _initializeBox(Box<SonnyAngel> storage) async {
    try {
      _storage = storage;
      _cart = _storage.values.toList();
    } catch (e) {
      print('Error opening box: $e');
      await _recoverFromCorruption();
    }
  }

  Future<void> _recoverFromCorruption() async {
    try {
      await Hive.deleteBoxFromDisk('sonny_angel_box');
      _storage = await Hive.openBox<SonnyAngel>('sonny_angel_box');
    } catch (e) {
      print('Error recovering box: $e');
    }
  }

  // Load the SonnyAngel collection from JSON
  Future<void> loadCollection(String dataPath) async {
    _sonnyMenu = await _loadCollection(dataPath);
    notifyListeners();
  }

  // Private method to load and decode the JSON data
  Future<List<SonnyAngel>> _loadCollection(String dataPath) async {
    return _decodeSonnyAngelsJson(await rootBundle.loadString(dataPath));
  }

  // Convert JSON data to a list of SonnyAngel items
  static List<SonnyAngel> _decodeSonnyAngelsJson(String jsonString) {
    final List<dynamic> jsonData = jsonDecode(jsonString);
    return jsonData.map((item) => SonnyAngel.fromJson(item)).toList();
  }
}
