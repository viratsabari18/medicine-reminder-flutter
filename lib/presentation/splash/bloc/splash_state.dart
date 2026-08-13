import 'package:equatable/equatable.dart';

abstract class SplashState extends Equatable {
  const SplashState();

  @override
  List<Object?> get props => [];
}

class SplashInitial extends SplashState {
  const SplashInitial();
}

class SplashLoading extends SplashState {
  const SplashLoading();
}

class SplashChecking extends SplashState {
  const SplashChecking();
}

class SplashLoaded extends SplashState {
  final bool hasActiveMedicines;
  const SplashLoaded({required this.hasActiveMedicines});
  @override
  List<Object?> get props => [hasActiveMedicines];
}

class SplashCompleted extends SplashState {
  final bool hasActiveMedicines;
  const SplashCompleted({required this.hasActiveMedicines});
  @override
  List<Object?> get props => [hasActiveMedicines];
}

class SplashError extends SplashState {
  final String message;
  const SplashError({required this.message});
  @override
  List<Object?> get props => [message];
}