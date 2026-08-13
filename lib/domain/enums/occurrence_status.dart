import 'package:hive/hive.dart';

@HiveType(typeId: 4)
enum OccurrenceStatus {
  @HiveField(0)
  pending,

  @HiveField(1)
  taken,

  @HiveField(2)
  skipped,

  @HiveField(3)
  missed,

  @HiveField(4)
  snoozed,
}