//t2 Core Packages Imports
import 'package:flutter/material.dart';

import '../../../Data/Models/Game/game.model.dart';
import '../../../Data/Repositories/game.repo.dart';
import '../../../Domain/Services/Recommender/game_recommender.dart';
import '../../../global_variable.dart';
import '../Game Details/game_details.screen.dart';

//t2 Dependencies Imports
//t3 Services
//t3 Models
//t1 Exports
class SimilarGamesScreen extends StatefulWidget {
  //SECTION - Widget Arguments
  final Game game;

  const SimilarGamesScreen({super.key, required this.game});

  //!SECTION
  //

  @override
  State<SimilarGamesScreen> createState() => _SimilarGamesScreenState();
}

class _SimilarGamesScreenState extends State<SimilarGamesScreen> {
  //
  //SECTION - State Variables
  //t2 --Controllers
  //t2 --Controllers
  //
  //t2 --State
  List<List<String>> selectedAttributes = [];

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
  Future<List<Game>> runAllFutures() async {
    List<Game> games = [];

    List gameIdsList =
        await GameRecommender.getGamesByCategories(widget.game.id);

    for (int i = 0; i < gameIdsList.length; i++) {
      Game? game = await GamesRepo().readSingle(gameIdsList[i]!);
      if (game != null) {
        games.add(game);
        List<String> genreList = [];
        for (var genre in game.genres) {
          genreList.add(attributes[genre.index]);
        }
        selectedAttributes.add(genreList);
      }
    }
    return games;
  }

  //SECTION - Action Callbacks
  //!SECTION

  @override
  Widget build(BuildContext context) {
    //SECTION - Build Setup
    //t2 -Values
    //double w = MediaQuery.of(context).size.width;
    //double h = MediaQuery.of(context).size.height;
    //t2 -Values
    //
    //t2 -Widgets
    gameCard(Game game) {
      return Card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 16, top: 24, bottom: 24),
              child: Text(
                game.name,
                style: const TextStyle(
                  fontSize: 16,
                  fontFamily: 'Roboto',
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.15,
                ),
              ),
            ),
            Image.network(game.imgUrl[0]),
            const SizedBox(
              height: 16,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 16.0, right: 16, bottom: 16),
              child: Column(
                children: [
                  Text(
                    game.description,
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
                    child: TextButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (BuildContext context) =>
                                  GameDetailsScreen(game: widget.game),
                            ));
                      },
                      child: const Text(
                        'View details',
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
                  )
                ],
              ),
            ),
          ],
        ),
      );
    }

    //t2 -Widgets
    //!SECTION

    //SECTION - Build Return
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(120),
        child: SafeArea(
          child: Container(
            width: double.infinity,
            height: 116,
            padding: const EdgeInsets.only(bottom: 24),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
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
                    'Similar games',
                    style: TextStyle(
                      color: Color(0xFF1D1A23),
                      fontSize: 24,
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.w400,
                      height: 0.06,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding:
                  const EdgeInsets.only(top: 6, left: 8, right: 16, bottom: 6),
              decoration: ShapeDecoration(
                color: const Color(0xFFC8B1FA),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.check),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Similar to: ${widget.game.name}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Color(0xFF362361),
                          fontSize: 14,
                          fontFamily: 'Roboto',
                          fontWeight: FontWeight.w500,
                          height: 0.10,
                          letterSpacing: 0.10,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 8,
            ),
            FutureBuilder(
              future: runAllFutures(),
              builder: (ctx, snapshot) => Column(
                children: List.generate(
                    snapshot.data?.length ?? 0,
                    (index) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: gameCard(snapshot.data![index]),
                        )),
              ),
            ),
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
