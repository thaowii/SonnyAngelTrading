import 'package:hive/hive.dart';
import '../models/sonny_angel.dart';

class SonnyAngelDataManager {
  final Box<SonnyAngel> _sonnyAngelBox = Hive.box<SonnyAngel>('sonny_angel_box');

  void addSonnyAngel(SonnyAngel angel) {
    _sonnyAngelBox.put(angel.name, angel);
  }

  SonnyAngel? getSonnyAngel(String name) {
    return _sonnyAngelBox.get(name);
  }

  List<SonnyAngel> getAllSonnyAngels() {
    return _sonnyAngelBox.values.toList();
  }

  void deleteSonnyAngel(String name) {
    _sonnyAngelBox.delete(name);
  }
}