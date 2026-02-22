import 'package:hive_ce/hive.dart';
import '../../models/attendance_model.dart';

class AttendanceEntity extends TypeAdapter<AttendanceModel> {
  @override
  final int typeId = 1;

  @override
  AttendanceModel read(BinaryReader reader) {
    return AttendanceModel(
      type: reader.readString(),
      status: reader.readString(),
      pinLatitude: reader.readDouble(),
      pinLongitude: reader.readDouble(),
      latitude: reader.readDouble(),
      longitude: reader.readDouble(),
      distance: reader.readDouble(),
      createdAt: DateTime.fromMillisecondsSinceEpoch(reader.readInt()),
    );
  }

  @override
  void write(BinaryWriter writer, AttendanceModel obj) {
    writer.writeString(obj.type);
    writer.writeString(obj.status);
    writer.writeDouble(obj.pinLatitude);
    writer.writeDouble(obj.pinLongitude);
    writer.writeDouble(obj.latitude);
    writer.writeDouble(obj.longitude);
    writer.writeDouble(obj.distance);
    writer.writeInt(obj.createdAt.millisecondsSinceEpoch);
  }
}
