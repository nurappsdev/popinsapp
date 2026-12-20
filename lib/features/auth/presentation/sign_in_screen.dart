import 'package:flutter/material.dart';

import '../../../core/services/tts_service.dart';
import '../../setup_profile/presentation/setup_profile_screen.dart';
import '../domain/auth_validator.dart';
import 'create_account_screen.dart';
import 'widgets/auth_widgets.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({required this.ttsService, super.key});

  final TtsService ttsService;

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fix the errors above')),
      );
      return;
    }
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => SetupProfileScreen(ttsService: widget.ttsService),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 14),
                const AuthBackButton(),
                const SizedBox(height: 22),
                const AuthHeader(title: 'Sign in'),
                const SizedBox(height: 30),
                AuthTextField(
                  label: 'Email',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: AuthValidator.email,
                ),
                const SizedBox(height: 20),
                AuthTextField(
                  label: 'Password',
                  controller: _passwordController,
                  isPassword: true,
                  validator: AuthValidator.password,
                ),
                const SizedBox(height: 20),
                AuthTextField(
                  label: 'Password',
                  controller: _confirmController,
                  isPassword: true,
                  validator: (value) =>
                      AuthValidator.confirmPassword(value, _passwordController.text),
                ),
                const SizedBox(height: 110),
                AuthSwitchLink(
                  question: 'New to Popin?',
                  action: 'Create Account',
                  onTap: () => Navigator.of(context).pushReplacement(
                    MaterialPageRoute<void>(
                      builder: (_) =>
                          CreateAccountScreen(ttsService: widget.ttsService),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                AuthGradientButton(label: 'Create Account', onTap: _submit),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
