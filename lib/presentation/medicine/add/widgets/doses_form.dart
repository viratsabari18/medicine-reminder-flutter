import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medicine_reminder/core/widgets/custom_button.dart';
import 'package:medicine_reminder/core/widgets/custom_text_field.dart';
import 'package:medicine_reminder/core/widgets/time_picker_widget.dart';
import 'package:medicine_reminder/domain/enums/food_instruction.dart';
import 'package:medicine_reminder/presentation/medicine/add/bloc/add_medicine_bloc.dart';
import 'package:medicine_reminder/presentation/medicine/add/bloc/add_medicine_event.dart';
import 'package:medicine_reminder/presentation/medicine/add/bloc/add_medicine_state.dart';

class DosesForm extends StatefulWidget {
  const DosesForm({super.key});

  @override
  State<DosesForm> createState() => _DosesFormState();
}

class _DosesFormState extends State<DosesForm> {
  final TextEditingController _quantityController = TextEditingController();
  final TextEditingController _unitController = TextEditingController();
  TimeOfDay? _selectedTime;
  FoodInstruction? _selectedFoodInstruction;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Doses',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Add one or more doses for your medicine',
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 24),

        // Add dose form
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TimePickerWidget(
                  label: 'Time',
                  hint: 'Select time',
                  required: true,
                  onTimeSelected: (time) {
                    setState(() {
                      _selectedTime = time;
                    });
                  },
                ),
                const SizedBox(height: 12),

                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: CustomTextField(
                        label: 'Quantity',
                        hint: 'e.g., 1',
                        keyboardType: TextInputType.number,
                        controller: _quantityController,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 1,
                      child: CustomTextField(
                        label: 'Unit',
                        hint: 'e.g., Tablet',
                        controller: _unitController,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                DropdownButtonFormField<FoodInstruction>(
                  decoration: InputDecoration(
                    labelText: 'Food Instruction',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  value: _selectedFoodInstruction,
                  items: FoodInstruction.values.map((instruction) {
                    return DropdownMenuItem(
                      value: instruction,
                      child: Text(instruction.displayName),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedFoodInstruction = value;
                    });
                  },
                ),
                const SizedBox(height: 12),

                CustomButton(
                  text: 'Add Dose',
                  type: ButtonType.secondary,
                  onPressed: _addDose,
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        // Added doses list
        Text(
          'Added Doses',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),

        BlocBuilder<AddMedicineBloc, AddMedicineState>(
          builder: (context, state) {
   final doses = state is AddMedicineDosesUpdated
    ? state.doses
    : <Map<String, dynamic>>[];

            if (doses.isEmpty) {
              return Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey[200]!),
                ),
                child: Center(
                  child: Column(
                    children: [
                      Icon(
                        Icons.medication_outlined,
                        size: 48,
                        color: Colors.grey[400],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'No doses added yet',
                        style: TextStyle(
                          color: Colors.grey[600],
                        ),
                      ),
                      Text(
                        'Add at least one dose',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            return ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: doses.length,
              separatorBuilder: (context, index) => const Divider(),
              itemBuilder: (context, index) {
                final dose = doses[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
                    child: Text(
                      '${index + 1}',
                      style: TextStyle(
                        color: Theme.of(context).primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  title: Text(
                    '${dose['time']} - ${dose['quantity']} ${dose['unit']}',
                  ),
                  subtitle: Text(
                    dose['foodInstruction'] ?? 'No instruction',
                  ),
                  trailing: IconButton(
                    icon: const Icon(
                      Icons.delete_outline,
                      color: Colors.red,
                    ),
                    onPressed: () {
                      context.read<AddMedicineBloc>().add(
                            AddMedicineRemoveDose(index),
                          );
                    },
                  ),
                );
              },
            );
          },
        ),
      ],
    );
  }

  void _addDose() {
    if (_selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a time'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    if (_quantityController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter quantity'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    if (_unitController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter unit'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

final dose = {
  'time':
      '${_selectedTime!.hour.toString().padLeft(2, '0')}:'
      '${_selectedTime!.minute.toString().padLeft(2, '0')}',
  'quantity': _quantityController.text,
  'unit': _unitController.text,
  'foodInstruction':
      _selectedFoodInstruction?.displayName ?? 'No Instruction',
};

    context.read<AddMedicineBloc>().add(
          AddMedicineDoseAdded(dose),
        );

    // Reset form
    setState(() {
      _selectedTime = null;
      _quantityController.clear();
      _unitController.clear();
      _selectedFoodInstruction = null;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Dose added successfully!'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 1),
      ),
    );
  }
}