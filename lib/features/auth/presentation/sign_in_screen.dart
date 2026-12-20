import 'package:flutter/material.dart';

import '../../../core/services/tts_service.dart';
import '../../home/presentation/home_screen.dart';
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
        builder: (_) => HomeScreen(ttsService: widget.ttsService),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final width = size.width;
    final height = size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: (width * 0.07).clamp(20.0, 36.0),
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: height * 0.016),
                const AuthBackButton(),
                SizedBox(height: height * 0.025),
                const AuthHeader(title: 'Sign in'),
                SizedBox(height: height * 0.034),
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
                  validator: (value) => AuthValidator.confirmPassword(
                    value,
                    _passwordController.text,
                  ),
                ),
                SizedBox(height: height * 0.12),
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
                SizedBox(height: height * 0.036),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
