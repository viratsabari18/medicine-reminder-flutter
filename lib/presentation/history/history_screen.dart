import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:medicine_reminder/core/widgets/custom_text_field.dart';
import 'package:medicine_reminder/core/widgets/empty_state_widget.dart';
import 'package:medicine_reminder/core/widgets/loading_widget.dart';
import 'package:medicine_reminder/core/widgets/date_picker_widget.dart';
import 'package:medicine_reminder/presentation/history/bloc/history_bloc.dart';
import 'package:medicine_reminder/presentation/history/bloc/history_event.dart';
import 'package:medicine_reminder/presentation/history/bloc/history_state.dart';
import 'package:medicine_reminder/presentation/history/widgets/history_filters.dart';
import 'package:medicine_reminder/presentation/history/widgets/history_list_item.dart';
import 'package:medicine_reminder/presentation/navigation/bottom_nav_bar.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final TextEditingController _searchController = TextEditingController();
  DateTime? _selectedDate;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('History'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<HistoryBloc>().add(const LoadHistory());
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search and Filters
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Search
                CustomTextField(
                  controller: _searchController,
                  hint: 'Search medicines...',
                  prefixIcon: Icons.search,
                  suffixIcon: Icons.clear,
                  onSuffixIconPressed: () {
                    _searchController.clear();
                    context.read<HistoryBloc>().add(
                          const SearchHistory(''),
                        );
                  },
                  onChanged: (value) {
                    context.read<HistoryBloc>().add(
                          SearchHistory(value),
                        );
                  },
                ),
                const SizedBox(height: 12),
                // Filters
                HistoryFilters(
                  selectedFilter: context.watch<HistoryBloc>().state is HistoryLoaded
                      ? (context.watch<HistoryBloc>().state as HistoryLoaded).filter
                      : null,
                  onFilterSelected: (filter) {
                    context.read<HistoryBloc>().add(
                          FilterHistory(filter),
                        );
                  },
                ),
                const SizedBox(height: 8),
                // Date picker
                Row(
                  children: [
                    Expanded(
                      child: DatePickerWidget(
                        label: '',
                        hint: 'Filter by date',
                        initialDate: _selectedDate,
                        onDateSelected: (date) {
                          setState(() {
                            _selectedDate = date;
                          });
                          context.read<HistoryBloc>().add(
                                FilterHistoryByDate(date),
                              );
                        },
                      ),
                    ),
                    if (_selectedDate != null)
                      IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          setState(() {
                            _selectedDate = null;
                          });
                          context.read<HistoryBloc>().add(
                                const FilterHistoryByDate(null),
                              );
                        },
                      ),
                  ],
                ),
              ],
            ),
          ),
          // History List
          Expanded(
            child: BlocConsumer<HistoryBloc, HistoryState>(
              listener: (context, state) {
                if (state is HistoryError) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.message),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              builder: (context, state) {
                if (state is HistoryLoading) {
                  return const LoadingWidget(message: 'Loading history...');
                }

                if (state is HistoryLoaded) {
                  if (state.occurrences.isEmpty) {
                    return const EmptyStateWidget(
                      icon: Icons.history_outlined,
                      title: 'No History',
                      subtitle: 'Your medicine history will appear here',
                    );
                  }

                  // Group occurrences by date
                  final grouped = <DateTime, List<dynamic>>{};
                  for (var occurrence in state.occurrences) {
                    final date = DateTime(
                      occurrence.scheduledAt.year,
                      occurrence.scheduledAt.month,
                      occurrence.scheduledAt.day,
                    );
                    if (!grouped.containsKey(date)) {
                      grouped[date] = [];
                    }
                    grouped[date]!.add(occurrence);
                  }

                  final sortedDates = grouped.keys.toList()
                    ..sort((a, b) => b.compareTo(a));

                  return RefreshIndicator(
                    onRefresh: () async {
                      context.read<HistoryBloc>().add(const LoadHistory());
                    },
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: sortedDates.length,
                      itemBuilder: (context, index) {
                        final date = sortedDates[index];
                        final occurrences = grouped[date]!;
                        final isToday = date.day == DateTime.now().day &&
                            date.month == DateTime.now().month &&
                            date.year == DateTime.now().year;

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Date header
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 12,
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    isToday
                                        ? 'Today'
                                        : DateFormat('EEEE, dd MMM yyyy')
                                            .format(date),
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const Spacer(),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.grey[200],
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      '${occurrences.length} dose${occurrences.length > 1 ? 's' : ''}',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // Occurrences for this date
                            ...occurrences.map((occurrence) {
                              return HistoryListItem(
                                occurrence: occurrence,
                              );
                            }).toList(),
                            if (index < sortedDates.length - 1)
                              const Divider(height: 24),
                          ],
                        );
                      },
                    ),
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: const BottomNavBar(
        currentIndex: 2,
        onTap: _onNavTap,
      ),
    );
  }

  static void _onNavTap(int index) {
    // Navigation is handled by the router
  }
}