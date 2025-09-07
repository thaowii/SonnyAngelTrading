import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class PositionProvider extends ChangeNotifier {
  bool posKnown = false;
  double longitude = -122.29992646716097;
  double latitude = 47.65527568689422;
  late final Timer posTimer;

  PositionProvider(){
    posTimer = Timer.periodic(const Duration(seconds: 1), (timer) { //every second
      updatePosition(); //checks for position update
    });
  }

  updatePosition() async{
    try{
      Position currPos = await _determinePosition(); // call to determine position, wait for result
      longitude = currPos.longitude; // set longitude
      latitude = currPos.latitude; // set latitude
      posKnown = true; //once function is called successfully there will be position info loaded in
      notifyListeners();
    } catch(e){ // if _determinePosition() yields an error
      print('error determining position $e');
    }
  }

  /// Determine the current position of the device.
  ///
  /// When the location services are not enabled or permissions
  /// are denied the `Future` will return an error.
  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Test if location services are enabled.
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Location services are not enabled don't continue
      // accessing the position and request users of the
      // App to enable the location services.
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        // Permissions are denied, next time you could try
        // requesting permissions again (this is also where
        // Android's shouldShowRequestPermissionRationale
        // returned true. According to Android guidelines
        // your App should show an explanatory UI now.
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // Permissions are denied forever, handle appropriately.
      return Future.error(
        'Location permissions are permanently denied, we cannot request permissions.');
    }

    // When we reach here, permissions are granted and we can
    // continue accessing the position of the device.
    return await Geolocator.getCurrentPosition();
  }
}