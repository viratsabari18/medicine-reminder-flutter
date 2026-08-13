import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medicine_reminder/core/widgets/date_picker_widget.dart';
import 'package:medicine_reminder/presentation/medicine/add/bloc/add_medicine_bloc.dart';
import 'package:medicine_reminder/presentation/medicine/add/bloc/add_medicine_event.dart';

class TreatmentDatesForm extends StatefulWidget {
  const TreatmentDatesForm({super.key});

  @override
  State<TreatmentDatesForm> createState() =>
      _TreatmentDatesFormState();
}

class _TreatmentDatesFormState
    extends State<TreatmentDatesForm> {
  bool _isOngoing = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Treatment Dates',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          'Set the start and end dates for your treatment',
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),

        const SizedBox(height: 24),

        DatePickerWidget(
          label: 'Start Date',
          hint: 'Select start date',
          required: true,
          onDateSelected: (date) {
            context.read<AddMedicineBloc>().add(
                  AddMedicineStartDateChanged(date),
                );
          },
        ),

        const SizedBox(height: 16),

        if (!_isOngoing) ...[
          DatePickerWidget(
            label: 'End Date',
            hint: 'Select end date (optional)',
            onDateSelected: (date) {
              context.read<AddMedicineBloc>().add(
                    AddMedicineEndDateChanged(date),
                  );
            },
          ),

          const SizedBox(height: 8),
        ],

        Row(
          children: [
            Checkbox(
              value: _isOngoing,
              onChanged: (value) {
                setState(() {
                  _isOngoing = value ?? false;
                });

                if (_isOngoing) {
                  context.read<AddMedicineBloc>().add(
                        const AddMedicineEndDateChanged(null),
                      );
                }
              },
            ),
            const Text(
              'Ongoing (No end date)',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: Colors.blue.shade200,
            ),
          ),
          child: Row(
            children: [
              Icon(
                Icons.info_outline,
                color: Colors.blue.shade700,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _isOngoing
                      ? 'This medicine will continue until you stop it.'
                      : 'If you select an end date, the medicine will automatically stop after that date.',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.blue.shade700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}