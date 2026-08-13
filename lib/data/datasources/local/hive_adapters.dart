import 'package:hive/hive.dart';
import 'package:medicine_reminder/data/models/medicine_model.dart';
import 'package:medicine_reminder/data/models/dose_model.dart';
import 'package:medicine_reminder/data/models/dose_occurrence_model.dart';
import 'package:medicine_reminder/data/models/settings_model.dart';
import 'package:medicine_reminder/domain/enums/occurrence_status.dart';

class HiveAdapters {
  static Future<void> registerAdapters() async {
    // Register all adapters
    Hive.registerAdapter(MedicineModelAdapter());
    Hive.registerAdapter(DoseModelAdapter());
    Hive.registerAdapter(DoseOccurrenceModelAdapter());
    Hive.registerAdapter(SettingsModelAdapter());
    Hive.registerAdapter(OccurrenceStatusAdapter());
  }
}

// Generated adapters will be created by hive_generator
// Run: flutter packages pub run build_runner build

class MedicineModelAdapter extends TypeAdapter<MedicineModel> {
  @override
  final int typeId = 0;

  @override
  MedicineModel read(BinaryReader reader) {
    return MedicineModel(
      id: reader.readString(),
      name: reader.readString(),
      description: reader.readString(),
      type: reader.readString(),
      strength: reader.readString(),
      startDate: DateTime.fromMillisecondsSinceEpoch(reader.readInt()),
      endDate: reader.readBool() 
          ? DateTime.fromMillisecondsSinceEpoch(reader.readInt())
          : null,
      doses: (reader.readList() as List).cast<DoseModel>(),
      isActive: reader.readBool(),
      isOngoing: reader.readBool(),
      createdAt: DateTime.fromMillisecondsSinceEpoch(reader.readInt()),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(reader.readInt()),
    );
  }

  @override
  void write(BinaryWriter writer, MedicineModel obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.name);
    writer.writeString(obj.description);
    writer.writeString(obj.type);
    writer.writeString(obj.strength);
    writer.writeInt(obj.startDate.millisecondsSinceEpoch);
    writer.writeBool(obj.endDate != null);
    if (obj.endDate != null) {
      writer.writeInt(obj.endDate!.millisecondsSinceEpoch);
    }
    writer.writeList(obj.doses);
    writer.writeBool(obj.isActive);
    writer.writeBool(obj.isOngoing);
    writer.writeInt(obj.createdAt.millisecondsSinceEpoch);
    writer.writeInt(obj.updatedAt.millisecondsSinceEpoch);
  }
}

class DoseModelAdapter extends TypeAdapter<DoseModel> {
  @override
  final int typeId = 1;

  @override
  DoseModel read(BinaryReader reader) {
    return DoseModel(
      id: reader.readString(),
      time: reader.readString(),
      quantity: reader.readString(),
      unit: reader.readString(),
      foodInstruction: reader.readString(),
    );
  }

  @override
  void write(BinaryWriter writer, DoseModel obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.time);
    writer.writeString(obj.quantity);
    writer.writeString(obj.unit);
    writer.writeString(obj.foodInstruction);
  }
}

class DoseOccurrenceModelAdapter extends TypeAdapter<DoseOccurrenceModel> {
  @override
  final int typeId = 2;

  @override
  DoseOccurrenceModel read(BinaryReader reader) {
    return DoseOccurrenceModel(
      id: reader.readString(),
      medicineId: reader.readString(),
      doseId: reader.readString(),
      scheduledAt: DateTime.fromMillisecondsSinceEpoch(reader.readInt()),
      dose: reader.read() as DoseModel,
      foodInstruction: reader.readString(),
      status: reader.read() as OccurrenceStatus,
      actionAt: reader.readBool()
          ? DateTime.fromMillisecondsSinceEpoch(reader.readInt())
          : null,
      snoozedUntil: reader.readBool()
          ? DateTime.fromMillisecondsSinceEpoch(reader.readInt())
          : null,
      createdAt: DateTime.fromMillisecondsSinceEpoch(reader.readInt()),
      medicineName: reader.readString(),
      medicineStrength: reader.readString(),
    );
  }

  @override
  void write(BinaryWriter writer, DoseOccurrenceModel obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.medicineId);
    writer.writeString(obj.doseId);
    writer.writeInt(obj.scheduledAt.millisecondsSinceEpoch);
    writer.write(obj.dose);
    writer.writeString(obj.foodInstruction);
    writer.write(obj.status);
    writer.writeBool(obj.actionAt != null);
    if (obj.actionAt != null) {
      writer.writeInt(obj.actionAt!.millisecondsSinceEpoch);
    }
    writer.writeBool(obj.snoozedUntil != null);
    if (obj.snoozedUntil != null) {
      writer.writeInt(obj.snoozedUntil!.millisecondsSinceEpoch);
    }
    writer.writeInt(obj.createdAt.millisecondsSinceEpoch);
    writer.writeString(obj.medicineName);
    writer.writeString(obj.medicineStrength);
  }
}

class SettingsModelAdapter extends TypeAdapter<SettingsModel> {
  @override
  final int typeId = 3;

  @override
  SettingsModel read(BinaryReader reader) {
    return SettingsModel(
      id: reader.readString(),
      reminderSound: reader.readString(),
      vibrationEnabled: reader.readBool(),
      defaultSnoozeMinutes: reader.readInt(),
      notificationsEnabled: reader.readBool(),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(reader.readInt()),
    );
  }

  @override
  void write(BinaryWriter writer, SettingsModel obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.reminderSound);
    writer.writeBool(obj.vibrationEnabled);
    writer.writeInt(obj.defaultSnoozeMinutes);
    writer.writeBool(obj.notificationsEnabled);
    writer.writeInt(obj.updatedAt.millisecondsSinceEpoch);
  }
}

class OccurrenceStatusAdapter extends TypeAdapter<OccurrenceStatus> {
  @override
  final int typeId = 4;

  @override
  OccurrenceStatus read(BinaryReader reader) {
    return OccurrenceStatus.values[reader.readInt()];
  }

  @override
  void write(BinaryWriter writer, OccurrenceStatus obj) {
    writer.writeInt(obj.index);
  }
}