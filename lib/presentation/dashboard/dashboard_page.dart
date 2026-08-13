import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medicine_reminder/presentation/dashboard/bloc/dashboard_bloc.dart';
import 'package:medicine_reminder/presentation/dashboard/bloc/dashboard_event.dart';
import 'package:medicine_reminder/presentation/dashboard/dashboard_screen.dart';
import 'package:medicine_reminder/injection/dependency_injection.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
create: (context) => getIt<DashboardBloc>()
  ..add(const DashboardStarted()),
      child: const DashboardScreen(),
    );
  }
}