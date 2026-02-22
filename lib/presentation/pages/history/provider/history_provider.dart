import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../../../data/models/attendance_model.dart';
import '../../../../di/locator.dart';
import '../../../../domain/usecases/get_attendance.dart';

final getAttendanceUseCaseProvider = Provider(
  (ref) => locator<GetAttendance>(),
);

final historyProvider =
    StateNotifierProvider<HistoryNotifier, AsyncValue<List<AttendanceModel>>>((
      ref,
    ) {
      return HistoryNotifier(ref.watch(getAttendanceUseCaseProvider));
    });

class HistoryNotifier extends StateNotifier<AsyncValue<List<AttendanceModel>>> {
  final GetAttendance _useCase;

  HistoryNotifier(this._useCase) : super(const AsyncValue.loading()) {
    getHistory();
  }

  Future<void> getHistory() async {
    state = const AsyncValue.loading();
    final result = await _useCase.execute();

    result.fold(
      (failure) =>
          state = AsyncValue.error(failure.message, StackTrace.current),
      (list) => state = AsyncValue.data(list),
    );
  }
}
