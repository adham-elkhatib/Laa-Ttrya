//t2 Core Packages Imports
import 'package:flutter/material.dart';

import '../../../Data/Models/Game/game.model.dart';
import '../../../Data/Models/Scheduled Games/scheduled_games.model.dart';
import '../../../Data/Repositories/game.repo.dart';
import '../../../Domain/Services/Id Generating/id_generating.service.dart';
import '../../../global_variable.dart';
import '../Game Details/game_details.screen.dart';

//t2 Dependancies Imports
//t3 Services
//t3 Models
//t1 Exports
class MostPopularScreen extends StatefulWidget {
  //SECTION - Widget Arguments
  //!SECTION
  //
  const MostPopularScreen({
    Key? key,
  }) : super(
          key: key,
        );

  @override
  State<MostPopularScreen> createState() => _MostPopularScreenState();
}

class _MostPopularScreenState extends State<MostPopularScreen> {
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
    Widget gameCard(List<Game?>? games) {
      games?.sort((a, b) => a!.voteAvg.compareTo(b!.voteAvg));
      return Column(
        children: List.generate(10, (index) {
          if (games?[index] != null) {
            print("Texst : ${addedToSchedule.contains(games?[index]?.id)}");
            return Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
              child: Card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 24),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFFC8B1FA),
                            ),
                            child: Center(
                              child: Text(
                                '${index + 1}',
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontFamily: 'Roboto',
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: 0.15,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(
                            width: 16,
                          ),
                          Expanded(
                            child: Text(
                              games![index]!.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Roboto',
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0.15,
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              const Icon(
                                Icons.location_on,
                                color: Color(0xff7A50DA),
                              ),
                              const SizedBox(
                                width: 8,
                              ),
                              Text(
                                "${games[index]?.distanceFromGates[selectedGate].truncate()} M",
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontFamily: 'Roboto',
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: 0.25,
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                    Image.network(games[index]!.imgUrl[0]),
                    const SizedBox(
                      height: 16,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 16.0, right: 16, bottom: 16),
                      child: Column(
                        children: [
                          Text(
                            games[index]!.description,
                            style: const TextStyle(
                              fontSize: 14,
                              fontFamily: 'Roboto',
                              fontWeight: FontWeight.w400,
                              letterSpacing: 0.25,
                            ),
                          ),
                          const SizedBox(
                            height: 16,
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (BuildContext context) =>
                                              GameDetailsScreen(
                                                  game: games[index]!),
                                        ));
                                  },
                                  child: const Text(
                                    'View details',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontFamily: 'Roboto',
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: 0.10,
                                    ),
                                  ),
                                ),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: !addedToSchedule
                                            .contains(games[index]?.id)
                                        ? const Color(0xff5D2FBC)
                                        : Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 24, vertical: 10),
                                    shape: RoundedRectangleBorder(
                                      side: const BorderSide(
                                          width: 1, color: Color(0xFF79747E)),
                                      borderRadius: BorderRadius.circular(100),
                                    ),
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      if (addedToSchedule
                                          .contains(games[index]!.id)) {
                                        addedToSchedule.removeWhere((element) =>
                                            element == games[index]!.id);
                                      } else {
                                        addedToSchedule.add(games[index]!.id);

                                        ScheduledGames scheduledGame =
                                            ScheduledGames(
                                          id: IdGeneratingService.generate(),
                                          gameId: games[index]!.id,
                                          imgUrl: games[index]!.imgUrl[0],
                                          name: games[index]!.name,
                                          qrCode:
                                              IdGeneratingService.generate(),
                                          distanceFromGates:
                                              games[index]!.distanceFromGates,
                                          rated: false,
                                        );

                                        scheduledGames.add(scheduledGame);
                                      }

                                      // addedToSchedule[games[index]!.name] =
                                      //     !addedToSchedule[
                                      //         games[index]!]!;
                                    });
                                  },
                                  child: Text(
                                    !addedToSchedule.contains(games[index]?.id)
                                        ? "Add to schedule"
                                        : "Remove from schedule",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: !addedToSchedule
                                              .contains(games[index]?.id)
                                          ? Colors.white
                                          : const Color(0xff5D2FBC),
                                      fontSize: 14,
                                      fontFamily: 'Roboto',
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: 0.10,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          } else {
            return Container();
          }
        }),
      );
    }

    //t2 -Widgets
    //!SECTION

    //SECTION - Build Return
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                top: 16,
                right: 16,
                left: 16,
                // bottom: 8,
              ),
              child: DropdownMenu(
                width: w - 32,
                initialSelection: selectedGate,
                dropdownMenuEntries: const [
                  DropdownMenuEntry(label: "Gate 1", value: 0),
                  DropdownMenuEntry(label: "Gate 2", value: 1),
                ],
                onSelected: (val) {
                  setState(() {
                    selectedGate = val!;
                  });
                },
              ),
            ),
            FutureBuilder(
                future: GamesRepo().readAll(),
                builder: (ctx, snapshot) {
                  if (snapshot.data != null) {
                    return gameCard(snapshot.data);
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
          ],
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
