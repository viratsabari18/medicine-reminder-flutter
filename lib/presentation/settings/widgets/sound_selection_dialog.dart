import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medicine_reminder/data/services/sound_service.dart';
import 'package:medicine_reminder/presentation/settings/bloc/settings_bloc.dart';
import 'package:medicine_reminder/presentation/settings/bloc/settings_event.dart';
import 'package:medicine_reminder/presentation/settings/bloc/settings_state.dart';

class SoundSelectionDialog extends StatefulWidget {
  const SoundSelectionDialog({super.key});

  @override
  State<SoundSelectionDialog> createState() => _SoundSelectionDialogState();
}

class _SoundSelectionDialogState extends State<SoundSelectionDialog> {
  String? _selectedSound;
  String? _playingSound;

  @override
  void initState() {
    super.initState();
    final state = context.read<SettingsBloc>().state;
    if (state is SettingsLoaded) {
      _selectedSound = state.settings.reminderSound;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Theme.of(context).cardColor,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Select Reminder Sound',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Choose a sound for your reminders',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 16),
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: SoundService.availableSounds.length,
                separatorBuilder: (context, index) => const Divider(),
                itemBuilder: (context, index) {
                  final sound = SoundService.availableSounds[index];
                  final isSelected = _selectedSound == sound.id;
                  final isPlaying = _playingSound == sound.id;

                  return ListTile(
                    leading: CircleAvatar(
                      backgroundColor: isSelected
                          ? Theme.of(context).primaryColor.withOpacity(0.2)
                          : Colors.grey[200],
                      child: Icon(
                        isPlaying ? Icons.volume_up : Icons.music_note,
                        color: isSelected
                            ? Theme.of(context).primaryColor
                            : Colors.grey[600],
                        size: 20,
                      ),
                    ),
                    title: Text(
                      sound.name,
                      style: TextStyle(
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                        color: isSelected
                            ? Theme.of(context).primaryColor
                            : null,
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(
                            isPlaying ? Icons.stop : Icons.play_arrow,
                            color: Colors.grey[600],
                            size: 20,
                          ),
                          onPressed: () {
                            _toggleSoundPreview(sound.id);
                          },
                        ),
                        if (isSelected)
                          Icon(
                            Icons.check_circle,
                            color: Theme.of(context).primaryColor,
                            size: 20,
                          ),
                      ],
                    ),
                    onTap: () {
                      setState(() {
                        _selectedSound = sound.id;
                      });
                      context.read<SettingsBloc>().add(
                            UpdateSound(sound.id),
                          );
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () {
                      if (_playingSound != null) {
                        // Stop playing
                        context.read<SettingsBloc>().add(
                              const StopSoundPreview(),
                            );
                      }
                      Navigator.pop(context);
                    },
                    child: const Text('Close'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _toggleSoundPreview(String soundId) {
    if (_playingSound == soundId) {
      // Stop playing
      context.read<SettingsBloc>().add(const StopSoundPreview());
      setState(() {
        _playingSound = null;
      });
    } else {
      // Play sound
      context.read<SettingsBloc>().add(
            PlaySoundPreview(soundId),
          );
      setState(() {
        _playingSound = soundId;
      });
      
      // Auto-stop after 5 seconds
      Future.delayed(const Duration(seconds: 5), () {
        if (mounted && _playingSound == soundId) {
          context.read<SettingsBloc>().add(const StopSoundPreview());
          setState(() {
            _playingSound = null;
          });
        }
      });
    }
  }
}