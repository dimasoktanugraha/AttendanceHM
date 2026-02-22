import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../../../data/models/attendance_model.dart';
import '../../../../di/locator.dart';
import '../../../../domain/usecases/set_attendance.dart';

final setAttendanceUseCaseProvider = Provider(
  (ref) => locator<SetAttendance>(),
);

final attendanceProvider =
    StateNotifierProvider<AttendanceNotifier, AsyncValue<AttendanceModel?>>((
      ref,
    ) {
      return AttendanceNotifier(ref.watch(setAttendanceUseCaseProvider));
    });

class AttendanceNotifier extends StateNotifier<AsyncValue<AttendanceModel?>> {
  final SetAttendance _useCase;

  AttendanceNotifier(this._useCase) : super(const AsyncValue.data(null));

  Future<void> submitAttendance(String type, double lat, double long) async {
    state = const AsyncValue.loading();

    final result = await _useCase.execute(type, lat, long);

    result.fold(
      (failure) =>
          state = AsyncValue.error(failure.message, StackTrace.current),
      (data) => state = AsyncValue.data(data),
    );
  }

  void reset() => state = const AsyncValue.data(null);
}
