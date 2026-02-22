import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:geolocator/geolocator.dart';
import '../models/attendance_model.dart';
import '../models/location_model.dart';

abstract class LocalDataSource {
  Future<LocationModel> insertLocation(
    String title,
    double latitude,
    double longitude,
  );
  Future<LocationModel> getLocation();

  Future<AttendanceModel> insertAttendance(
    String type,
    double latitude,
    double longitude,
  );
  Future<List<AttendanceModel>> getAttendanceList();

  Future<void> deleteAll();
}

class LocalDatasourceImpl implements LocalDataSource {
  final Box<LocationModel> locationBox;
  final Box<AttendanceModel> attendanceBox;

  LocalDatasourceImpl({required this.locationBox, required this.attendanceBox});

  @override
  Future<LocationModel> insertLocation(
    String title,
    double latitude,
    double longitude,
  ) async {
    final data = LocationModel(
      title: title,
      latitude: latitude,
      longitude: longitude,
      createdAt: DateTime.now(),
    );

    await locationBox.put('current_config', data);
    return data;
  }

  @override
  Future<LocationModel> getLocation() async {
    return locationBox.get('current_config') ??
        LocationModel(
          title: "",
          latitude: 0.0,
          longitude: 0.0,
          createdAt: DateTime.now(),
        );
  }

  @override
  Future<AttendanceModel> insertAttendance(
    String type,
    double latitude,
    double longitude,
  ) async {
    final activeLoc = await getLocation();

    double distance = Geolocator.distanceBetween(
      latitude,
      longitude,
      activeLoc.latitude,
      activeLoc.longitude,
    );

    final status = (distance < 50.0) ? 'Approved' : 'Rejected';
    final data = AttendanceModel(
      type: type,
      status: status,
      pinLatitude: activeLoc.latitude,
      pinLongitude: activeLoc.longitude,
      latitude: latitude,
      longitude: longitude,
      distance: distance,
      createdAt: DateTime.now(),
    );

    await attendanceBox.add(data);
    return data;
  }

  @override
  Future<List<AttendanceModel>> getAttendanceList() async {
    return attendanceBox.values.toList().reversed.toList();
  }

  @override
  Future<void> deleteAll() async {
    await locationBox.clear();
    await attendanceBox.clear();
  }
}
