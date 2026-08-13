import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medicine_reminder/domain/usecases/medicine/get_medicine_usecase.dart';
import 'package:medicine_reminder/domain/usecases/medicine/update_medicine_usecase.dart';
import 'package:medicine_reminder/presentation/medicine/edit/bloc/edit_medicine_bloc.dart';
import 'package:medicine_reminder/presentation/medicine/edit/bloc/edit_medicine_event.dart';
import 'package:medicine_reminder/presentation/medicine/edit/edit_medicine_screen.dart';
import 'package:medicine_reminder/injection/dependency_injection.dart';

class EditMedicinePage extends StatelessWidget {
  final String medicineId;

  const EditMedicinePage({
    super.key,
    required this.medicineId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => EditMedicineBloc(
        getMedicineUseCase: getIt<GetMedicineUseCase>(),
        updateMedicineUseCase: getIt<UpdateMedicineUseCase>(),
      )..add(LoadMedicineForEdit(medicineId)),
      child: const EditMedicineScreen(),
    );
  }
}