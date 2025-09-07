import 'package:json_annotation/json_annotation.dart';
import 'dart:math';

part 'venue.g.dart';

// See documentation here https://docs.flutter.dev/data-and-backend/serialization/json#creating-model-classes-the-json_serializable-way
// After changing this class, it is essential to run `dart run build_runner build --delete-conflicting-outputs` from the root of the project.


@JsonSerializable()
class Venue{
  Venue({required this.name,
         required this.latitude,
         required this.longitude,
         required this.url});

  final String name;
  final double latitude;
  final double longitude;
  final String url;

  factory Venue.fromJson(Map<String, dynamic> json) => _$VenueFromJson(json);
  Map<String, dynamic> toJson() => _$VenueToJson(this);

  double distanceFrom({double latitude = 0, double longitude = 0}){
    double longDiff = this.longitude - longitude; // find longitudinal diff
    double latDiff = this.latitude - latitude; // find latitudinal diff
    return sqrt(_squared(longDiff) + _squared(latDiff)); //pythagorean theorem
  }

  double distanceInMeters({required double latitude, required double longitude}){
    return 111139 * distanceFrom(latitude: latitude, longitude: longitude);
  }

  double distanceInMiles({required double latitude, required double longitude}){
    return distanceInMeters(latitude: latitude, longitude: longitude) / 1609.34;
  }

  num _squared(num x) { return x * x; }
}