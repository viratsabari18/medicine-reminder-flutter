enum MedicineStatus {
  active,
  paused,
  completed,
  deleted,
}

extension MedicineStatusExtension on MedicineStatus {
  String get displayName {
    switch (this) {
      case MedicineStatus.active:
        return 'Active';
      case MedicineStatus.paused:
        return 'Paused';
      case MedicineStatus.completed:
        return 'Completed';
      case MedicineStatus.deleted:
        return 'Deleted';
    }
  }

  String get icon {
    switch (this) {
      case MedicineStatus.active:
        return '🟢';
      case MedicineStatus.paused:
        return '⏸️';
      case MedicineStatus.completed:
        return '✅';
      case MedicineStatus.deleted:
        return '🗑️';
    }
  }

  bool get isActive => this == MedicineStatus.active;
  bool get isPaused => this == MedicineStatus.paused;
  bool get isCompleted => this == MedicineStatus.completed;
  bool get isDeleted => this == MedicineStatus.deleted;
}