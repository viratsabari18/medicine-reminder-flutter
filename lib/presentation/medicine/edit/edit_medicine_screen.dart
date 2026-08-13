import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:medicine_reminder/core/widgets/custom_button.dart';
import 'package:medicine_reminder/core/widgets/custom_text_field.dart';
import 'package:medicine_reminder/core/widgets/date_picker_widget.dart';
import 'package:medicine_reminder/core/widgets/loading_widget.dart';
import 'package:medicine_reminder/presentation/medicine/edit/bloc/edit_medicine_bloc.dart';
import 'package:medicine_reminder/presentation/medicine/edit/bloc/edit_medicine_event.dart';
import 'package:medicine_reminder/presentation/medicine/edit/bloc/edit_medicine_state.dart';

class EditMedicineScreen extends StatelessWidget {
  const EditMedicineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Medicine'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: BlocConsumer<EditMedicineBloc, EditMedicineState>(
        listener: (context, state) {
          if (state is EditMedicineSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Medicine updated successfully!'),
                backgroundColor: Colors.green,
              ),
            );
            context.go('/medicines');
          }
          if (state is EditMedicineError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is EditMedicineLoading) {
            return const LoadingWidget(message: 'Loading medicine...');
          }

          if (state is EditMedicineLoaded) {
            return Form(
              key: context.read<EditMedicineBloc>().formKey,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildBasicInfoForm(context, state),
                    const SizedBox(height: 24),
                    _buildDatesForm(context, state),
                    const SizedBox(height: 24),
                    _buildDosesInfo(context, state),
                    const SizedBox(height: 24),
                    CustomButton(
                      text: 'Update Medicine',
                      onPressed: () {
                        if (context.read<EditMedicineBloc>().formKey.currentState!
                            .validate()) {
                          context.read<EditMedicineBloc>().add(
                                UpdateMedicineSubmitted(),
                              );
                        }
                      },
                    ),
                  ],
                ),
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildBasicInfoForm(BuildContext context, EditMedicineLoaded state) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Basic Information',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'Medicine Name',
              initialValue: state.medicine.name,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter medicine name';
                }
                return null;
              },
              onChanged: (value) {
                context.read<EditMedicineBloc>().add(
                      EditMedicineNameChanged(value),
                    );
              },
            ),
            const SizedBox(height: 12),
            CustomTextField(
              label: 'Description',
              initialValue: state.medicine.description,
              maxLines: 3,
              onChanged: (value) {
                context.read<EditMedicineBloc>().add(
                      EditMedicineDescriptionChanged(value),
                    );
              },
            ),
            const SizedBox(height: 12),
            CustomTextField(
              label: 'Strength',
              initialValue: state.medicine.strength,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter strength';
                }
                return null;
              },
              onChanged: (value) {
                context.read<EditMedicineBloc>().add(
                      EditMedicineStrengthChanged(value),
                    );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDatesForm(BuildContext context, EditMedicineLoaded state) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Treatment Dates',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            DatePickerWidget(
              label: 'Start Date',
              initialDate: state.medicine.startDate,
              required: true,
              onDateSelected: (date) {
                context.read<EditMedicineBloc>().add(
                      EditMedicineStartDateChanged(date),
                    );
              },
            ),
            const SizedBox(height: 12),
            DatePickerWidget(
              label: 'End Date',
              initialDate: state.medicine.endDate,
              onDateSelected: (date) {
                context.read<EditMedicineBloc>().add(
                      EditMedicineEndDateChanged(date),
                    );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDosesInfo(BuildContext context, EditMedicineLoaded state) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Doses',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${state.medicine.doses.length} dose(s) per day',
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 12),
            ...state.medicine.doses.map((dose) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 12,
                ),
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey[200]!),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      size: 16,
                      color: Colors.grey[600],
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            dose.time,
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            '${dose.quantity} ${dose.unit} • ${dose.foodInstruction}',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}