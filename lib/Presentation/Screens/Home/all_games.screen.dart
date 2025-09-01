//t2 Core Packages Imports
import 'package:flutter/material.dart';
import 'package:laa_ttrya/Presentation/Screens/Home/for_you.screen.dart';
import 'package:laa_ttrya/Presentation/Screens/Home/most_popular.screen.dart';

import '../../../Data/Models/Game/game.model.dart';
import '../../../Data/Models/Scheduled Games/scheduled_games.model.dart';
import '../../../Data/Repositories/game.repo.dart';
import '../../../Data/Repositories/scheduled_games.repo.dart';
import '../../../Domain/Helpers/SnackBar/snackbar.helper.dart';
import '../../../Domain/Services/Auth/AuthService.dart';
import '../../../Domain/Services/Id Generating/id_generating.service.dart';
import '../../../global_variable.dart';
import '../Game Details/game_details.screen.dart';

//t2 Dependencies Imports
//t3 Services
//t3 Models
//t1 Exports
class AllGamesScreen extends StatefulWidget {
  //SECTION - Widget Arguments
  //!SECTION
  //
  const AllGamesScreen({
    Key? key,
  }) : super(
          key: key,
        );

  @override
  State<AllGamesScreen> createState() => _AllGamesScreenState();
}

class _AllGamesScreenState extends State<AllGamesScreen> {
  @override
  Widget build(BuildContext context) {
    //SECTION - Build Setup
    //t2 -Values
    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;

    List<String> selectedGateText = ["Gate 1", "Gate 2"];
    //t2 -Values
    //
    String formatHour(int hour) {
      return hour < 10 ? '0$hour' : '$hour';
    }

    String formatMinute(int minute) {
      return minute < 10 ? '0$minute' : '$minute';
    }

    List<String> generateTimeIntervals(int numberOfIntervals) {
      List<String> intervals = [];
      DateTime now = DateTime.now();
      int currentHour = now.hour;
      int currentMinute = now.minute;

      int nextQuarterHour = ((currentMinute + 15) / 15).ceil() * 15;
      if (nextQuarterHour == 60) {
        nextQuarterHour = 0;
        currentHour += 1;
      }

      while (numberOfIntervals > 0) {
        int hour = currentHour + (nextQuarterHour ~/ 60);
        int minute = nextQuarterHour % 60;

        intervals.add(
            '${formatHour(hour)}:${formatMinute(minute)} to ${formatHour(hour)}:${formatMinute(minute + 15)}');

        nextQuarterHour += 15;
        if (nextQuarterHour >= 60) {
          nextQuarterHour = nextQuarterHour % 60;
          currentHour += 1;
        }

        if (hour == currentHour && minute == currentMinute) {
          break;
        }
        numberOfIntervals--;
      }

      return intervals;
    }

    //t2 -Widgets
    Widget gameCard(List<Game?>? games) {
      return Column(
        children: List.generate(
            games?.length ?? 0,
            (index) => Padding(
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
                                            )).then((value) {
                                          setState(() {});
                                        });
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
                                              width: 1,
                                              color: Color(0xFF79747E)),
                                          borderRadius:
                                              BorderRadius.circular(100),
                                        ),
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          if (addedToSchedule
                                              .contains(games[index]!.id)) {
                                            addedToSchedule.removeWhere(
                                                (element) =>
                                                    element ==
                                                    games[index]!.id);
                                          } else {
                                            addedToSchedule
                                                .add(games[index]!.id);

                                            ScheduledGames scheduledGame =
                                                ScheduledGames(
                                              id: IdGeneratingService
                                                  .generate(),
                                              gameId: games[index]!.id,
                                              imgUrl: games[index]!.imgUrl[0],
                                              name: games[index]!.name,
                                              qrCode: IdGeneratingService
                                                  .generate(),
                                              distanceFromGates: games[index]!
                                                  .distanceFromGates,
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
                                        !addedToSchedule
                                                .contains(games[index]?.id)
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
                )),
      );
    }

    //t2 -Widgets
    //!SECTION
    //SECTION - Build Return
    return DefaultTabController(
      length: 3,
      child: Scaffold(
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(kToolbarHeight),
            child: AppBar(
              automaticallyImplyLeading: false, // Remove back button
              bottom: const TabBar(
                tabs: [
                  Tab(text: 'All games'),
                  Tab(text: 'For you'),
                  Tab(text: 'Most popular'),
                ],
              ),
            ),
          ),
          body: SizedBox(
            width: w,
            height: h,
            child: TabBarView(
              children: [
                SingleChildScrollView(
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
                const ForYouScreen(),
                const MostPopularScreen(),
              ],
            ),
          ),
          floatingActionButton: FutureBuilder(
              future: ScheduledGamesRepo(AuthService().getCurrentUserId())
                  .readAll(),
              builder: (ctx, snapshot) {
                if (snapshot.data != null && snapshot.data!.isEmpty) {
                  return SizedBox(
                    height: 40,
                    // width: double.infinity,
                    child: GestureDetector(
                      onTap: () async {
                        if (scheduledGames.isNotEmpty) {
                          List<String> intervals =
                              generateTimeIntervals(scheduledGames.length);

                          scheduledGames.sort((a, b) => a
                              .distanceFromGates[selectedGate]
                              .compareTo(b.distanceFromGates[selectedGate]));

                          for (int i = 0; i < scheduledGames.length; i++) {
                            scheduledGames[i].interval = intervals[i];
                          }

                          await ScheduledGamesRepo(
                                  AuthService().getCurrentUserId())
                              .createMultible(
                            scheduledGames,
                            ids: scheduledGames.map((game) => game.id).toList(),
                          );
                          for (int i = 0; i < scheduledGames.length; i++) {
                            Game? game = await GamesRepo()
                                .readSingle(scheduledGames[i].gameId);
                            game?.availableSeats -= 1;
                            await GamesRepo().updateSingle(game!.id, game);
                          }
                          scheduledGames.clear();
                          addedToSchedule.clear();
                          SnackbarHelper.showTemplated(context,
                              title: "Games added to schedule");
                          setState(() {});
                        } else {
                          SnackbarHelper.showTemplated(context,
                              title: "Please Choose Games!");
                        }
                      },
                      child: Container(
                        width: 179,
                        height: 56,
                        clipBehavior: Clip.antiAlias,
                        decoration: ShapeDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment(1.00, -0.09),
                            end: Alignment(-1, 0.09),
                            colors: [Color(0xFFFF71B5), Color(0xFF8359E3)],
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.auto_fix_high,
                              color: Colors.white,
                            ),
                            SizedBox(
                              width: 8,
                            ),
                            Text(
                              "Update Schedule",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontFamily: 'Roboto',
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0.10,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }
                return Container();
              })),
    );
    //!SECTION
  }
}
