import 'package:flutter/material.dart';
import 'package:medicine_reminder/core/widgets/custom_button.dart';

class ReminderActions extends StatelessWidget {
  final VoidCallback onTake;
  final VoidCallback onSkip;
  final VoidCallback onSnooze;
  final bool isSnoozed;

  const ReminderActions({
    super.key,
    required this.onTake,
    required this.onSkip,
    required this.onSnooze,
    this.isSnoozed = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: CustomButton(
            text: '✓ Taken',
            icon: Icons.check,
            onPressed: onTake,
            backgroundColor: Colors.green,
            size: ButtonSize.small,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: CustomButton(
            text: '⏰',
            onPressed: onSnooze,
            type: ButtonType.secondary,
            size: ButtonSize.small,
            isOutlined: true,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: CustomButton(
            text: '⏭️',
            onPressed: onSkip,
            type: ButtonType.text,
            size: ButtonSize.small,
            isOutlined: false,
            textColor: Colors.grey[600],
          ),
        ),
      ],
    );
  }
}