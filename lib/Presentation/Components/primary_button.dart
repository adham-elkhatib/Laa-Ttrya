//t2 Core Packages Imports
import 'package:flutter/material.dart';

//t2 Dependancies Imports
//t3 Services
//t3 Models
//t1 Exports
class PrimaryButton extends StatelessWidget {
  //SECTION - Widget Arguments
  final String text;
  final String? navigation;

  //!SECTION
  //
  const PrimaryButton({
    Key? key,
    required this.text,
    this.navigation,
  }) : super(
          key: key,
        );

  @override
  Widget build(BuildContext context) {
    //SECTION - Build Setup
    //t2 -Values
    //double w = MediaQuery.of(context).size.width;
    //double h = MediaQuery.of(context).size.height;
    //t2 -Values
    //
    //t2 -Widgets
    //t2 -Widgets
    //!SECTION

    //SECTION - Build Return
    return SizedBox(
      height: 40,
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xff5D2FBC),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          shape: RoundedRectangleBorder(
            side: const BorderSide(width: 1, color: Color(0xFF79747E)),
            borderRadius: BorderRadius.circular(100),
          ),
        ),
        onPressed: () {
          if (navigation != null) {
            Navigator.pushNamed(context, "/$navigation");
          }
        },
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontFamily: 'Roboto',
            fontWeight: FontWeight.w500,
            letterSpacing: 0.10,
          ),
        ),
      ),
    );
    //!SECTION
  }
}
