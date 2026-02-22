import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import '../models/attendance_model.dart';
import '../models/location_model.dart';
import 'entities/attendance_entity.dart';
import 'entities/location_entity.dart';
import 'hive_keys.dart';

class HiveProvider {

  static Future<void> init() async {
    await Hive.initFlutter();

    Hive.registerAdapter(LocationEntity());
    Hive.registerAdapter(AttendanceEntity());

    // Open Boxes
    await Hive.openBox<LocationModel>(HiveKey.locationBox);
    await Hive.openBox<AttendanceModel>(HiveKey.attendanceBox);
  }

  Box<LocationModel> get locationBox =>
      Hive.box<LocationModel>(HiveKey.locationBox);
  Box<AttendanceModel> get attendanceBox =>
      Hive.box<AttendanceModel>(HiveKey.attendanceBox);
}
