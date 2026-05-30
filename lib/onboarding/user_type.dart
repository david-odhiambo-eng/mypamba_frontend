import 'package:flutter/material.dart';
import 'package:mypamba/constants/color_consts.dart';
import 'package:mypamba/onboarding/login.dart';
import 'package:mypamba/onboarding/user_dates.dart';
import 'package:mypamba/roles/post_role.dart';
import 'package:mypamba/views/landing_page.dart';
import 'package:mypamba/views/partner_view.dart';

import '../sharedPreference/shared_prefs.dart';

class UserType extends StatefulWidget {
  const UserType({super.key});

  @override
  State<UserType> createState() => _UserTypeState();
}

class _UserTypeState extends State<UserType> {
  bool _isLoading = false;
  //getting user Id from shared preferences
  Future<String?> _getUserId(){
    return getUserId();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Text(
                'Choose your role',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Select how you want to use the app',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 30),

              Expanded(
                child: ListView(
                  children: [
                    _buildCard(
                      title: _isLoading ? 'Saving...' : 'Owner',
                      subtitle: 'Track and manage your cycle',
                      imagePath: 'assets/images/girl.jpg',
                      onTap: ()async{
                        try{
                          setState(() {
                            _isLoading = true;
                          });
                          final id = await _getUserId();
                          final response = await postRole(
                              role: 'owner',
                              userId: id!
                          );
                          if(response.success){
                            _showMessage(
                                color: Colors.green, message: 'Successfully');
                            Navigator.pushReplacement(context,
                                MaterialPageRoute(builder: (context) => UserDates()));
                          }
                        }catch(e){
                          _showMessage(
                              color: Colors.red, message: 'An error occurred, try again');
                        }finally{
                          setState(() {
                            _isLoading = false;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 20),
                    _buildCard(
                      title:_isLoading ? 'Saving...' : 'Partner',
                      subtitle: 'Support and stay informed',
                      imagePath: 'assets/images/boy.jpg',
                      onTap: ()async{
                        try{
                          setState(() {
                            _isLoading = true;
                          });
                          final id = await _getUserId();
                          final response = await postRole(
                              role: 'partner',
                              userId: id!
                          );
                          if(response.success){
                            _showMessage(
                                color: Colors.green, message: 'Successfully');
                            Navigator.pushReplacement(context,
                                MaterialPageRoute(builder: (context) => PartnerView()));
                          }
                        }catch(e){
                          _showMessage(
                              color: Colors.red, message: 'An error occurred, try again');
                        }finally{
                          setState(() {
                            _isLoading = false;
                          });
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard({
    required String title,
    required String subtitle,
    required String imagePath,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 220,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                imagePath,
                fit: BoxFit.cover,
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withOpacity(0.1),
                      Colors.black.withOpacity(0.7),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        onPressed: onTap,
                        child: const Text('Continue'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  //message container
void _showMessage({required Color color, required String message}){
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message),
          backgroundColor:color,
        ));
}
}
