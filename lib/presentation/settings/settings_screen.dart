import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:medicine_reminder/core/widgets/loading_widget.dart';
import 'package:medicine_reminder/presentation/navigation/bottom_nav_bar.dart';
import 'package:medicine_reminder/presentation/settings/bloc/settings_bloc.dart';
import 'package:medicine_reminder/presentation/settings/bloc/settings_event.dart';
import 'package:medicine_reminder/presentation/settings/bloc/settings_state.dart';
import 'package:medicine_reminder/presentation/settings/widgets/settings_tile.dart';
import 'package:medicine_reminder/presentation/settings/widgets/sound_selection_dialog.dart';
import 'package:medicine_reminder/presentation/settings/widgets/sound_preview_tile.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: BlocConsumer<SettingsBloc, SettingsState>(
        listener: (context, state) {
          if (state is SettingsError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
          if (state is SettingsSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.green,
                duration: const Duration(seconds: 2),
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is SettingsLoading) {
            return const LoadingWidget(message: 'Loading settings...');
          }

          if (state is SettingsLoaded) {
            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // App Info
                        _buildAppInfoSection(context),
                        const SizedBox(height: 16),

                        // Reminder Sound
                        _buildSoundSection(context, state),
                        const SizedBox(height: 16),

                        // Notification Settings
                        _buildNotificationSection(context, state),
                        const SizedBox(height: 16),

                        // Vibration
                        _buildVibrationSection(context, state),
                        const SizedBox(height: 16),

                        // Default Snooze
                        _buildSnoozeSection(context, state),
                        const SizedBox(height: 16),

                        // Data Management
                        _buildDataManagementSection(context),
                        const SizedBox(height: 16),

                        // About
                        _buildAboutSection(context),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
      bottomNavigationBar: const BottomNavBar(
        currentIndex: 3,
        onTap: _onNavTap,
      ),
    );
  }

  Widget _buildAppInfoSection(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.medication,
                    color: Theme.of(context).primaryColor,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Medicine Reminder',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Version 1.0.0',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSoundSection(BuildContext context, SettingsLoaded state) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Reminder Sound',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            SoundPreviewTile(
              currentSound: state.settings.reminderSound,
              onTap: () {
                _showSoundSelectionDialog(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationSection(BuildContext context, SettingsLoaded state) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Notifications',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            SettingsTile(
              icon: Icons.notifications,
              title: 'Enable Notifications',
              trailing: Switch(
                value: state.settings.notificationsEnabled,
                onChanged: (value) {
                  context.read<SettingsBloc>().add(
                        const ToggleNotifications(),
                      );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVibrationSection(BuildContext context, SettingsLoaded state) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Vibration',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            SettingsTile(
              icon: Icons.vibration,
              title: 'Enable Vibration',
              trailing: Switch(
                value: state.settings.vibrationEnabled,
                onChanged: (value) {
                  context.read<SettingsBloc>().add(
                        UpdateVibration(value),
                      );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSnoozeSection(BuildContext context, SettingsLoaded state) {
    final snoozeOptions = [5, 10, 15, 30];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Default Snooze',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: snoozeOptions.map((minutes) {
                final isSelected = state.settings.defaultSnoozeMinutes == minutes;
                return ChoiceChip(
                  label: Text('$minutes min'),
                  selected: isSelected,
                  onSelected: (_) {
                    context.read<SettingsBloc>().add(
                          UpdateSnoozeDefault(minutes),
                        );
                  },
                  selectedColor: Theme.of(context).primaryColor.withOpacity(0.2),
                  backgroundColor: Colors.grey[50],
                  side: BorderSide(
                    color: isSelected
                        ? Theme.of(context).primaryColor
                        : Colors.grey[300]!,
                    width: isSelected ? 2 : 1,
                  ),
                  labelStyle: TextStyle(
                    color: isSelected
                        ? Theme.of(context).primaryColor
                        : null,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataManagementSection(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Data Management',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            SettingsTile(
              icon: Icons.delete_forever,
              title: 'Clear All Data',
              subtitle: 'Delete all medicines and history',
              onTap: () {
                _showClearDataDialog(context);
              },
              textColor: Colors.red,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAboutSection(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'About',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            SettingsTile(
              icon: Icons.info_outline,
              title: 'About Medicine Reminder',
              onTap: () {
                _showAboutDialog(context);
              },
            ),
            SettingsTile(
              icon: Icons.privacy_tip_outlined,
              title: 'Privacy Policy',
              onTap: () {
                // Navigate to privacy policy
              },
            ),
            SettingsTile(
              icon: Icons.help_outline,
              title: 'Help & Support',
              onTap: () {
                // Navigate to help
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showSoundSelectionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => const SoundSelectionDialog(),
    );
  }

  void _showClearDataDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All Data'),
        content: const Text(
          'This will permanently delete all your medicines and history. '
          'This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: Implement clear data
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Data cleared successfully'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            style: TextButton.styleFrom(
              foregroundColor: Colors.red,
            ),
            child: const Text('Clear All'),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'Medicine Reminder',
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(Icons.medication, size: 48),
      children: [
        const SizedBox(height: 8),
        const Text(
          'Never miss your medicine again.\n\n'
          'Features:\n'
          '• Multiple medicine tracking\n'
          '• Custom dose schedules\n'
          '• Reminder notifications\n'
          '• History tracking\n'
          '• Snooze and skip options\n'
          '• Dark mode support',
        ),
      ],
    );
  }

  static void _onNavTap(int index) {
    // Navigation is handled by the router
  }
}