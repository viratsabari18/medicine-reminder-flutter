import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medicine_reminder/presentation/dashboard/dashboard_page.dart';
import 'package:medicine_reminder/presentation/history/history_page.dart';
import 'package:medicine_reminder/presentation/medicine/add/add_medicine_page.dart';
import 'package:medicine_reminder/presentation/medicine/edit/edit_medicine_page.dart';
import 'package:medicine_reminder/presentation/medicine/list/medicine_list_page.dart';
import 'package:medicine_reminder/presentation/reminder/reminder_page.dart';
import 'package:medicine_reminder/presentation/settings/settings_page.dart';
import 'package:medicine_reminder/presentation/splash/splash_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    // Splash Route
    GoRoute(
      path: '/splash',
      name: 'splash',
      builder: (context, state) => const SplashPage(),
    ),
    
    // Dashboard Route
    GoRoute(
      path: '/dashboard',
      name: 'dashboard',
      builder: (context, state) => const DashboardPage(),
    ),
    
    // Reminder Route
    GoRoute(
      path: '/reminder',
      name: 'reminder',
      builder: (context, state) {
        final occurrenceId = state.uri.queryParameters['occurrenceId'];
        return ReminderPage(occurrenceId: occurrenceId);
      },
    ),
    
    // Medicine List Route
    GoRoute(
      path: '/medicines',
      name: 'medicines',
      builder: (context, state) => const MedicineListPage(),
    ),
    
    // Add Medicine Route
    GoRoute(
      path: '/add-medicine',
      name: 'add-medicine',
      builder: (context, state) => const AddMedicinePage(),
    ),
    
    // Edit Medicine Route with ID parameter
    GoRoute(
      path: '/edit-medicine/:id',
      name: 'edit-medicine',
      builder: (context, state) {
        final id = state.pathParameters['id'] ?? '';
        return EditMedicinePage(medicineId: id);
      },
    ),
    
    // History Route
    GoRoute(
      path: '/history',
      name: 'history',
      builder: (context, state) => const HistoryPage(),
    ),
    
    // Settings Route
    GoRoute(
      path: '/settings',
      name: 'settings',
      builder: (context, state) => const SettingsPage(),
    ),
    
    // Handle 404 - Redirect to Dashboard
    GoRoute(
      path: '/:any',
      name: 'notFound',
      redirect: (context, state) => '/dashboard',
    ),
  ],
);

// Navigation Helper Methods
class AppRouterHelper {
  static void goToSplash(BuildContext context) {
    context.go('/splash');
  }

  static void goToDashboard(BuildContext context) {
    context.go('/dashboard');
  }

  static void goToReminder(BuildContext context, {String? occurrenceId}) {
    if (occurrenceId != null) {
      context.go('/reminder?occurrenceId=$occurrenceId');
    } else {
      context.go('/reminder');
    }
  }

  static void goToMedicines(BuildContext context) {
    context.go('/medicines');
  }

  static void goToAddMedicine(BuildContext context) {
    context.go('/add-medicine');
  }

  static void goToEditMedicine(BuildContext context, String id) {
    context.go('/edit-medicine/$id');
  }

  static void goToHistory(BuildContext context) {
    context.go('/history');
  }

  static void goToSettings(BuildContext context) {
    context.go('/settings');
  }

  static void pushReplacementToDashboard(BuildContext context) {
    context.go('/dashboard');
  }

  static void pushReplacementToSplash(BuildContext context) {
    context.go('/splash');
  }
}

// Extension for easier navigation
extension NavigationExtensions on BuildContext {
  void goToDashboard() => AppRouterHelper.goToDashboard(this);
  void goToMedicines() => AppRouterHelper.goToMedicines(this);
  void goToHistory() => AppRouterHelper.goToHistory(this);
  void goToSettings() => AppRouterHelper.goToSettings(this);
  void goToAddMedicine() => AppRouterHelper.goToAddMedicine(this);
  void goToEditMedicine(String id) => AppRouterHelper.goToEditMedicine(this, id);
  void goToReminder({String? occurrenceId}) => AppRouterHelper.goToReminder(this, occurrenceId: occurrenceId);
  void goToSplash() => AppRouterHelper.goToSplash(this);
}