import 'package:flutter_compass/flutter_compass.dart';
import 'package:geolocator/geolocator.dart';
import 'dart:math';

/// Service for Qibla direction detection
/// Uses device compass to determine Qibla direction
class QiblaService {
  static final QiblaService _instance = QiblaService._internal();

  // Mecca coordinates
  static const double meccaLatitude = 21.4225;
  static const double meccaLongitude = 39.8262;

  factory QiblaService() {
    return _instance;
  }

  QiblaService._internal();

  /// Calculate Qibla bearing from current location
  Future<double> getQiblaBearing() async {
    try {
      final position = await Geolocator.getCurrentPosition();
      return _calculateBearing(
        position.latitude,
        position.longitude,
        meccaLatitude,
        meccaLongitude,
      );
    } catch (e) {
      throw Exception('Unable to get Qibla bearing: $e');
    }
  }

  /// Calculate bearing between two coordinates
  double _calculateBearing(double lat1, double lon1, double lat2, double lon2) {
    final dLon = lon2 - lon1;
    final y = sin(dLon) * cos(lat2);
    final x = cos(lat1) * sin(lat2) - sin(lat1) * cos(lat2) * cos(dLon);
    final bearing = atan2(y, x);
    return (bearing * 180 / pi + 360) % 360;
  }
}
