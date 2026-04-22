import 'package:flutter/material.dart';

import '../app_shared.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key, required this.onLogin, required this.onOpenSignup});

  final VoidCallback onLogin;
  final VoidCallback onOpenSignup;

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Login',
      subtitle: 'Sign in to continue shopping premium accessories.',
      buttonLabel: 'Login',
      onSubmit: onLogin,
      altText: "Don't have an account? Sign Up",
      onAltTap: onOpenSignup,
    );
  }
}

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key, required this.onSignup, required this.onOpenLogin});

  final VoidCallback onSignup;
  final VoidCallback onOpenLogin;

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Create Account',
      subtitle: 'Join The Shope Zone for elite electronics deals.',
      buttonLabel: 'Sign Up',
      onSubmit: onSignup,
      altText: 'Already have an account? Login',
      onAltTap: onOpenLogin,
    );
  }
}

class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.title,
    required this.subtitle,
    required this.buttonLabel,
    required this.onSubmit,
    required this.altText,
    required this.onAltTap,
  });

  final String title;
  final String subtitle;
  final String buttonLabel;
  final VoidCallback onSubmit;
  final String altText;
  final VoidCallback onAltTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppWallpaper(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(18),
                          child: const Image(
                            image: AssetImage('assets/images/logo.png'),
                            width: 110,
                            height: 110,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1E3A8A),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(subtitle),
                      const SizedBox(height: 18),
                      const TextField(
                        decoration: InputDecoration(
                          labelText: 'Email',
                          prefixIcon: Icon(Icons.mail_outline_rounded),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const TextField(
                        obscureText: true,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          prefixIcon: Icon(Icons.lock_outline_rounded),
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: onSubmit,
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFF2563EB),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          child: Text(buttonLabel),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Center(
                        child: TextButton(
                          onPressed: onAltTap,
                          child: Text(
                            altText,
                            style: const TextStyle(
                              color: Color(0xFF1E3A8A),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

