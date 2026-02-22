import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geocoding/geocoding.dart';

import 'user_location_provider.dart';

final addressProvider = FutureProvider<String>((ref) async {
  final gpsAsync = ref.watch(userLocationStreamProvider);

  final pos = gpsAsync.value;
  if (pos == null) return "Searching location...";

  try {
    List<Placemark> placemarks = await placemarkFromCoordinates(
      pos.latitude,
      pos.longitude,
    );
    if (placemarks.isNotEmpty) {
      return placemarks[0].subAdministrativeArea ?? "Unknown Address";
    }
    return "Address not found";
  } catch (e) {
    return "Failed to get address";
  }
});
