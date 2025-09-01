import 'dart:convert';

import 'package:http/http.dart';

import '../../../Data/Models/Game/game.model.dart';

class GameRecommender {
  static Future<List> getSimilarGames(String gameId) async {
    final response =
        await post(Uri.parse('http://10.0.2.2:8000/getSimilarGames'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              "id": gameId,
            }));
    List<dynamic> data = jsonDecode(response.body)['recommendations'];
    List idList = data.map((item) => item['id']).toList();
    return idList;
  }

  static Future<List<Game>> getMostPopularGames() async {
    final response = await post(
      Uri.parse('http://10.0.2.2:8000/getMostPopularGames'),
      headers: {'Content-Type': 'application/json'},
    );
    List<dynamic> data = jsonDecode(response.body)['recommendations'];
    List<Game> result = data.map((e) => Game.fromJson(e)).toList();
    return result;
  }

  static Future<List> getGamesByCategories(String gameId) async {
    final response =
        await post(Uri.parse('http://10.0.2.2:8000/getGamesByCategories'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              "id": gameId,
            }));
    List<dynamic> data = jsonDecode(response.body)['recommendations'];
    List idList = data.map((item) => item['id']).toList();
    return idList;
  }
}
