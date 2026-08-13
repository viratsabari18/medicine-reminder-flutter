import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medicine_reminder/presentation/medicine/add/add_medicine_screen.dart';
import 'package:medicine_reminder/presentation/medicine/add/bloc/add_medicine_bloc.dart';
import 'package:medicine_reminder/injection/dependency_injection.dart';

class AddMedicinePage extends StatelessWidget {
  const AddMedicinePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AddMedicineBloc>(),
      child: const AddMedicineScreen(),
    );
  }
}