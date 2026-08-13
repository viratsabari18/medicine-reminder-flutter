import 'package:flutter/material.dart';
import 'package:medicine_reminder/data/services/sound_service.dart';

class SoundPreviewTile extends StatelessWidget {
  final String currentSound;
  final VoidCallback onTap;

  const SoundPreviewTile({
    super.key,
    required this.currentSound,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final soundOption = SoundService.getSoundOption(currentSound);
    final displayName = soundOption?.name ?? 'Default';

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[200]!),
        ),
        child: Row(
          children: [
            Icon(
              Icons.volume_up,
              color: Theme.of(context).primaryColor,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    displayName,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    'Tap to change',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: Colors.grey[400],
            ),
          ],
        ),
      ),
    );
  }
}