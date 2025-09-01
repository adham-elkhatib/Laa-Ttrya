//t2 Core Packages Imports
import 'package:flutter/material.dart';
import 'package:laa_ttrya/Data/Models/Game/game.model.dart';
import 'package:laa_ttrya/Data/Models/Visitor/visitor.model.dart';
import 'package:laa_ttrya/Data/Repositories/game.repo.dart';
import 'package:laa_ttrya/Data/Repositories/scheduled_games.repo.dart';
import 'package:laa_ttrya/Data/Repositories/visitor.repo.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:rating_dialog/rating_dialog.dart';

import '../../../Data/Models/Scheduled Games/scheduled_games.model.dart';
import '../../../Domain/Helpers/SnackBar/snackbar.helper.dart';
import '../../../Domain/Services/Auth/AuthService.dart';
import '../../../global_variable.dart';

//t2 Dependancies Imports
//t3 Services
//t3 Models
//t1 Exports
class ScheduleScreen extends StatefulWidget {
  //SECTION - Widget Arguments
  //!SECTION
  //
  const ScheduleScreen({
    Key? key,
  }) : super(
          key: key,
        );

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  @override
  Widget build(BuildContext context) {
    //SECTION - Build Setup
    //t2 -Values
    // double w = MediaQuery.of(context).size.width;
    // double h = MediaQuery.of(context).size.height;
    //t2 -Values
    //
    //t2 -Widgets
    void showCancelBookingDialog(ScheduledGames? scheduledGames) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text(
              'Cancel booking',
              style: TextStyle(
                fontSize: 24,
                fontFamily: 'Roboto',
                fontWeight: FontWeight.w400,
              ),
            ),
            content: const Text(
              'Are you sure you want to remove this booking?',
              style: TextStyle(
                fontSize: 14,
                fontFamily: 'Roboto',
                fontWeight: FontWeight.w400,
                letterSpacing: 0.25,
              ),
            ),
            actions: <Widget>[
              TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text(
                    'Cancel',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF5D2FBC),
                      fontSize: 14,
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.10,
                    ),
                  )),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFBA1A1A),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),
                  onPressed: () async {
                    await ScheduledGamesRepo(AuthService().getCurrentUserId())
                        .deleteSingle(scheduledGames!.id);

                    Game? game =
                        await GamesRepo().readSingle(scheduledGames.gameId);
                    game?.availableSeats += 1;
                    await GamesRepo().updateSingle(game!.id, game);

                    Navigator.pop(context);
                    setState(() {});
                  },
                  child: const Text(
                    'Yes, cancel',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.10,
                    ),
                  )),
            ],
          );
        },
      );
    }

    rateGame(String gameId, double rating) async {
      Game? game = await GamesRepo().readSingle(gameId);
      game?.voteCount = game.voteCount + 1;
      game?.voteAvg = (game.voteAvg + rating) / 2;
      await GamesRepo().updateSingle(gameId, game!);
    }

    updateScheduleGames(ScheduledGames scheduleGame) {
      scheduleGame.rated = true;
      ScheduledGamesRepo(AuthService().getCurrentUserId())
          .updateSingle(scheduleGame.id, scheduleGame);
    }

    showRateRideDialog(ScheduledGames scheduledGame) {
      final dialog = RatingDialog(
        initialRating: 1.0,
        title: const Text(
          'Rate this ride',
          style: TextStyle(
            fontSize: 24,
            fontFamily: 'Roboto',
            fontWeight: FontWeight.w400,
          ),
        ),
        message: const Text(
          'Your rating helps us personalize future recommendations for you',
          style: TextStyle(
            fontSize: 14,
            fontFamily: 'Roboto',
            fontWeight: FontWeight.w400,
            letterSpacing: 0.25,
          ),
        ),
        submitButtonText: 'Submit rating',
        submitButtonTextStyle: const TextStyle(
          fontSize: 14,
          fontFamily: 'Roboto',
          fontWeight: FontWeight.w500,
          letterSpacing: 0.10,
        ),
        enableComment: false,
        onCancelled: () => print('cancelled'),
        onSubmitted: (response) async {
          rateGame(scheduledGame.gameId, response.rating);
          updateScheduleGames(scheduledGame);
          if (response.rating >= 3) {
            Visitor? visitor = await VisitorRepo()
                .readSingle(AuthService().getCurrentUserId());
            if (visitor != null) {
              final likedGames = visitor.likedGames;
              likedGames.add(scheduledGame.gameId);
              VisitorRepo().updateSingle(visitor.id, visitor);
            }
          }
          setState(() {});
        },
      );
      showDialog(
        context: context,
        barrierDismissible: true,
        builder: (context) => dialog,
      );
    }

    showQRCodeDialog(String? qrCode) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text(
              'QR code',
              style: TextStyle(
                fontSize: 24,
                fontFamily: 'Roboto',
                fontWeight: FontWeight.w400,
              ),
            ),
            content: SizedBox(
              width: 300,
              height: 300,
              child: QrImageView(
                data: qrCode ?? "",
                version: QrVersions.min,
                size: 300.0,
              ),
            ),
            actions: <Widget>[
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5D2FBC),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text(
                    'Dismiss',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.10,
                    ),
                  )),
            ],
          );
        },
      );
    }

    scheduleGameCard(List<ScheduledGames?>? games) {
      return Column(
        children: List.generate(
          games?.length ?? 0,
          (index) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
            child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Text(
                                  "${games?[index]?.distanceFromGates[selectedGate].truncate()} M",
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontFamily: 'Roboto',
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 0.15,
                                  ),
                                ),
                                const SizedBox(
                                  width: 16,
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "${games?[index]?.name}",
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontFamily: 'Roboto',
                                          fontWeight: FontWeight.w500,
                                          letterSpacing: 0.15,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 4,
                                      ),
                                      Text(
                                        "${games?[index]?.interval}",
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontFamily: 'Roboto',
                                          fontWeight: FontWeight.w400,
                                          letterSpacing: 0.25,
                                        ),
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                            const SizedBox(
                              height: 16,
                            ),
                            Container(
                              width: double.infinity,
                              decoration: const ShapeDecoration(
                                shape: RoundedRectangleBorder(
                                  side: BorderSide(
                                    width: 1,
                                    strokeAlign: BorderSide.strokeAlignCenter,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 16,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Column(
                                  children: [
                                    IconButton(
                                      onPressed: () {
                                        if ((games?[index] != null &&
                                            (games?[index]?.rated) == false)) {
                                          showRateRideDialog(games![index]!);
                                        } else {
                                          SnackbarHelper.showTemplated(context,
                                              title:
                                                  "you have already rated this game");
                                        }
                                      },
                                      icon: const Icon(Icons.rate_review),
                                    ),
                                    const Text(
                                      'Rate',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontFamily: 'Roboto',
                                        fontWeight: FontWeight.w500,
                                        letterSpacing: 0.10,
                                      ),
                                    )
                                  ],
                                ),
                                Column(
                                  children: [
                                    IconButton(
                                      onPressed: () {
                                        showCancelBookingDialog(games?[index]);
                                      },
                                      icon: const Icon(Icons.close),
                                    ),
                                    const Text(
                                      'Cancel',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontFamily: 'Roboto',
                                        fontWeight: FontWeight.w500,
                                        letterSpacing: 0.10,
                                      ),
                                    )
                                  ],
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(0),
                        bottomRight: Radius.circular(12),
                        topLeft: Radius.circular(0),
                        topRight: Radius.circular(12),
                      ),
                      child: SizedBox(
                        width: 80,
                        height: 210,
                        child: Image.network(
                          "${games?[index]?.imgUrl}",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                )),
          ),
        ),
      );
    }

    //t2 -Widgets
    //!SECTION
    //SECTION - Build Return
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Schedule',
          style: TextStyle(
            fontSize: 22,
            fontFamily: 'Roboto',
            fontWeight: FontWeight.w400,
          ),
        ),
        actions: [
          FutureBuilder(
            future: VisitorRepo().readSingle(AuthService().getCurrentUserId()),
            builder: (ctx, userdata) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      showQRCodeDialog(userdata.data?.qrCode);
                    },
                    icon: const Icon(Icons.qr_code),
                  ),
                  const Text(
                    'QR code',
                    style: TextStyle(
                      color: Color(0xFF1D1A23),
                      fontSize: 14,
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.10,
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
      body: FutureBuilder(
          future:
              ScheduledGamesRepo(AuthService().getCurrentUserId()).readAll(),
          builder: (ctx, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            } else {
              if (snapshot.data != null && snapshot.data?.length != 0) {
                snapshot.data?.sort((a, b) => a!.distanceFromGates[selectedGate]
                    .compareTo(b!.distanceFromGates[selectedGate]));

                // snapshot.data.sort()
                return SingleChildScrollView(
                    child: scheduleGameCard(snapshot.data));
              } else {
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Container(
                      width: double.infinity,
                      height: 80,
                      clipBehavior: Clip.antiAlias,
                      decoration: ShapeDecoration(
                        shape: RoundedRectangleBorder(
                          side: const BorderSide(
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          'Your park schedule is empty.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            fontFamily: 'Roboto',
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.15,
                          ),
                        ),
                      )),
                );
              }
            }
          }),
    );
    //!SECTION
  }
}
