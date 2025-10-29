import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'firebase_options.dart';
import 'prov/prov.dart';
import 'components/app_colors.dart';
import 'views/auth/auth_view.dart';
import 'views/auth/forget_password_view.dart';
import 'views/auth/widgets/verficode.dart';
import 'views/main/main_view.dart';
import 'views/myOrders/widgets/mapDetails.dart';
import 'views/notifcat/notificat.dart';
import 'views/onboarding/onboarding_view.dart';
import 'views/splash/splash_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    debugPrint(" Firebase initialized successfully");
  } catch (e, s) {
    debugPrint(" Firebase initialization failed: $e\n$s");
  }

  try {
    await Hive.initFlutter();
    await Future.wait([
      Hive.openBox('language'),
      Hive.openBox('token'),
      Hive.openBox('name'),
      Hive.openBox('image'),
    ]);
    debugPrint(" Hive boxes opened successfully");
  } catch (e, s) {
    debugPrint(" Hive initialization failed: $e\n$s");
  }

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      systemNavigationBarColor: Colors.transparent,
      statusBarColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.dark,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarDividerColor: Colors.transparent,
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => Control(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          fontFamily: 'Cairo',
          primaryColor: AppColors.textPrimary,
          scaffoldBackgroundColor: AppColors.white,
        ),
        routes: {
          "auth": (context) =>  AuthView(),
          "board": (context) =>  OnboardingView1(),
          'ForgetPasswordView': (context) =>  ForgetPasswordView(),
          'VerfiCode': (context) =>  VerfiCode(),
          'notificat': (context) =>  NotificationsView(),
          'MapDetails': (context) =>  MapDetails(),
        },
        home:  SplashView(),
      ),
    );
  }
}
