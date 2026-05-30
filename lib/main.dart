import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:mypamba/onboarding/login.dart';
import 'package:mypamba/onboarding/splash_screen.dart';
import 'package:mypamba/onboarding/user_type.dart';
import 'package:mypamba/provider/pregnancy_provider.dart';
import 'package:mypamba/sharedPreference/shared_prefs.dart';
import 'package:mypamba/updates/playstore_updates.dart';
import 'package:provider/provider.dart';
import 'dates/phase_dates.dart';
import 'firebase_options.dart';
import 'onboarding/user_dates.dart';


Future<void> main()async{
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  try{
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    //implementing firebase analytics
    FirebaseAnalytics.instance.setAnalyticsCollectionEnabled(true);
  }catch(e){
    //debugPrint('$e');
  }
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => PregnancyProvider()),
      ],
      child: MyPamba(),
    )
  );
}

class MyPamba extends StatefulWidget {
  const MyPamba({super.key});

  @override
  State<MyPamba> createState() => _MyPambaState();
}

class _MyPambaState extends State<MyPamba> {
  @override
  void initState(){
    super.initState();
    //playStore updates
    checkForUpdates();
  }
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      home: FutureBuilder(
          future: getAccessToken(),
          builder: (context, snapshot){
            if(snapshot.connectionState == ConnectionState.waiting){
              return CircularProgressIndicator();
            }else if(!snapshot.hasData){
              return const LoginPage();
            }else{
              return const SplashScreen();
            }
          }
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}





