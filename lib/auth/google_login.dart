import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;
import 'package:mypamba/auth/sign_up.dart';
import 'package:mypamba/onboarding/user_type.dart';

import '../onboarding/splash_screen.dart';
import '../roles/get_roles.dart';
import '../sharedPreference/shared_prefs.dart';
import '../views/landing_page.dart';
import '../views/partner_view.dart';

Future<void> signInWithGoogle(CallBackAction callback, BuildContext context) async {
  try {
    // Trigger the authentication flow
    final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

    if (googleUser == null) {
      // User canceled the Google Sign-In process
      callback(false, "Google sign-in canceled by user");
      return;
    }

    // Obtain the auth details from the request
    final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

    // Create a new credential
    final AuthCredential credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    // Sign in/up to Firebase with the Google credential
    final UserCredential userCredential =
    await FirebaseAuth.instance.signInWithCredential(credential);

    // Check if the user was newly created
    if (userCredential.additionalUserInfo?.isNewUser ?? false) {
      final user = userCredential.user!;
      Map<String, dynamic> update  = {
        "username":user.displayName,
        "email": user.email,
        "userId":user.uid
      };
      final result = await signUp(
          userName: user.displayName!,
          email: user.email!,
      );

      if(result.success){
        await googleLogin(email: user.email!);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const UserType()),
        );
      }
    }else{
      final user = userCredential.user!;
      // get access token
      final result = await googleLogin(email: user.email!);
      callback(true, "Logged in with Google successfully!");
      if(result.success){
        checkRolesAndNavigate(context);
      }
    }
  } on FirebaseAuthException catch (e) {
    // Handle Firebase-specific exceptions
    String message = "";
    if (e.code == "account-exists-with-different-credential") {
      message = "Account exists with a different credential.";
    } else if (e.code == "invalid-credential") {
      message = "Invalid credential.";
    } else {
      message = "Error. ${e.toString()}";
    }
    callback(false, message);
  } catch (e) {
    // Handle other unexpected exceptions
    callback(false, 'An unknown error occurred: ${e.toString()}');
  }
}

typedef CallBackAction = void Function(bool success, String message);
//access token and id
Future<String?> _getAccessToken(){
  return getAccessToken();
}

//get access token getAccessToken()
Future<String?> _getRoleId(){
  return getDateRoleId();
}
//checking roles and state for navigation
//getting roles
void checkRolesAndNavigate(BuildContext context)async{
  final userId = await getUserId();
  try{
    final role = await getRole(userId: userId!);
    final accessToken = await _getAccessToken();
    final roleId = await _getRoleId();
    if((role.role == 'partner' && accessToken != null) ||
        (role.role == 'partner' && roleId != null)){
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (context) => PartnerView()));
    }else if((role.role == 'owner' && accessToken != null) ||
        (roleId != null && role.role == 'owner')){
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (context) => LandingPage()));
    }else{
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (context) => UserType())
      );
    }
  }catch(e){}

}

//consuming backend for google login

class Login {
  bool success;
  String id;
  String accessToken;
  String tokenType;

  Login({
    required this.accessToken,
    required this.success,
    required this.id,
    required this.tokenType,
  });

  factory Login.fromJson(Map<String, dynamic>json){
    return Login(
        accessToken: json['access_token'] ?? '',
        success: json['success'] ?? false,
        id: json['id'] ?? '',
        tokenType: json['token_type'] ?? '',

    );
  }
}
Future<Login> googleLogin({
  required String email,
})async{
  final baseUrl = dotenv.env['BASE_URL']!;
  final url = Uri.parse('$baseUrl/google-login/$email');

  final Map<String, String> headers = {
    'Content-Type' : 'application/json'
  };


  try{
    final response = await http.get(
        url,
        headers: headers,
    );

    if(response.statusCode == 200){
      final  data = jsonDecode(response.body);
      saveUserId(id: data['id']);
      saveAccessToken(accessToken: data['access_token']);
      return Login.fromJson(data);
    }else{
      final errorData = jsonDecode(response.body);
      return Login.fromJson(errorData);
    }
  }catch(e){
    throw Exception('$e');
  }

}
