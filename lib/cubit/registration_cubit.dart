import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/registration_data.dart';
import 'registration_state.dart';

class RegistrationCubit extends Cubit<RegistrationState> {
  RegistrationCubit() : super(const RegistrationFormState());

  void togglePasswordVisibility() {
    final currentState = state;
    if (currentState is RegistrationFormState) {
      emit(currentState.copyWith(
        obscurePassword: !currentState.obscurePassword,
      ));
    }
  }

  void toggleConfirmPasswordVisibility() {
    final currentState = state;
    if (currentState is RegistrationFormState) {
      emit(currentState.copyWith(
        obscureConfirmPassword: !currentState.obscureConfirmPassword,
      ));
    }
  }

  void updateFullName(String value) {
    final currentState = state;
    if (currentState is RegistrationFormState) {
      emit(currentState.copyWith(fullName: value));
    }
  }

  void updateEmail(String value) {
    final currentState = state;
    if (currentState is RegistrationFormState) {
      emit(currentState.copyWith(email: value));
    }
  }

  void updatePassword(String value) {
    final currentState = state;
    if (currentState is RegistrationFormState) {
      emit(currentState.copyWith(password: value));
    }
  }

  void updateConfirmPassword(String value) {
    final currentState = state;
    if (currentState is RegistrationFormState) {
      emit(currentState.copyWith(confirmPassword: value));
    }
  }

  String? validateFullName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Full name is required';
    }
    if (value.length < 2) {
      return 'Full name must be at least 2 characters';
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }
    return null;
  }

  String? validateConfirmPassword(String? value, String? password) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    if (value != password) {
      return 'Passwords do not match';
    }
    return null;
  }

  Future<void> submitRegistration({
    required String fullName,
    required String email,
    required String password,
  }) async {
    final currentState = state;
    if (currentState is! RegistrationFormState) {
      return;
    }

    // Prevent double submission
    if (currentState.isSubmitting) {
      return;
    }

    // Validate all fields
    final fullNameError = validateFullName(fullName);
    final emailError = validateEmail(email);
    final passwordError = validatePassword(password);
    final confirmPasswordError =
        validateConfirmPassword(currentState.confirmPassword, password);

    if (fullNameError != null ||
        emailError != null ||
        passwordError != null ||
        confirmPasswordError != null) {
      // Validation errors will be shown by the form
      return;
    }

    // Start submission
    emit(const RegistrationSubmitting());

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      final registrationData = RegistrationData(
        fullName: fullName.trim(),
        email: email.trim(),
        password: password,
      );

      emit(RegistrationSuccess(registrationData));
    } catch (e) {
      emit(RegistrationError(
        e.toString().contains('Exception')
            ? 'Registration failed. Please try again.'
            : 'An unexpected error occurred. Please try again.',
      ));
    }
  }

  void reset() {
    emit(const RegistrationFormState());
  }
}

