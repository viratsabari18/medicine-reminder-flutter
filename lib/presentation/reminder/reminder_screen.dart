import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:medicine_reminder/core/widgets/empty_state_widget.dart';
import 'package:medicine_reminder/core/widgets/loading_widget.dart';
import 'package:medicine_reminder/presentation/reminder/bloc/reminder_bloc.dart';
import 'package:medicine_reminder/presentation/reminder/bloc/reminder_event.dart';
import 'package:medicine_reminder/presentation/reminder/bloc/reminder_state.dart';
import 'package:medicine_reminder/presentation/reminder/widgets/reminder_card.dart';
import 'package:medicine_reminder/presentation/reminder/widgets/snooze_dialog.dart';

class ReminderScreen extends StatelessWidget {
  const ReminderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reminders'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<ReminderBloc>().add(const LoadReminders());
            },
          ),
        ],
      ),
      body: BlocConsumer<ReminderBloc, ReminderState>(
        listener: (context, state) {
          if (state is ReminderActionSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.green,
                duration: const Duration(seconds: 2),
              ),
            );
            context.read<ReminderBloc>().add(const LoadReminders());
          }
          if (state is ReminderError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is ReminderLoading) {
            return const LoadingWidget(message: 'Loading reminders...');
          }

          if (state is ReminderLoaded) {
            if (state.occurrences.isEmpty) {
              return const EmptyStateWidget(
                icon: Icons.notifications_off_outlined,
                title: 'No Reminders',
                subtitle: 'You have no pending reminders at this time',
              );
            }

            // Show only pending and snoozed occurrences
            final activeReminders = state.occurrences
                .where((o) => o.isPending || o.isSnoozed)
                .toList();

            if (activeReminders.isEmpty) {
              return const EmptyStateWidget(
                icon: Icons.check_circle_outline,
                title: 'All Caught Up!',
                subtitle: 'You have completed all your reminders for today',
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                context.read<ReminderBloc>().add(const LoadReminders());
              },
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: activeReminders.length,
                itemBuilder: (context, index) {
                  final occurrence = activeReminders[index];
                  return ReminderCard(
                    occurrence: occurrence,
                    onTake: () {
                      context.read<ReminderBloc>().add(
                            TakeReminder(occurrence.id),
                          );
                    },
                    onSkip: () {
                      _showSkipDialog(context, occurrence.id);
                    },
                    onSnooze: () {
                      _showSnoozeDialog(context, occurrence.id);
                    },
                  );
                },
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  void _showSkipDialog(BuildContext context, String occurrenceId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Skip Dose'),
        content: const Text(
          'Are you sure you want to skip this dose?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<ReminderBloc>().add(
                    SkipReminder(occurrenceId),
                  );
            },
            style: TextButton.styleFrom(
              foregroundColor: Colors.orange,
            ),
            child: const Text('Skip'),
          ),
        ],
      ),
    );
  }

  void _showSnoozeDialog(BuildContext context, String occurrenceId) {
    showDialog(
      context: context,
      builder: (context) => SnoozeDialog(
        onSnoozeSelected: (minutes) {
          context.read<ReminderBloc>().add(
                SnoozeReminder(occurrenceId, Duration(minutes: minutes)),
              );
        },
      ),
    );
  }
}