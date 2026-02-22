import 'package:hive_ce/hive.dart';

import '../../models/location_model.dart';

class LocationEntity extends TypeAdapter<LocationModel> {
  @override
  final int typeId = 0;

  @override
  LocationModel read(BinaryReader reader) {
    return LocationModel(
      title: reader.readString(),
      latitude: reader.readDouble(),
      longitude: reader.readDouble(),
      createdAt: DateTime.fromMillisecondsSinceEpoch(reader.readInt()),
    );
  }

  @override
  void write(BinaryWriter writer, LocationModel obj) {
    writer.writeString(obj.title);
    writer.writeDouble(obj.latitude);
    writer.writeDouble(obj.longitude);
    writer.writeInt(obj.createdAt.millisecondsSinceEpoch);
  }
}
