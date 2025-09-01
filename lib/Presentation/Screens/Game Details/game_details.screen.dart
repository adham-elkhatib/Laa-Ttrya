//t2 Core Packages Imports
//t2 Dependancies Imports
import 'package:carousel_slider/carousel_slider.dart';
import 'package:chips_choice/chips_choice.dart';
import 'package:flutter/material.dart';
import 'package:laa_ttrya/Presentation/Screens/Similar%20Games/similar_games.screen.dart';

import '../../../Data/Models/Game/game.model.dart';
import '../../../Data/Models/Scheduled Games/scheduled_games.model.dart';
import '../../../Domain/Services/Id Generating/id_generating.service.dart';
import '../../../global_variable.dart';

//t3 Services
//t3 Models
//t1 Exports
class GameDetailsScreen extends StatefulWidget {
  //SECTION - Widget Arguments
  final Game game;

  const GameDetailsScreen({super.key, required this.game});

  //!SECTION
  //

  @override
  State<GameDetailsScreen> createState() => _GameDetailsScreenState();
}

class _GameDetailsScreenState extends State<GameDetailsScreen> {
  List<String> selectedAttributes = [];

  @override
  Widget build(BuildContext context) {
    //SECTION - Build Setup
    //t2 -Values
    //double w = MediaQuery.of(context).size.width;
    //double h = MediaQuery.of(context).size.height;
    //t2 -Values
    //

    for (var genre in widget.game.genres) {
      selectedAttributes.add(attributes[genre.index]);
    }
    // selectedAttributes = widget.game.genres.indexed;
    //t2 -Widgets
    //t2 -Widgets
    //!SECTION
    //SECTION - Build Return
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: Text(
                    widget.game.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.w400,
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
                      "${widget.game.distanceFromGates[selectedGate].truncate()} M",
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
            const SizedBox(
              height: 24,
            ),
            ChipsChoice<String>.multiple(
              value: const [],
              // choiceCheckmark: true,
              choiceStyle: C2ChipStyle.outlined(
                foregroundStyle: const TextStyle(
                  fontSize: 14,
                  fontFamily: 'Roboto',
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.10,
                ),
                selectedStyle: const C2ChipStyle(
                  borderColor: Colors.black,
                  checkmarkColor: Colors.black,
                  foregroundColor: Colors.white,
                ),
              ),
              choiceItems: C2Choice.listFrom<String, String>(
                source: selectedAttributes,
                value: (i, v) => v,
                label: (i, v) => v,
              ),
              onChanged: (List<String> value) {},
            ),
            const SizedBox(
              height: 16,
            ),
            CarouselSlider.builder(
              itemCount: widget.game.imgUrl.length,
              itemBuilder:
                  (BuildContext context, int itemIndex, int pageViewIndex) =>
                      Padding(
                padding: const EdgeInsets.all(8.0),
                child: ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(24)),
                  child: Image.network(
                    widget.game.imgUrl[itemIndex],
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              options: CarouselOptions(
                autoPlay: true,
                // height: 100,
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Row(
                children: [
                  const Icon(
                    Icons.local_play_outlined,
                    color: Color(0xff7A50DA),
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  Text(
                    'Available seats: ${widget.game.availableSeats}/${widget.game.totalSeats}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0.25,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            Text(
              widget.game.description,
              style: const TextStyle(
                fontSize: 14,
                fontFamily: 'Roboto',
                fontWeight: FontWeight.w400,
                letterSpacing: 0.25,
              ),
            ),
            const SizedBox(
              height: 24,
            ),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (BuildContext context) =>
                                SimilarGamesScreen(game: widget.game),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 10),
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          side: const BorderSide(
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(100),
                        ),
                      ),
                      child: const Text(
                        'View similar',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFF5D2FBC),
                          fontSize: 14,
                          fontFamily: 'Roboto',
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.10,
                        ),
                      )),
                ),
                const SizedBox(
                  width: 16,
                ),
                Expanded(
                  child: ElevatedButton(
                      onPressed: () {
                        if (addedToSchedule.contains(widget.game.id)) {
                          addedToSchedule.removeWhere(
                              (element) => element == widget.game.id);
                        } else {
                          addedToSchedule.add(widget.game.id);

                          ScheduledGames scheduledGame = ScheduledGames(
                            id: IdGeneratingService.generate(),
                            gameId: widget.game.id,
                            imgUrl: widget.game.imgUrl[0],
                            name: widget.game.name,
                            qrCode: IdGeneratingService.generate(),
                            distanceFromGates: widget.game.distanceFromGates,
                            rated: false,
                          );

                          scheduledGames.add(scheduledGame);
                          Navigator.pop(context);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            !addedToSchedule.contains(widget.game.id)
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
                      child: Text(
                        !addedToSchedule.contains(widget.game.id)
                            ? "Add to schedule"
                            : "Remove from schedule",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: !addedToSchedule.contains(widget.game.id)
                              ? Colors.white
                              : const Color(0xff5D2FBC),
                          fontSize: 14,
                          fontFamily: 'Roboto',
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.10,
                        ),
                      )),
                ),
              ],
            )
          ],
        ),
      ),
    );
    //!SECTION
  }
}
