import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:medicine_reminder/core/widgets/custom_text_field.dart';
import 'package:medicine_reminder/core/widgets/empty_state_widget.dart';
import 'package:medicine_reminder/core/widgets/loading_widget.dart';
import 'package:medicine_reminder/presentation/medicine/list/bloc/medicine_list_bloc.dart';
import 'package:medicine_reminder/presentation/medicine/list/bloc/medicine_list_event.dart';
import 'package:medicine_reminder/presentation/medicine/list/bloc/medicine_list_state.dart';
import 'package:medicine_reminder/presentation/medicine/list/widgets/medicine_card.dart';
import 'package:medicine_reminder/presentation/navigation/bottom_nav_bar.dart';

class MedicineListScreen extends StatelessWidget {
  const MedicineListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Medicines'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              context.go('/add-medicine');
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: SearchTextField(
              onChanged: (query) {
                context.read<MedicineListBloc>().add(
                      SearchMedicines(query),
                    );
              },
              onClear: () {
                context.read<MedicineListBloc>().add(const LoadMedicines());
              },
            ),
          ),
          Expanded(
            child: BlocConsumer<MedicineListBloc, MedicineListState>(
              listener: (context, state) {
                if (state is MedicineListError) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.message),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              builder: (context, state) {
                if (state is MedicineListLoading) {
                  return const LoadingWidget(message: 'Loading medicines...');
                }

                if (state is MedicineListLoaded) {
                  if (state.medicines.isEmpty) {
                    return EmptyStateWidget(
                      icon: Icons.medication_outlined,
                      title: 'No Medicines',
                      subtitle: 'Add your first medicine to start tracking',
                      buttonText: 'Add Medicine',
                      onButtonPressed: () {
                        context.go('/add-medicine');
                      },
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () async {
                      context.read<MedicineListBloc>().add(const LoadMedicines());
                    },
                    child: ListView.builder(
                      padding: const EdgeInsets.all(8),
                      itemCount: state.medicines.length,
                      itemBuilder: (context, index) {
                        final medicine = state.medicines[index];
                        return MedicineCard(
                          medicine: medicine,
                          onTap: () {
                            context.go('/edit-medicine/${medicine.id}');
                          },
                          onDelete: () {
                            _showDeleteDialog(context, medicine.id);
                          },
                          onToggleActive: () {
                            if (medicine.isActive) {
                              context.read<MedicineListBloc>().add(
                                    PauseMedicine(medicine.id),
                                  );
                            } else {
                              context.read<MedicineListBloc>().add(
                                    ResumeMedicine(medicine.id),
                                  );
                            }
                          },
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
        currentIndex: 1,
        onTap: _onNavTap,
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, String medicineId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Medicine'),
        content: const Text(
          'Are you sure you want to delete this medicine? '
          'All associated data will be permanently removed.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<MedicineListBloc>().add(
                    DeleteMedicine(medicineId),
                  );
            },
            style: TextButton.styleFrom(
              foregroundColor: Colors.red,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  static void _onNavTap(int index) {
    // Navigation is handled by the router
  }
}