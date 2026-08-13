import 'package:flutter/material.dart';
import 'package:medicine_reminder/core/extensions/status_extensions.dart';
import 'package:medicine_reminder/domain/entities/dose_occurrence.dart';

class HistoryListItem extends StatelessWidget {
  final DoseOccurrence occurrence;

  const HistoryListItem({
    super.key,
    required this.occurrence,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          // Status icon
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: occurrence.status.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                occurrence.status.icon,
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  occurrence.medicineName,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '${occurrence.medicineStrength} • ${occurrence.dose.quantity} ${occurrence.dose.unit}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                if (occurrence.foodInstruction.isNotEmpty)
                  Text(
                    occurrence.foodInstruction,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey[500],
                    ),
                  ),
              ],
            ),
          ),
          // Time and Status
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                occurrence.displayTime,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: occurrence.status.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: occurrence.status.color.withOpacity(0.2),
                  ),
                ),
                child: Text(
                  occurrence.status.shortDisplayName,
                  style: TextStyle(
                    fontSize: 10,
                    color: occurrence.status.color,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              if (occurrence.actionAt != null)
                Text(
                  _formatTime(occurrence.actionAt!),
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey[500],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime dateTime) {
    return '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }
}