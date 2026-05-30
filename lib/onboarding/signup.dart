import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:mypamba/auth/login.dart';
import 'package:mypamba/auth/sign_up.dart';
import 'package:mypamba/onboarding/login.dart';
import 'package:mypamba/onboarding/splash_screen.dart';
import 'package:mypamba/onboarding/user_dates.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignupState();
}

class _SignupState extends State<SignUpPage>
    with SingleTickerProviderStateMixin {

  late AnimationController _animationController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _rotateAnimation;

  bool _isLoading = false;


  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
  TextEditingController();


  @override
  void initState() {
    super.initState();

    _animationController =
    AnimationController(vsync: this, duration: const Duration(seconds: 2))
      ..repeat(reverse: true);

    _pulseAnimation =
        Tween<double>(begin: 0.95, end: 1.05).animate(CurvedAnimation(
          parent: _animationController,
          curve: Curves.easeInOut,
        ));

    _rotateAnimation =
        Tween<double>(begin: -0.02, end: 0.02).animate(CurvedAnimation(
          parent: _animationController,
          curve: Curves.easeInOut,
        ));
  }

  @override
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: const Color(0xFF2A1B3D),
      body: SafeArea(
        child: Stack(
          children: [
            // Background Image
            Positioned.fill(
              child: Image.asset(
                'assets/images/girl.jpg',
                fit: BoxFit.cover,
              ),
            ),

            // Dark overlay (for readability)
            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.4),
              ),
            ),

            SingleChildScrollView(
              keyboardDismissBehavior:
              ScrollViewKeyboardDismissBehavior.onDrag,
              child: Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Column(
                  children: [
                    const SizedBox(height: 10),

                    // Header Section
                    Center(
                      child: Column(
                        children: [
                          const Text(
                            'Sign Up',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.5,
                            ),
                          ),

                          const SizedBox(height: 25),

                          // Animated Logo
                          AnimatedBuilder(
                            animation: _animationController,
                            builder: (context, child) {
                              return Transform.scale(
                                scale: _pulseAnimation.value,
                                child: Transform.rotate(
                                  angle: _rotateAnimation.value,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color:
                                          Colors.purple.withOpacity(0.5),
                                          blurRadius: 25,
                                          spreadRadius: 6,
                                        ),
                                      ],
                                    ),
                                    child: const CircleAvatar(
                                      backgroundColor: Color(0xFF3D0A7A),
                                      radius: 75,
                                      child: ClipOval(
                                        child: Image(
                                          image: AssetImage(
                                              'assets/images/pamba.png'),
                                          height: 130,
                                          width: 130,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Glass-style Form Container
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 25),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.15),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Provide your details below',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 17,
                              letterSpacing: 0.6,
                            ),
                          ),

                          const SizedBox(height: 20),

                          _captureUserInfo(),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _captureUserInfo() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          _showTextFields(
            hint: 'Enter your username',
            icon: Icons.person_outline,
            controller: usernameController,
          ),
          const SizedBox(height: 16),
          _showTextFields(
            hint: 'Enter your email',
            icon: Icons.email_outlined,
            controller: emailController,
          ),
          const SizedBox(height: 16),
          _showTextFields(
            hint: 'Enter your password',
            icon: Icons.lock_outline,
            controller: passwordController,
            isVisible: true,
          ),
          const SizedBox(height: 16),
          _showTextFields(
            hint: 'Confirm password',
            icon: Icons.lock_outline,
            controller: confirmPasswordController,
            isVisible: true,
          ),

          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () async {
              // Check required fields first
              if (usernameController.text.isEmpty ||
                  emailController.text.isEmpty ||
                  passwordController.text.isEmpty ||
                  confirmPasswordController.text.isEmpty) {
                _showResult(
                  message: 'Please fill in all fields',
                  color: Colors.red,
                );
                return;
              }

              // Check password match
              if (passwordController.text != confirmPasswordController.text) {
                _showResult(
                  message: 'Passwords do not match',
                  color: Colors.red,
                );
                return;
              }

              setState(() => _isLoading = true);

              try {
                final result = await signUp(
                  userName: usernameController.text,
                  email: emailController.text,
                  password: passwordController.text,
                );

                if (result.success) {
                  _showResult(
                    message: 'Account created successfully\nYour username is ${result.userName}',
                    color: Colors.green,
                  );
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                  );
                } else {
                  _showResult(
                    message: result.detail.isNotEmpty ? result.detail : 'An error has occurred',
                    color: Colors.red,
                  );
                }
              } catch (e) {
                _showResult(
                  message: '$e',
                  color: Colors.red,
                );
              } finally {
                setState(() => _isLoading = false);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius:
                BorderRadius.circular(15),
              ),
            ),
            child: _isLoading
                ? const CircularProgressIndicator(
              color: Colors.white,
            )
                : const Text(
              'Sign Up',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                letterSpacing: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _showTextFields({
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    bool isVisible = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: isVisible,
      style: const TextStyle(color: Colors.black87),
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon, color: Colors.purple),
        fillColor: Colors.white,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  void _showResult({
    required String message,
    required Color color,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
      ),
    );
  }
}