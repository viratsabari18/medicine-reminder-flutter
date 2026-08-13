import 'package:flutter/material.dart';
import 'package:medicine_reminder/domain/usecases/statistics/get_dashboard_stats_usecase.dart';

class DashboardStatsCard extends StatelessWidget {
  final DashboardStats stats;

  const DashboardStatsCard({
    super.key,
    required this.stats,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      crossAxisSpacing: 8,
      mainAxisSpacing: 8,
      childAspectRatio: 1.1,
      children: [
        _buildStatItem(
          context,
          icon: Icons.medication,
          label: 'Medicines',
          value: '${stats.totalMedicines}',
          color: Colors.blue,
          subtitle: '${stats.activeMedicines} active',
        ),
        _buildStatItem(
          context,
          icon: Icons.today,
          label: 'Today',
          value: '${stats.todaysDoses}',
          color: Colors.orange,
          subtitle: 'Total doses',
        ),
        _buildStatItem(
          context,
          icon: Icons.check_circle,
          label: 'Taken',
          value: '${stats.takenDoses}',
          color: Colors.green,
          subtitle: '${stats.pendingDoses} pending',
        ),
      ],
    );
  }

  Widget _buildStatItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
    required Color color,
    String? subtitle,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: color,
              size: 28,
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
            ),
            Text(
              label,
              style: Theme.of(context).textTheme.labelMedium,
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 10,
                    ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}