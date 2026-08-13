import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medicine_reminder/core/widgets/custom_text_field.dart';
import 'package:medicine_reminder/presentation/medicine/add/bloc/add_medicine_bloc.dart';
import 'package:medicine_reminder/presentation/medicine/add/bloc/add_medicine_event.dart';

class BasicInfoForm extends StatelessWidget {
  const BasicInfoForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Basic Information',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Enter the basic details of your medicine',
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 24),

        CustomTextField(
          label: 'Medicine Name',
          hint: 'e.g., Paracetamol',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter medicine name';
            }
            if (value.length < 2) {
              return 'Name must be at least 2 characters';
            }
            return null;
          },
          onChanged: (value) {
            context.read<AddMedicineBloc>().add(
                  AddMedicineNameChanged(value),
                );
          },
        ),
        const SizedBox(height: 16),

        CustomTextField(
          label: 'Description',
          hint: 'e.g., Pain relief medication',
          maxLines: 3,
          onChanged: (value) {
            context.read<AddMedicineBloc>().add(
                  AddMedicineDescriptionChanged(value),
                );
          },
        ),
        const SizedBox(height: 16),

        DropdownButtonFormField<String>(
          decoration: InputDecoration(
            labelText: 'Medicine Type',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          items: const [
            DropdownMenuItem(
              value: 'Tablet',
              child: Text('Tablet'),
            ),
            DropdownMenuItem(
              value: 'Capsule',
              child: Text('Capsule'),
            ),
            DropdownMenuItem(
              value: 'Syrup',
              child: Text('Syrup'),
            ),
            DropdownMenuItem(
              value: 'Injection',
              child: Text('Injection'),
            ),
            DropdownMenuItem(
              value: 'Drops',
              child: Text('Drops'),
            ),
            DropdownMenuItem(
              value: 'Cream',
              child: Text('Cream'),
            ),
            DropdownMenuItem(
              value: 'Inhaler',
              child: Text('Inhaler'),
            ),
            DropdownMenuItem(
              value: 'Other',
              child: Text('Other'),
            ),
          ],
          onChanged: (value) {
            if (value != null) {
              context.read<AddMedicineBloc>().add(
                    AddMedicineTypeChanged(value),
                  );
            }
          },
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please select medicine type';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),

        CustomTextField(
          label: 'Strength',
          hint: 'e.g., 500 mg',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter strength';
            }
            final regex = RegExp(r'^[0-9]+(\.[0-9]+)?\s*(mg|g|mcg|ml|IU|%|mEq)$');
            if (!regex.hasMatch(value)) {
              return 'Enter valid strength (e.g., 500 mg)';
            }
            return null;
          },
          onChanged: (value) {
            context.read<AddMedicineBloc>().add(
                  AddMedicineStrengthChanged(value),
                );
          },
        ),
      ],
    );
  }
}