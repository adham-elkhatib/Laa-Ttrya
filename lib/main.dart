import 'package:flutter/material.dart';
import 'package:laa_ttrya/Presentation/Screens/Auth/landing.screen.dart';
import 'package:laa_ttrya/Presentation/Screens/Auth/sign_in.screen.dart';
import 'package:laa_ttrya/Presentation/Screens/Auth/sign_up.screen.dart';
import 'package:laa_ttrya/Presentation/Screens/Get%20Started/get_started.screen.dart';
import 'package:laa_ttrya/Presentation/Screens/Preferences/preferences.screen.dart';
import 'package:laa_ttrya/theme.dart';

import 'Domain/Services/App/app.service.dart';
import 'Domain/Services/Auth/AuthService.dart';
import 'Domain/Services/Firebase/firebase.service.dart';
import 'Presentation/Screens/Home/home.screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await App.initialize(AppEnvironment.dev);

  await FirebaseService.initialize();

  runApp(const LaaTtryaApp());
}

class LaaTtryaApp extends StatelessWidget {
  const LaaTtryaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: MaterialTheme.lightScheme().toColorScheme(),
      ),
      // highContrastTheme: ThemeData(
      //   useMaterial3: true,
      //   colorScheme: MaterialTheme.lightHighContrastScheme().toColorScheme(),
      // ),
      // darkTheme: ThemeData(
      //   useMaterial3: true,
      //   colorScheme: MaterialTheme.darkScheme().toColorScheme(),
      // ),
      // highContrastDarkTheme: ThemeData(
      //   useMaterial3: true,
      //   colorScheme: MaterialTheme.darkHighContrastScheme().toColorScheme(),
      // ),
      home: StreamBuilder(
        stream: AuthService().isUserLoggedIn(),
        builder: (builder, snapshot) {
          if (snapshot.hasData) {
            return const HomeScreen();
          } else {
            return const LandingScreen();
          }
        },
      ),
      // initialRoute: '/splashScreen',
      routes: <String, WidgetBuilder>{
        // '/splashScreen': (BuildContext context) => const SplashScreen(),
        '/landingScreen': (BuildContext context) => const LandingScreen(),
        '/signInScreen': (BuildContext context) => const SignInScreen(),
        '/signUpScreen': (BuildContext context) => const SignUpScreen(),
        '/homeScreen': (BuildContext context) => const HomeScreen(),
        '/getStartedScreen': (BuildContext context) => const GetStartedScreen(),
        '/preferencesScreen': (BuildContext context) =>
            const PreferencesScreen(),
      },
    );
  }
}
