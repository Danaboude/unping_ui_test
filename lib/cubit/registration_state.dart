import 'package:equatable/equatable.dart';
import '../models/registration_data.dart';

abstract class RegistrationState extends Equatable {
  const RegistrationState();

  @override
  List<Object?> get props => [];
}

class RegistrationInitial extends RegistrationState {
  const RegistrationInitial();
}

class RegistrationFormState extends RegistrationState {
  final bool obscurePassword;
  final bool obscureConfirmPassword;
  final bool isSubmitting;
  final String? fullName;
  final String? email;
  final String? password;
  final String? confirmPassword;

  const RegistrationFormState({
    this.obscurePassword = true,
    this.obscureConfirmPassword = true,
    this.isSubmitting = false,
    this.fullName,
    this.email,
    this.password,
    this.confirmPassword,
  });

  RegistrationFormState copyWith({
    bool? obscurePassword,
    bool? obscureConfirmPassword,
    bool? isSubmitting,
    String? fullName,
    String? email,
    String? password,
    String? confirmPassword,
  }) {
    return RegistrationFormState(
      obscurePassword: obscurePassword ?? this.obscurePassword,
      obscureConfirmPassword:
          obscureConfirmPassword ?? this.obscureConfirmPassword,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
    );
  }

  @override
  List<Object?> get props => [
        obscurePassword,
        obscureConfirmPassword,
        isSubmitting,
        fullName,
        email,
        password,
        confirmPassword,
      ];
}

class RegistrationSubmitting extends RegistrationState {
  const RegistrationSubmitting();
}

class RegistrationSuccess extends RegistrationState {
  final RegistrationData registrationData;

  const RegistrationSuccess(this.registrationData);

  @override
  List<Object?> get props => [registrationData];
}

class RegistrationError extends RegistrationState {
  final String message;

  const RegistrationError(this.message);

  @override
  List<Object?> get props => [message];
}

