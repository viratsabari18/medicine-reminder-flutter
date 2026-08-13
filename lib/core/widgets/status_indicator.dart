import 'package:flutter/material.dart';
import 'package:medicine_reminder/core/extensions/status_extensions.dart';
import 'package:medicine_reminder/core/theme/app_colors.dart';
import 'package:medicine_reminder/domain/enums/occurrence_status.dart';

class StatusIndicator extends StatelessWidget {
  final OccurrenceStatus status;
  final bool showLabel;
  final bool showIcon;
  final double size;
  final TextStyle? labelStyle;

  const StatusIndicator({
    super.key,
    required this.status,
    this.showLabel = true,
    this.showIcon = true,
    this.size = 12,
    this.labelStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showIcon)
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: status.color,
            ),
            child: Center(
              child: Text(
                status.icon,
                style: TextStyle(
                  fontSize: size * 0.8,
                ),
              ),
            ),
          ),
        if (showLabel) ...[
          const SizedBox(width: 8),
          Text(
            status.displayName,
            style: labelStyle ??
                Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: status.color,
                      fontWeight: FontWeight.w500,
                    ),
          ),
        ],
      ],
    );
  }
}

class StatusChip extends StatelessWidget {
  final OccurrenceStatus status;
  final VoidCallback? onPressed;
  final double? width;

  const StatusChip({
    super.key,
    required this.status,
    this.onPressed,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(20),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: status.color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: status.color.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  status.icon,
                  style: const TextStyle(fontSize: 14),
                ),
                const SizedBox(width: 4),
                Text(
                  status.shortDisplayName,
                  style: TextStyle(
                    color: status.color,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class StatusBadge extends StatelessWidget {
  final OccurrenceStatus status;
  final bool showCount;
  final int count;

  const StatusBadge({
    super.key,
    required this.status,
    this.showCount = false,
    this.count = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: status.color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            status.icon,
            style: const TextStyle(fontSize: 12),
          ),
          if (showCount) ...[
            const SizedBox(width: 4),
            Text(
              count.toString(),
              style: TextStyle(
                color: status.color,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class StatusFilterChip extends StatelessWidget {
  final OccurrenceStatus status;
  final bool selected;
  final VoidCallback onSelected;

  const StatusFilterChip({
    super.key,
    required this.status,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(status.displayName),
      selected: selected,
      onSelected: (_) => onSelected(),
      backgroundColor: Colors.transparent,
      selectedColor: status.color.withValues(alpha: 0.2),
      checkmarkColor: status.color,
      labelStyle: TextStyle(
        color: selected ? status.color : null,
        fontWeight: selected ? FontWeight.w600 : null,
      ),
      side: BorderSide(
        color: selected ? status.color : Colors.grey[300]!,
        width: selected ? 2 : 1,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    );
  }
}

class StatusTimelineIndicator extends StatelessWidget {
  final List<OccurrenceStatus> statuses;
  final int currentIndex;

  const StatusTimelineIndicator({
    super.key,
    required this.statuses,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(statuses.length, (index) {
        final isActive = index == currentIndex;
        final isCompleted = index < currentIndex;
        final status = statuses[index];
        
        return Expanded(
          child: Column(
            children: [
              Container(
                height: 4,
                decoration: BoxDecoration(
                  color: isCompleted
                      ? AppColors.success
                      : isActive
                          ? status.color
                          : Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                status.icon,
                style: TextStyle(
                  fontSize: isActive ? 16 : 12,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}