import 'package:attendancehm/di/locator.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../../../data/models/location_model.dart';
import '../../../../domain/usecases/get_location.dart';
import '../../../../domain/usecases/set_location.dart';

final getLocationUseCaseProvider = Provider((ref) => locator<GetLocation>());
final setLocationUseCaseProvider = Provider((ref) => locator<SetLocation>());

final locationProvider =
    StateNotifierProvider<LocationNotifier, AsyncValue<LocationModel>>((ref) {
      return LocationNotifier(
        ref.watch(getLocationUseCaseProvider),
        ref.watch(setLocationUseCaseProvider),
      );
    });

class LocationNotifier extends StateNotifier<AsyncValue<LocationModel>> {
  final GetLocation _getLocation;
  final SetLocation _setLocation;

  LocationNotifier(this._getLocation, this._setLocation)
    : super(const AsyncValue.loading()) {
    loadLocation();
  }

  Future<void> loadLocation() async {
    state = const AsyncValue.loading();
    final result = await _getLocation
        .execute();

    result.fold(
      (failure) =>
          state = AsyncValue.error(failure.message, StackTrace.current),
      (data) => state = AsyncValue.data(data),
    );
  }

  Future<void> updateOfficeLocation(double lat, double lng) async {
    state = const AsyncValue.loading();
    final result = await _setLocation.execute('office', lat, lng);

    result.fold(
      (failure) =>
          state = AsyncValue.error(failure.message, StackTrace.current),
      (data) => state = AsyncValue.data(data),
    );
  }
}
