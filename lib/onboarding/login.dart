import 'package:flutter/material.dart';
import 'package:mypamba/auth/google_login.dart';
import 'package:mypamba/auth/login.dart';
import 'package:mypamba/onboarding/signup.dart';
import 'package:mypamba/onboarding/splash_screen.dart';
import 'package:mypamba/onboarding/user_dates.dart';
import 'package:mypamba/onboarding/user_type.dart';

import '../auth/sign_up.dart';

class LoginPage extends StatefulWidget {
  const LoginPage ({super.key});

  @override
  State<LoginPage > createState() => _SignupState();
}

class _SignupState extends State<LoginPage > with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _rotateAnimation;
  bool _isLoading = false;
  bool _isGoogleLoading = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );

    _rotateAnimation = Tween<double>(begin: -0.02, end: 0.02).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  //login with google
  Future<void> _handleGoogleSignIn() async {
    setState(() => _isGoogleLoading = true);

    await signInWithGoogle((success, message) {
      if (!mounted) return;

      setState(() => _isGoogleLoading = false);

      _showMessage(
        message: message,
        color: success ? Colors.green : Colors.red,
      );

    }, context);
  }

  @override
  void dispose() {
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


            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.4),
              ),
            ),

            SingleChildScrollView(
              keyboardDismissBehavior:
              ScrollViewKeyboardDismissBehavior.onDrag,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Column(
                  children: [
                    const SizedBox(height: 10),

                    // Header Section
                    Center(
                      child: Column(
                        children: [
                          const Text(
                            'Login',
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
                                          color: Colors.purple.withOpacity(0.5),
                                          blurRadius: 25,
                                          spreadRadius: 6,
                                        ),
                                      ],
                                    ),
                                    child: CircleAvatar(
                                      backgroundColor: Color(0xFF3D0A7A),
                                      radius: 75,
                                      child: ClipOval(
                                        child: Image.asset(
                                          'assets/images/pamba.png',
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

                    // Glass-style content container (same theme, just refined)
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
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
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
    TextEditingController usernameController = TextEditingController();
    TextEditingController emailController = TextEditingController();
    TextEditingController passwordController = TextEditingController();
    TextEditingController confirmPasswordController = TextEditingController();

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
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
          const SizedBox(height: 30),
          _loginUser(
              buttonText: _isLoading ? 'Waiting...' : 'Login',
              onTap: ()async{
                if(emailController.text.isEmpty ||
                    passwordController.text.isEmpty){
                  _showMessage(message: 'All fields must be filled',
                      color: Colors.red
                  );
                }else{
                  setState(() {
                    _isLoading = true;
                  });
                  try{
                    final response = await login(
                        email: emailController.text,
                        password: passwordController.text
                    );
                    if(response.success){
                      _showMessage(
                          message: 'Welcome, Login is successful',
                          color: Colors.green
                      );
                      Navigator.pushReplacement(context,
                          MaterialPageRoute(
                              builder: (context) => UserType()));

                    }else{
                      _showMessage(
                          message: response.detail,
                          color: Colors.red
                      );
                    }
                  }catch(e){
                    _showMessage(
                        message: '$e',
                        color: Colors.red
                    );
                  }finally{
                    setState(() {
                      _isLoading = false;
                    });
                  }
                }
              },
              backGroundColor: Colors.purple,
              foreGroundColor: Colors.white, image: null
          ),
          SizedBox(height: 10,),
          Text('OR',style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold
          ),
          ),
          SizedBox(height: 10,),
          _loginUser(
            buttonText: _isGoogleLoading ? 'Waiting for google...' : 'Login With Google',
            onTap: (){
              _handleGoogleSignIn();
            },
            backGroundColor: Colors.blue,
            foreGroundColor: Colors.white,
            image: CircleAvatar(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset('assets/images/google.PNG'),
                )
            ),
          ),
          SizedBox(height: 10,),
          Row(
            children: [
              Text("Don't have an account?", style: TextStyle(color: Colors.white),),
              TextButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(
                    builder: (context) => SignUpPage()
                ));
              },
                  child: Text('Sign Up',style: TextStyle(color: Colors.white))
              )
            ],
          )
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
        hintStyle: TextStyle(color: Colors.grey[600]),
        prefixIcon: Icon(icon, color: Colors.purple),
        fillColor: Colors.white,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.purple, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      ),
    );
  }
  //login button
Widget _loginUser({
    required String buttonText,
    required VoidCallback onTap,
    required Color backGroundColor,
    required Color foreGroundColor,
  required Widget? image
}){
    return ElevatedButton(
      onPressed:onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: backGroundColor,
        foregroundColor: foreGroundColor ,
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        elevation: 5,
        shadowColor: Colors.purple.withOpacity(0.5),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ?image,
            Text(
              buttonText,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
      )
    );
}

//show error or success
void _showMessage({
    required String message,
  required Color color
}){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content:Text(message),
      backgroundColor: color,
    ));
}
}