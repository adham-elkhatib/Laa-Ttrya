//t2 Core Packages Imports
import 'package:flutter/material.dart';
import 'package:laa_ttrya/Data/Models/Visitor/visitor.model.dart';
import 'package:laa_ttrya/Domain/Services/Auth/AuthService.dart';

import '../../../Data/Repositories/visitor.repo.dart';

//t2 Dependancies Imports
//t3 Services
//t3 Models
//t1 Exports
class ProfileScreen extends StatelessWidget {
  //SECTION - Widget Arguments
  //!SECTION
  //
  const ProfileScreen({
    Key? key,
  }) : super(
          key: key,
        );

  Future<Visitor?> getUserData() async {
    Visitor? visitor =
        await VisitorRepo().readSingle(AuthService().getCurrentUserId());
    return visitor;
  }

  @override
  Widget build(BuildContext context) {
    //SECTION - Build Setup
    //t2 -Values
    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;
    //t2 -Values
    //
    //t2 -Widgets
    informationWidget(String text, String labelText) {
      return TextField(
        controller: TextEditingController(text: text),
        style: const TextStyle(
          fontSize: 16,
          fontFamily: 'Roboto',
          fontWeight: FontWeight.w400,
          letterSpacing: 0.50,
        ),
        decoration: InputDecoration(
          enabled: false,
          labelText: labelText,
          border: const OutlineInputBorder(),
          labelStyle: const TextStyle(
            fontSize: 16,
            fontFamily: 'Roboto',
            fontWeight: FontWeight.w400,
            letterSpacing: 0.50,
          ),
        ),
      );
    }
    //t2 -Widgets
    //!SECTION

    //SECTION - Build Return
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(146),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Profile',
                  style: TextStyle(
                    fontSize: 24,
                    fontFamily: 'Roboto',
                    fontWeight: FontWeight.w400,
                  ),
                ),
                IconButton(
                    onPressed: () {
                      AuthService().signOut(context);
                      Navigator.pushReplacementNamed(context, "/landingScreen");
                    },
                    icon: const Icon(
                      Icons.exit_to_app_outlined,
                      color: Color(0xffBA1A1A),
                    )),
              ],
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: FutureBuilder(
                future: getUserData(),
                builder: (ctx, snapshot) {
                  if (snapshot.connectionState == ConnectionState.done) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Account details',
                          style: TextStyle(
                            fontSize: 16,
                            fontFamily: 'Roboto',
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.15,
                          ),
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        informationWidget(snapshot.data!.email, "Email"),
                        // const SizedBox(
                        //   height: 16,
                        // ),
                        // informationWidget("12456", "Password"),
                        const SizedBox(
                          height: 24,
                        ),
                        const Text(
                          'Personal details',
                          style: TextStyle(
                            fontSize: 16,
                            fontFamily: 'Roboto',
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.15,
                          ),
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        informationWidget(snapshot.data!.fullName, "Full Name"),
                        const SizedBox(
                          height: 16,
                        ),
                        informationWidget("${snapshot.data!.age}", "Age"),
                        const SizedBox(
                          height: 16,
                        ),
                        informationWidget(
                            "${snapshot.data!.heightInCm}", "Height in cm"),
                        const SizedBox(
                          height: 40,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Preferences',
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: 'Roboto',
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0.15,
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pushNamed(
                                    context, "/preferencesScreen");
                              },
                              child: const Text(
                                "Edit preferences ",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Color(0xFF5D2FBC),
                                  fontSize: 14,
                                  fontFamily: 'Roboto',
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: 0.10,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 40,
                        ),
                        const Text(
                          'Theme park details',
                          style: TextStyle(
                            fontSize: 16,
                            fontFamily: 'Roboto',
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.15,
                          ),
                        ),
                        const SizedBox(
                          height: 8,
                        ),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: ShapeDecoration(
                            shape: RoundedRectangleBorder(
                              side: const BorderSide(
                                  width: 1, color: Color(0xFF79747E)),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.festival_outlined),
                              SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Select park',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontFamily: 'Roboto',
                                            fontWeight: FontWeight.w500,
                                            letterSpacing: 0.15,
                                          ),
                                        ),
                                        SizedBox(height: 4),
                                        Text(
                                          'To personalize your experience and ensure access to park-specific games.',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontFamily: 'Roboto',
                                            fontWeight: FontWeight.w400,
                                            letterSpacing: 0.25,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 16),
                                    DropdownMenu(
                                      textStyle: TextStyle(
                                        color: Color(0xFF1D1A23),
                                        fontSize: 16,
                                        fontFamily: 'Roboto',
                                        fontWeight: FontWeight.w400,
                                        letterSpacing: 0.50,
                                      ),
                                      dropdownMenuEntries: [
                                        DropdownMenuEntry(
                                          value: 0,
                                          label: "Motion Gate",
                                        )
                                      ],
                                      label: Text("Theme park"),
                                      initialSelection: 0,
                                      enabled: false,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: ShapeDecoration(
                            shape: RoundedRectangleBorder(
                              side: const BorderSide(
                                  width: 1, color: Color(0xFF79747E)),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.local_activity_outlined),
                              SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Ticket details',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontFamily: 'Roboto',
                                            fontWeight: FontWeight.w500,
                                            letterSpacing: 0.15,
                                          ),
                                        ),
                                        SizedBox(height: 4),
                                        Text(
                                          'Enter your ticket serial number to get started.',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontFamily: 'Roboto',
                                            fontWeight: FontWeight.w400,
                                            letterSpacing: 0.25,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 16),
                                    TextField(
                                      decoration: InputDecoration(
                                        hintText: 'Ticket Serial Number',
                                        border: OutlineInputBorder(),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                      ],
                    );
                  } else {
                    return SizedBox(
                      width: w,
                      height: h,
                      child: const Center(
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }
                }),
          ),
        ),
      ),
    );
    //!SECTION
  }
}
