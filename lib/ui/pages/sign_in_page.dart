import 'package:flutter/material.dart';
import 'package:weatherforecast/core/container/injection.dart';
import 'package:weatherforecast/ui/controllers/sign_in_controller.dart';
import 'package:weatherforecast/ui/controllers/sign_up_controller.dart';
import 'package:weatherforecast/ui/pages/sign_up_page.dart';
import 'package:weatherforecast/ui/styles/decorations/input_decoration.dart';
import 'package:weatherforecast/ui/controllers/home_controller.dart';
import 'package:weatherforecast/ui/pages/home_page.dart';

class LoginPage extends StatefulWidget {
  final SignInController controller;

  const LoginPage({super.key, required this.controller});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _submitting = false;
  String? _error;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _submitting = true;
      _error = null;
    });
    final result = await widget.controller.doSignIn(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );
    result.fold((failure) => setState(() => _error = failure.message), (user) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Welcome, ${user.name}!')));
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => HomePage(controller: getIt.get<HomeController>()),
        ),
      );
    });
    if (mounted) setState(() => _submitting = false);
  }

  // InputDecoration _inputDecoration(String label) => InputDecoration(
  //   labelText: label,
  //   border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
  //   isDense: true,
  // );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 24),
                  Text(
                    'Sign in',
                    style: Theme.of(context).textTheme.headlineMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  if (_error != null) ...[
                    Text(
                      _error!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                  ],
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _emailController,
                          decoration: buildInputDecoration(label: 'Email'),
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          validator: (v) => (v == null || !v.contains('@'))
                              ? 'Enter a valid email'
                              : null,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _passwordController,
                          decoration: buildInputDecoration(label: 'Password'),
                          obscureText: true,
                          validator: (v) => (v == null || v.length < 6)
                              ? 'Min 6 characters'
                              : null,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: _submitting ? null : _submit,
                    child: _submitting
                        ? const SizedBox(
                            height: 18,
                            width: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Sign in'),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: _submitting
                        ? null
                        : () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => SignUpPage(
                                  controller: getIt.get<SignUpController>(),
                                ),
                              ),
                            );
                          },
                    child: const Text("Don't have an account? Sign up"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
