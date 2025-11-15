import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unping_ui/unping_ui.dart';
import 'package:unping_ui_test/theme.dart';
import '../cubit/registration_cubit.dart';
import '../cubit/registration_state.dart';
import 'success_view.dart';

class RegistrationView extends StatelessWidget {
  const RegistrationView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegistrationCubit(),
      child: const _RegistrationForm(),
    );
  }
}

class _RegistrationForm extends StatefulWidget {
  const _RegistrationForm();

  @override
  State<_RegistrationForm> createState() => _RegistrationFormState();
}

class _RegistrationFormState extends State<_RegistrationForm> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    context.read<RegistrationCubit>().submitRegistration(
      fullName: _fullNameController.text,
      email: _emailController.text,
      password: _passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<RegistrationCubit, RegistrationState>(
      listener: (context, state) {
        if (state is RegistrationSuccess) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (context) =>
                  SuccessView(registrationData: state.registrationData),
            ),
          );
        } else if (state is RegistrationError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: Colors.red),
          );
        }
      },
      child: Scaffold(
        backgroundColor: appTheme.colorScheme.surface,
        body: LayoutBuilder(
          builder: (context, constraints) {
            return Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24.0,
                  vertical: 48.0,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: constraints.maxWidth > 600 ? 500 : constraints.maxWidth * 0.9,
                    minHeight: constraints.maxHeight - 96,
                  ),
                  child: BlocBuilder<RegistrationCubit, RegistrationState>(
                    builder: (context, state) {
                      final cubit = context.read<RegistrationCubit>();

                      final isSubmitting = state is RegistrationSubmitting;

                      return Form(
                        key: _formKey,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Header
                            Avatars.image(
                              imageUrl: 'https://via.placeholder.com/150',
                              size: AvatarSize.lg,
                              fallback: Avatars.initials(
                                name: 'John Doe',
                                size: AvatarSize.lg,
                              ),
                            ),
                            const Text(
                              'Create Account',
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Sign up to get started',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 48),

                            // Full Name Field
                            Inputs.text(
                              controller: _fullNameController,
                              label: 'Full Name',
                              placeholder: 'Enter your full name',
                              prefixIcon: Icons.person_outline,
                              onChanged: cubit.updateFullName,

                              //   validator: cubit.validateFullName,
                            ),
                            const SizedBox(height: 20),

                            // Email Field
                            Inputs.text(
                              controller: _emailController,
                              label: 'Email',
                              placeholder: 'Enter your email',
                              prefixIcon: Icons.email_outlined,
                              keyboardType: TextInputType.emailAddress,
                              onChanged: cubit.updateEmail,
                              //   validator: cubit.validateEmail,
                            ),
                            const SizedBox(height: 20),

                            // Password Field
                            Inputs.password(
                              placeholder: 'Enter your password',
                              controller: _passwordController,
                              onChanged: cubit.updatePassword,
                              onSubmitted: (_) =>
                                  FocusScope.of(context).nextFocus(),

                              // لإدارة إظهار وإخفاء الباسوورد
                              // إذا تريد ربط التبديل بداخل الـ cubit:
                              showStrengthIndicator: false,
                            ),
                            const SizedBox(height: 20),

                            // Confirm Password Field
                            Inputs.password(
                              placeholder: 'Confirm your password',
                              controller: _confirmPasswordController,
                              onChanged: cubit.updateConfirmPassword,
                              onSubmitted: (_) => _handleSubmit(),

                              showStrengthIndicator: false,
                            ),
                            const SizedBox(height: 20),

                            // Submit Button
                            Buttons.filled(
                              text: isSubmitting
                                  ? 'Creating Account...'
                                  : 'Create Account',
                              onPressed: isSubmitting ? null : _handleSubmit,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
