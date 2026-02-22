import 'package:get_it/get_it.dart';
import '../data/local/hive_provider.dart';
import '../data/local/local_data_source.dart';
import '../data/repositories/main_repository_impl.dart';
import '../domain/repositories/main_repository.dart';
import '../domain/usecases/get_attendance.dart';
import '../domain/usecases/get_location.dart';
import '../domain/usecases/set_attendance.dart';
import '../domain/usecases/set_location.dart';

final locator = GetIt.instance;

Future<void> init() async {
  // Database
  await HiveProvider.init();
  locator.registerLazySingleton<HiveProvider>(() => HiveProvider());

  // Data Source
  locator.registerLazySingleton<LocalDataSource>(
    () => LocalDatasourceImpl(
      locationBox: locator<HiveProvider>().locationBox,
      attendanceBox: locator<HiveProvider>().attendanceBox,
    ),
  );

  // Repository
  locator.registerLazySingleton<MainRepository>(
    () => MainRepositoryImpl(localDataSource: locator()),
  );

  // Use Case
  locator.registerLazySingleton<SetLocation>(
    () => SetLocation(locator<MainRepository>()),
  );
  locator.registerLazySingleton<GetLocation>(
    () => GetLocation(locator<MainRepository>()),
  );
  locator.registerLazySingleton<SetAttendance>(
    () => SetAttendance(locator<MainRepository>()),
  );
  locator.registerLazySingleton<GetAttendance>(
    () => GetAttendance(locator<MainRepository>()),
  );
}
