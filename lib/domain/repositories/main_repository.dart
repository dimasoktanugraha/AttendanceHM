import 'package:dartz/dartz.dart';

import '../../data/base/failure.dart';
import '../../data/models/attendance_model.dart';
import '../../data/models/location_model.dart';

abstract class MainRepository {

  // Remote
  Future<Either<Failure, LocationModel>> setLocation(String title, double latitude, double longitude);
  Future<Either<Failure, LocationModel>> getLocation();
  Future<Either<Failure, AttendanceModel>> setAttendance(String type, double latitude, double longitude);
  Future<Either<Failure, List<AttendanceModel>>> getAttendance();
}
