import 'package:flutter/material.dart';
import 'package:medicine_reminder/core/extensions/status_extensions.dart';
import 'package:medicine_reminder/domain/enums/occurrence_status.dart';

class HistoryFilters extends StatelessWidget {
  final OccurrenceStatus? selectedFilter;
  final Function(OccurrenceStatus?) onFilterSelected;

  const HistoryFilters({
    super.key,
    this.selectedFilter,
    required this.onFilterSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          // All filter
          _buildFilterChip(
            context,
            label: 'All',
            isSelected: selectedFilter == null,
            onSelected: () => onFilterSelected(null),
          ),
          const SizedBox(width: 8),
          // Status filters
          ...OccurrenceStatus.values.map((status) {
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: _buildFilterChip(
                context,
                label: status.displayName,
                isSelected: selectedFilter == status,
                onSelected: () => onFilterSelected(status),
                color: status.color,
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildFilterChip(
    BuildContext context, {
    required String label,
    required bool isSelected,
    required VoidCallback onSelected,
    Color? color,
  }) {
    return FilterChip(
      label: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      selected: isSelected,
      onSelected: (_) => onSelected(),
      backgroundColor: Colors.grey[50],
      selectedColor: color?.withOpacity(0.2) ?? Theme.of(context).primaryColor.withOpacity(0.2),
      side: BorderSide(
        color: isSelected
            ? color ?? Theme.of(context).primaryColor
            : Colors.grey[300]!,
        width: isSelected ? 2 : 1,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    );
  }
}