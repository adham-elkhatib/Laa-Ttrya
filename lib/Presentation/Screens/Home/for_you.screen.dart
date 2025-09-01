//t2 Core Packages Imports
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:laa_ttrya/Data/Repositories/game.repo.dart';
import 'package:laa_ttrya/Data/Repositories/visitor.repo.dart';
import 'package:laa_ttrya/Domain/Services/Auth/AuthService.dart';
import 'package:laa_ttrya/Presentation/Screens/Game%20Details/game_details.screen.dart';
import 'package:laa_ttrya/global_variable.dart';

import '../../../Data/Models/Game/game.model.dart';
import '../../../Data/Models/Shared/genres.enum.dart';
import '../../../Data/Models/Visitor/visitor.model.dart';
import '../../../Domain/Services/Recommender/game_recommender.dart';

//t2 Dependencies Imports
//t3 Services
//t3 Models
//t1 Exports
class ForYouScreen extends StatefulWidget {
  //SECTION - Widget Arguments
  //!SECTION
  //
  const ForYouScreen({
    Key? key,
  }) : super(
          key: key,
        );

  @override
  State<ForYouScreen> createState() => _ForYouScreenState();
}

class _ForYouScreenState extends State<ForYouScreen> {
  //
  //SECTION - State Variables
  //t2 --Controllers
  //t2 --Controllers
  //
  //t2 --State
  List<List<String>> selectedAttributes = [];
  bool navigateToPreferencesScreen = false;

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
  Future<Map<String, List<Game>>> runAllFutures() async {
    Map<String, List<Game>> games = {};

    String visitorId = AuthService().getCurrentUserId();
    Visitor? visitor = await VisitorRepo().readSingle(visitorId);

    if (visitor?.likedGames != null && visitor!.likedGames.isNotEmpty) {
      for (int i = 0; i < visitor.likedGames.length; i++) {
        Game? likedGameData =
            await GamesRepo().readSingle(visitor.likedGames[i]);
        List similarGamesIds =
            await GameRecommender.getGamesByCategories(likedGameData!.id);

        for (var similarGameId in similarGamesIds) {
          Game? similarGameData = await GamesRepo().readSingle(similarGameId);

          if (similarGameData != null) {
            games
                .putIfAbsent(likedGameData.name, () => [])
                .add(similarGameData);
            List<String> genreList = [];
            for (var genre in similarGameData.genres) {
              genreList.add(attributes[genre.index]);
            }
            selectedAttributes.add(genreList);
          }
        }
      }
    }
    return games;
  }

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
    becauseYouLikedWidget(Map<String, List<Game>>? gamesList) {
      return Column(
        children: List.generate(
          gamesList?.length ?? 0,
          (likedGameIndex) {
            List<MapEntry<String, List<Game>>>? mapEntries =
                gamesList?.entries.toList();
            String? likedGame = mapEntries?[likedGameIndex].key;
            List<Game>? similarGames = mapEntries?[likedGameIndex].value;

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Container(
                height: 550,
                decoration: ShapeDecoration(
                  shape: RoundedRectangleBorder(
                    side: const BorderSide(),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.celebration,
                          ),
                        ],
                      ),
                      const SizedBox(
                        width: 16,
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              likedGame ?? "",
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
                            const Text(
                              'Unleash Your Thrill',
                              style: TextStyle(
                                fontSize: 14,
                                fontFamily: 'Roboto',
                                fontWeight: FontWeight.w400,
                                letterSpacing: 0.25,
                              ),
                            ),
                            const SizedBox(
                              height: 16,
                            ),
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
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 14),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.auto_fix_high,
                                    color: Color(0xff7A50DA),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      'Because you liked $likedGame',
                                      style: const TextStyle(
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
                              height: 16,
                            ),
                            Expanded(
                              child: CarouselSlider.builder(
                                itemCount: similarGames?.length,
                                itemBuilder: (BuildContext context,
                                        int itemIndex, int pageViewIndex) =>
                                    Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0),
                                  child: GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (BuildContext context) =>
                                              GameDetailsScreen(
                                                  game:
                                                      similarGames[itemIndex]),
                                        ),
                                      );
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(16),
                                      decoration: ShapeDecoration(
                                        shape: RoundedRectangleBorder(
                                          side: const BorderSide(),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            similarGames?[itemIndex].name ?? "",
                                            style: const TextStyle(
                                              fontSize: 16,
                                              fontFamily: 'Roboto',
                                              fontWeight: FontWeight.w500,
                                              letterSpacing: 0.15,
                                            ),
                                          ),
                                          const SizedBox(
                                            height: 10,
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  const Icon(
                                                    Icons.location_on,
                                                    color: Color(0xff7A50DA),
                                                  ),
                                                  Text(
                                                    '${similarGames![itemIndex].distanceFromGates[selectedGate].truncate()} M',
                                                    style: const TextStyle(
                                                      fontSize: 14,
                                                      fontFamily: 'Roboto',
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      letterSpacing: 0.25,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              // const Row(
                                              //   children: [
                                              //     Icon(
                                              //       Icons.auto_fix_high,
                                              //       color: Color(0xff7A50DA),
                                              //     ),
                                              //     // Text(
                                              //     //   '70% Match',
                                              //     //   textAlign: TextAlign.right,
                                              //     //   style: TextStyle(
                                              //     //     fontSize: 14,
                                              //     //     fontFamily: 'Roboto',
                                              //     //     fontWeight: FontWeight.w400,
                                              //     //     letterSpacing: 0.25,
                                              //     //   ),
                                              //     // )
                                              //   ],
                                              // )
                                            ],
                                          ),
                                          const SizedBox(
                                            height: 10,
                                          ),
                                          SizedBox(
                                            width: double.infinity,
                                            height: 90,
                                            child: Image.network(
                                              similarGames[itemIndex].imgUrl[0],
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          const SizedBox(
                                            height: 16,
                                          ),
                                          Expanded(
                                            child: Wrap(
                                              children: List<Widget>.generate(
                                                selectedAttributes[itemIndex]
                                                    .length,
                                                (int idx) {
                                                  return Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            4.0),
                                                    child: ChoiceChip(
                                                      label: Text(
                                                        selectedAttributes[
                                                            itemIndex][idx],
                                                        style: const TextStyle(
                                                          fontSize: 14,
                                                          fontFamily: 'Roboto',
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          letterSpacing: 0.10,
                                                        ),
                                                      ),
                                                      onSelected:
                                                          (bool selected) {},
                                                      selected: false,
                                                    ),
                                                  );
                                                },
                                              ).toList(),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                options: CarouselOptions(
                                    autoPlay: false, height: double.infinity),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      );
    }

    preferencesLikedWidget(String genreName, List<Game?>? gamesList) {
      return Container(
        height: 550,
        decoration: ShapeDecoration(
          shape: RoundedRectangleBorder(
            side: const BorderSide(),
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.celebration,
                  ),
                ],
              ),
              const SizedBox(
                width: 16,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      genreName,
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
                    const Text(
                      'Unleash Your Thrill',
                      style: TextStyle(
                        fontSize: 14,
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0.25,
                      ),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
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
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.auto_fix_high,
                            color: Color(0xff7A50DA),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Because you liked $genreName',
                              style: const TextStyle(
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
                      height: 16,
                    ),
                    Expanded(
                      child: CarouselSlider.builder(
                        itemCount: gamesList?.length,
                        itemBuilder: (BuildContext context, int itemIndex,
                                int pageViewIndex) =>
                            Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (BuildContext context) =>
                                      GameDetailsScreen(
                                          game: gamesList![itemIndex]!),
                                ),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: ShapeDecoration(
                                shape: RoundedRectangleBorder(
                                  side: const BorderSide(),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    gamesList?[itemIndex]?.name ?? "",
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontFamily: 'Roboto',
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: 0.15,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.location_on,
                                            color: Color(0xff7A50DA),
                                          ),
                                          Text(
                                            '${gamesList?[itemIndex]?.distanceFromGates[selectedGate].truncate()} M',
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontFamily: 'Roboto',
                                              fontWeight: FontWeight.w400,
                                              letterSpacing: 0.25,
                                            ),
                                          ),
                                        ],
                                      ),
                                      // const Row(
                                      //   children: [
                                      //     Icon(
                                      //       Icons.auto_fix_high,
                                      //       color: Color(0xff7A50DA),
                                      //     ),
                                      //     // Text(
                                      //     //   '70% Match',
                                      //     //   textAlign: TextAlign.right,
                                      //     //   style: TextStyle(
                                      //     //     fontSize: 14,
                                      //     //     fontFamily: 'Roboto',
                                      //     //     fontWeight: FontWeight.w400,
                                      //     //     letterSpacing: 0.25,
                                      //     //   ),
                                      //     // )
                                      //   ],
                                      // )
                                    ],
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  SizedBox(
                                    width: double.infinity,
                                    height: 90,
                                    child: Image.network(
                                      gamesList?[itemIndex]?.imgUrl[0] ?? "",
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 16,
                                  ),
                                  Expanded(
                                    child: Wrap(
                                      children: List<Widget>.generate(
                                        gamesList![itemIndex]!.genres.length,
                                        (int idx) {
                                          return Padding(
                                            padding: const EdgeInsets.all(4.0),
                                            child: ChoiceChip(
                                              label: Text(
                                                attributes[gamesList[itemIndex]!
                                                    .genres[idx]
                                                    .index],
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  fontFamily: 'Roboto',
                                                  fontWeight: FontWeight.w500,
                                                  letterSpacing: 0.10,
                                                ),
                                              ),
                                              onSelected: (bool selected) {},
                                              selected: false,
                                            ),
                                          );
                                        },
                                      ).toList(),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        options: CarouselOptions(
                            autoPlay: false, height: double.infinity),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      );
    }

    //t2 -Widgets
    //!SECTION
    //SECTION - Build Return
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: FutureBuilder(
            future: runAllFutures(),
            builder: (ctx, snapshot) {
              if (snapshot.connectionState == ConnectionState.done) {
                if (snapshot.hasError) {
                  return Text("Error: ${snapshot.error}");
                }
                if (snapshot.data == null || snapshot.data!.isEmpty) {
                  return FutureBuilder(
                    future: VisitorRepo()
                        .readSingle(AuthService().getCurrentUserId()),
                    builder: (ctx, visitorSnapshot) {
                      if (visitorSnapshot.connectionState ==
                          ConnectionState.waiting) {
                        return SizedBox(
                          height: h,
                          width: w,
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        );
                      }

                      if (visitorSnapshot.hasError) {
                        return Text("Error: ${visitorSnapshot.error}");
                      }

                      if (visitorSnapshot.data?.preferences == null ||
                          visitorSnapshot.data?.preferences?.isEmpty == true) {
                        // Navigate to preferences screen if preferences are not set
                        navigateToPreferencesScreen = true;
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
                                  'Your preferences and liked games is Empty!',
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
                      } else {
                        // User has preferences, show related content
                        return FutureBuilder(
                          future: GamesRepo().readAll(),
                          builder: (ctx, gamesSnapshot) {
                            if (gamesSnapshot.connectionState ==
                                ConnectionState.waiting) {
                              return SizedBox(
                                height: h,
                                width: w,
                                child: const Center(
                                  child: CircularProgressIndicator(),
                                ),
                              );
                            }
                            if (gamesSnapshot.hasError) {
                              // Handle error case
                              return Text("Error: ${gamesSnapshot.error}");
                            }
                            return Column(
                              children: List.generate(
                                  visitorSnapshot.data!.preferences!.length,
                                  (idx) {
                                List<Game?>? filteredGamesList =
                                    gamesSnapshot.data?.where((game) {
                                  return game?.genres.contains(Genres.values[
                                          visitorSnapshot
                                              .data!.preferences![idx]]) ==
                                      true;
                                }).toList();

                                return Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 8.0),
                                  child: preferencesLikedWidget(
                                      attributes[visitorSnapshot
                                          .data!.preferences![idx]],
                                      filteredGamesList),
                                );
                              }),
                            );
                          },
                        );
                      }
                    },
                  );
                } else {
                  // User has data, show related content
                  return becauseYouLikedWidget(snapshot.data);
                }
              } else {
                // Future is not done yet, show loading indicator
                return SizedBox(
                  height: h,
                  width: w,
                  child: const Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              }
            },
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
