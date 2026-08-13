import 'package:flutter/material.dart';
import 'package:medicine_reminder/core/extensions/status_extensions.dart';
import 'package:medicine_reminder/domain/entities/dose_occurrence.dart';
import 'package:medicine_reminder/domain/enums/occurrence_status.dart';

class MedicineStatusCard extends StatelessWidget {
  final List<DoseOccurrence> occurrences;

  const MedicineStatusCard({
    super.key,
    required this.occurrences,
  });

  @override
  Widget build(BuildContext context) {
    final statusCounts = _getStatusCounts();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Status Overview',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildStatusItem(
                  context,
                  label: 'Taken',
                  count: statusCounts[OccurrenceStatus.taken] ?? 0,
                  color: OccurrenceStatus.taken.color,
                  icon: OccurrenceStatus.taken.icon,
                ),
                _buildStatusItem(
                  context,
                  label: 'Pending',
                  count: statusCounts[OccurrenceStatus.pending] ?? 0,
                  color: OccurrenceStatus.pending.color,
                  icon: OccurrenceStatus.pending.icon,
                ),
                _buildStatusItem(
                  context,
                  label: 'Missed',
                  count: statusCounts[OccurrenceStatus.missed] ?? 0,
                  color: OccurrenceStatus.missed.color,
                  icon: OccurrenceStatus.missed.icon,
                ),
                _buildStatusItem(
                  context,
                  label: 'Skipped',
                  count: statusCounts[OccurrenceStatus.skipped] ?? 0,
                  color: OccurrenceStatus.skipped.color,
                  icon: OccurrenceStatus.skipped.icon,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Map<OccurrenceStatus, int> _getStatusCounts() {
    final counts = <OccurrenceStatus, int>{};
    for (var status in OccurrenceStatus.values) {
      counts[status] = 0;
    }
    for (var occurrence in occurrences) {
      counts[occurrence.status] = (counts[occurrence.status] ?? 0) + 1;
    }
    return counts;
  }

  Widget _buildStatusItem(
    BuildContext context, {
    required String label,
    required int count,
    required Color color,
    required String icon,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Text(
              icon,
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 2),
            Text(
              count.toString(),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }
}