import 'dart:convert';

import 'package:sonny/models/venue.dart';


class VenuesDB{
  final List<Venue> _venues;

  List<Venue> get all{
    return List<Venue>.from(_venues, growable: false);
  }

  nearestTo({int max = 999, required double latitude, required double longitude}) {
    List<Venue> lists = all; // get all venues
    lists.sort((a, b) => a.distanceFrom( // sort using distance between given pos and venue pos
      latitude: latitude, longitude: longitude
    ).compareTo(b.distanceFrom(latitude: latitude, longitude: longitude)));
    return lists.take(max).toList(); // return first however many venues
  }


  VenuesDB.initializeFromJson(String jsonString) : _venues = _decodeVenueListJson(jsonString);

  static List<Venue> _decodeVenueListJson(String jsonString){
    final listMap = jsonDecode(jsonString);
    final theList = (listMap as List).map( (element) {
      return Venue.fromJson(element);
    }).toList();
    return theList;
  }

}