import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class GoogleMapsService {
  // Google Maps API key
  static const String _apiKey = 'AIzaSyDoYKO8dklqSd-znFcA4CpPuwldGVXcktk';
  
  // Autocomplete places
  Future<List<PlacePrediction>> autocomplete(String input) async {
    if (input.isEmpty) return [];
    
    final url = Uri.parse(
      'https://maps.googleapis.com/maps/api/place/autocomplete/json?input=$input&key=$_apiKey',
    );
    
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final predictions = data['predictions'] as List;
        return predictions.map((p) => PlacePrediction.fromJson(p)).toList();
      }
    } catch (e) {
      print('Autocomplete error: $e');
    }
    
    return [];
  }
  
  // Get place details
  Future<PlaceDetails?> getPlaceDetails(String placeId) async {
    final url = Uri.parse(
      'https://maps.googleapis.com/maps/api/place/details/json?place_id=$placeId&key=$_apiKey',
    );
    
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final result = data['result'];
        return PlaceDetails.fromJson(result);
      }
    } catch (e) {
      print('Place details error: $e');
    }
    
    return null;
  }
  
  // Calculate distance between two points
  Future<DistanceResult?> calculateDistance(
    LatLng origin,
    LatLng destination,
  ) async {
    final url = Uri.parse(
      'https://maps.googleapis.com/maps/api/distancematrix/json?origins=${origin.latitude},${origin.longitude}&destinations=${destination.latitude},${destination.longitude}&key=$_apiKey',
    );
    
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final element = data['rows'][0]['elements'][0];
        return DistanceResult(
          distanceText: element['distance']['text'],
          distanceMeters: element['distance']['value'],
          durationText: element['duration']['text'],
          durationSeconds: element['duration']['value'],
        );
      }
    } catch (e) {
      print('Distance calculation error: $e');
    }
    
    return null;
  }
}

class PlacePrediction {
  final String placeId;
  final String description;
  final String mainText;
  final String secondaryText;
  
  PlacePrediction({
    required this.placeId,
    required this.description,
    required this.mainText,
    required this.secondaryText,
  });
  
  factory PlacePrediction.fromJson(Map<String, dynamic> json) {
    return PlacePrediction(
      placeId: json['place_id'],
      description: json['description'],
      mainText: json['structured_formatting']['main_text'],
      secondaryText: json['structured_formatting']['secondary_text'] ?? '',
    );
  }
}

class PlaceDetails {
  final String placeId;
  final String name;
  final String formattedAddress;
  final LatLng location;
  
  PlaceDetails({
    required this.placeId,
    required this.name,
    required this.formattedAddress,
    required this.location,
  });
  
  factory PlaceDetails.fromJson(Map<String, dynamic> json) {
    final geometry = json['geometry']['location'];
    return PlaceDetails(
      placeId: json['place_id'],
      name: json['name'] ?? '',
      formattedAddress: json['formatted_address'],
      location: LatLng(geometry['lat'], geometry['lng']),
    );
  }
}

class DistanceResult {
  final String distanceText;
  final int distanceMeters;
  final String durationText;
  final int durationSeconds;
  
  DistanceResult({
    required this.distanceText,
    required this.distanceMeters,
    required this.durationText,
    required this.durationSeconds,
  });
}
