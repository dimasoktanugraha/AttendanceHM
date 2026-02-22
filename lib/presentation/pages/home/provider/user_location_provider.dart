import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

final userLocationStreamProvider = StreamProvider<Position>((ref) async* {

  LocationSettings locationSettings = LocationSettings(
    accuracy: LocationAccuracy.high,
    distanceFilter: 10,
  );

  try {
    final lastPos = await Geolocator.getLastKnownPosition();
    if (lastPos != null) yield lastPos;

    final currentPos = await Geolocator.getCurrentPosition(
      locationSettings: locationSettings,
    );
    yield currentPos;

    yield* Geolocator.getPositionStream(locationSettings: locationSettings);
  } catch (e) {
    if (kDebugMode) {
      print('Error fetching location: $e');
    }
  }
});
