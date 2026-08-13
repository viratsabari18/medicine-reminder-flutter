import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medicine_reminder/presentation/medicine/list/bloc/medicine_list_bloc.dart';
import 'package:medicine_reminder/presentation/medicine/list/bloc/medicine_list_event.dart';
import 'package:medicine_reminder/presentation/medicine/list/medicine_list_screen.dart';
import 'package:medicine_reminder/injection/dependency_injection.dart';

class MedicineListPage extends StatelessWidget {
  const MedicineListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<MedicineListBloc>()..add(const LoadMedicines()),
      child: const MedicineListScreen(),
    );
  }
}