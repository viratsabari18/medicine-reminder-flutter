import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:medicine_reminder/core/widgets/custom_button.dart';
import 'package:medicine_reminder/core/widgets/loading_widget.dart';
import 'package:medicine_reminder/presentation/medicine/add/bloc/add_medicine_bloc.dart';
import 'package:medicine_reminder/presentation/medicine/add/bloc/add_medicine_event.dart';
import 'package:medicine_reminder/presentation/medicine/add/bloc/add_medicine_state.dart';
import 'package:medicine_reminder/presentation/medicine/add/widgets/basic_info_form.dart';
import 'package:medicine_reminder/presentation/medicine/add/widgets/doses_form.dart';
import 'package:medicine_reminder/presentation/medicine/add/widgets/treatment_dates_form.dart';

class AddMedicineScreen extends StatelessWidget {
  const AddMedicineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Medicine'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: BlocConsumer<AddMedicineBloc, AddMedicineState>(
        listener: (context, state) {
          if (state is AddMedicineSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Medicine added successfully!'),
                backgroundColor: Colors.green,
              ),
            );
            context.go('/dashboard');
          }
          if (state is AddMedicineError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is AddMedicineLoading) {
            return const LoadingWidget(message: 'Adding medicine...');
          }

          return Form(
            key: context.read<AddMedicineBloc>().formKey,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Steps indicator
                  _buildStepsIndicator(context, state),
                  const SizedBox(height: 24),

                  // Step content
                  _buildStepContent(context, state),
                  const SizedBox(height: 24),

                  // Navigation buttons
                  _buildNavigationButtons(context, state),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildStepsIndicator(
    BuildContext context,
    AddMedicineState state,
  ) {
    final currentStep = context.read<AddMedicineBloc>().currentStep;

    return Row(
      children: List.generate(3, (index) {
        final isActive = index == currentStep;
        final isCompleted = index < currentStep;

        return Expanded(
          child: Column(
            children: [
              Container(
                height: 4,
                decoration: BoxDecoration(
                  color: isCompleted
                      ? Theme.of(context).primaryColor
                      : isActive
                          ? Theme.of(context).primaryColor.withOpacity(0.5)
                          : Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _getStepLabel(index),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                  color: isActive || isCompleted
                      ? Theme.of(context).primaryColor
                      : Colors.grey[500],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  String _getStepLabel(int index) {
    switch (index) {
      case 0:
        return 'Basic Info';
      case 1:
        return 'Doses';
      case 2:
        return 'Dates';
      default:
        return '';
    }
  }

  Widget _buildStepContent(
    BuildContext context,
    AddMedicineState state,
  ) {
    final currentStep = context.read<AddMedicineBloc>().currentStep;

    switch (currentStep) {
      case 0:
        return const BasicInfoForm();

      case 1:
        return const DosesForm();

      case 2:
        return const TreatmentDatesForm();

      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildNavigationButtons(
    BuildContext context,
    AddMedicineState state,
  ) {
    final currentStep = context.read<AddMedicineBloc>().currentStep;

    return Row(
      children: [
        if (currentStep > 0)
          Expanded(
            child: CustomButton(
              text: 'Back',
              type: ButtonType.text,
              isFullWidth: false,
              onPressed: () {
                context.read<AddMedicineBloc>().add(
                      const AddMedicineStepChanged(step: -1),
                    );
              },
            ),
          ),
        const SizedBox(width: 8),
        Expanded(
          flex: currentStep == 0 ? 2 : 1,
          child: CustomButton(
            text: currentStep == 2 ? 'Add Medicine' : 'Next',
            onPressed: () {
              if (currentStep == 2) {
                context.read<AddMedicineBloc>().add(
                      const AddMedicineSubmitted(),
                    );
              } else {
                context.read<AddMedicineBloc>().add(
                      const AddMedicineStepChanged(step: 1),
                    );
              }
            },
          ),
        ),
      ],
    );
  }
}
