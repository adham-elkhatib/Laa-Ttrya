//t2 Core Packages Imports
import 'package:flutter/material.dart';

import '../../Components/primary_button.dart';
import '../../Components/secondary_button.dart';

//t2 Dependancies Imports
//t3 Services
//t3 Models
//t1 Exports
class LandingScreen extends StatelessWidget {
  //SECTION - Widget Arguments
  //!SECTION
  //
  const LandingScreen({
    Key? key,
  }) : super(
          key: key,
        );

  @override
  Widget build(BuildContext context) {
    //SECTION - Build Setup
    //t2 -Values
    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;
    //t2 -Values
    //
    //t2 -Widgets
    //t2 -Widgets
    //!SECTION

    //SECTION - Build Return
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SizedBox(
            width: w,
            height: h,
            child: Column(
              children: [
                const SizedBox(
                  height: 24,
                ),
                Image.asset("assets/images/Amusement park-amico.png"),
                const SizedBox(
                  height: 56,
                ),
                const SizedBox(
                  height: 200,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      FittedBox(
                        child: Text(
                          'Your AI Theme Park Assistant',
                          style: TextStyle(
                            fontSize: 36,
                            fontFamily: 'Roboto',
                            fontWeight: FontWeight.w400,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(height: 16),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.auto_fix_high,
                            size: 40,
                            color: Color(0xff8359E3),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Discover rides, optimize your wait times, and create the perfect park day.',
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: 'Roboto',
                                fontWeight: FontWeight.w400,
                                letterSpacing: 0.50,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                // Replace Expanded(child: Container()) with Spacer()
                const PrimaryButton(
                  text: "Sign in",
                  navigation: "signInScreen",
                ),
                const SizedBox(height: 16),
                const SecondaryButton(
                  text: "Sign up",
                  navigation: "signUpScreen",
                ),
                const SizedBox(height: 42),
              ],
            ),
          ),
        ),
      ),
    );

    //!SECTION
  }
}
