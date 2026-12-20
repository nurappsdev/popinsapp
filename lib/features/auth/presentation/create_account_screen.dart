import 'package:flutter/material.dart';

import '../../../core/services/tts_service.dart';
import '../../setup_profile/presentation/setup_profile_screen.dart';
import '../domain/auth_validator.dart';
import 'sign_in_screen.dart';
import 'widgets/auth_widgets.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({required this.ttsService, super.key});

  final TtsService ttsService;

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _submit() {
    // Temporary, until the API is ready: clicking Create Account goes
    // straight to Setup Profile without validation/API call.
    // TODO(api): validate the form and call the create-account API here,
    // then navigate to Setup Profile on success.
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => SetupProfileScreen(ttsService: widget.ttsService),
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
                const AuthHeader(title: 'Create Account'),
                SizedBox(height: height * 0.034),
                AuthTextField(
                  label: 'Enter your name',
                  controller: _nameController,
                  keyboardType: TextInputType.name,
                  validator: AuthValidator.name,
                ),
                const SizedBox(height: 20),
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
                SizedBox(height: height * 0.027),
                AuthSwitchLink(
                  question: 'Already have an account ?',
                  action: 'Sign in',
                  onTap: () => Navigator.of(context).pushReplacement(
                    MaterialPageRoute<void>(
                      builder: (_) =>
                          SignInScreen(ttsService: widget.ttsService),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                AuthGradientButton(label: 'Create Account', onTap: _submit),
                const SizedBox(height: 22),
                const SocialButtons(),
                SizedBox(height: height * 0.036),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
