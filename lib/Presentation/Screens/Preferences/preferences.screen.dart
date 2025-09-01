//t2 Core Packages Imports
import 'package:flutter/material.dart';
import 'package:laa_ttrya/Data/Repositories/visitor.repo.dart';
import 'package:laa_ttrya/Domain/Services/Auth/AuthService.dart';
import 'package:laa_ttrya/global_variable.dart';

import '../../../Data/Models/Visitor/visitor.model.dart';

//t2 Dependancies Imports
//t3 Services
//t3 Models
//t1 Exports
class PreferencesScreen extends StatefulWidget {
  //SECTION - Widget Arguments
  //!SECTION
  //
  const PreferencesScreen({
    Key? key,
  }) : super(
          key: key,
        );

  @override
  State<PreferencesScreen> createState() => _PreferencesScreenState();
}

class _PreferencesScreenState extends State<PreferencesScreen> {
  //
  //SECTION - State Variables
  //t2 --Controllers
  //t2 --Controllers
  //
  //t2 --State
  //t2 --State
  //
  //t2 --Constants
  //t2 --Constants
  //!SECTION

  @override
  void initState() {
    super.initState();
    //
    //SECTION - State Variables initializations & Listeners
    //t2 --Controllers & Listeners
    //t2 --Controllers & Listeners
    //
    //t2 --State
    getUserPreferences();
    //t2 --State
    //
    //t2 --Late & Async Initializers
    //t2 --Late & Async Initializers
    //!SECTION
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    //
    //SECTION - State Variables initializations & Listeners
    //t2 --State
    //t2 --State
    //!SECTION
  }

  //SECTION - Stateless functions
  //!SECTION
  List<int> selectedList = [];

  getUserPreferences() async {
    Visitor? visitor =
        await VisitorRepo().readSingle(AuthService().getCurrentUserId());
    if (visitor?.preferences != null &&
        (visitor?.preferences?.length ?? 0) > 0) {
      setState(() {
        selectedList = visitor!.preferences!;
      });
    }
  }

  //SECTION - Action Callbacks
  //!SECTION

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
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(146),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back)),
                const SizedBox(
                  height: 16,
                ),
                const Text(
                  'Preferences',
                  style: TextStyle(
                    fontSize: 24,
                    fontFamily: 'Roboto',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              decoration: ShapeDecoration(
                color: const Color(0xFFF5EEFA),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4)),
                shadows: const [
                  BoxShadow(
                    color: Color(0x4C000000),
                    blurRadius: 3,
                    offset: Offset(0, 1),
                    spreadRadius: 0,
                  ),
                  BoxShadow(
                    color: Color(0x26000000),
                    blurRadius: 8,
                    offset: Offset(0, 4),
                    spreadRadius: 3,
                  )
                ],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: const Row(
                children: [
                  Icon(
                    Icons.auto_fix_high,
                    color: Color(0xff7A50DA),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'To personalize your experience and ensure the best experience tell us more about you!',
                      style: TextStyle(
                        fontSize: 14,
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0.25,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 32,
            ),
            Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8.0,
              runSpacing: 8.0,
              children: List.generate(
                attributes.length,
                (index) => GestureDetector(
                  onTap: () {
                    setState(() {
                      if (selectedList.contains(index)) {
                        selectedList.remove(index);
                      } else {
                        selectedList.add(index);
                      }
                    });
                  },
                  child: ChoiceChip(
                    labelStyle: const TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.10,
                    ),
                    label: Text(attributes[index]),
                    selected: selectedList.contains(index),
                    selectedColor: const Color(0xFFC8B1FA),
                    backgroundColor: Colors.black,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SizedBox(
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
            onPressed: () async {
              Visitor? visitor = await VisitorRepo()
                  .readSingle(AuthService().getCurrentUserId());
              if (visitor != null) {
                visitor.preferences = selectedList;
                await VisitorRepo().updateSingle(visitor.id, visitor);
              }
              Navigator.pushReplacementNamed(context, "/homeScreen");
            },
            child: const Text(
              "Save",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontFamily: 'Roboto',
                fontWeight: FontWeight.w500,
                letterSpacing: 0.10,
              ),
            ),
          ),
        ),
      ),
    );
    //!SECTION
  }

  @override
  void dispose() {
    //SECTION - Disposable variables
    //!SECTION
    super.dispose();
  }
}
