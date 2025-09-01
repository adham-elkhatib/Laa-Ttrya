import 'dart:convert';

import '../Shared/genres.enum.dart';

class Game {
  String id;
  String name;
  String description;
  List<String> imgUrl;
  List<Genres> genres;
  int voteCount;
  double voteAvg;
  List<double> distanceFromGates;
  int availableSeats;
  int totalSeats;

  Game({
    required this.id,
    required this.name,
    required this.description,
    required this.genres,
    required this.voteCount,
    required this.voteAvg,
    required this.distanceFromGates,
    required this.imgUrl,
    required this.availableSeats,
    required this.totalSeats,
  });

  factory Game.fromMap(Map<String, dynamic> map) {
    var genreList = map['genres'] as List;
    List<Genres> genresList =
        genreList.map((genre) => Genres.values[genre]).toList();

    List<dynamic> distanceList = map['distanceFromGates'] as List<dynamic>;

    List<double> distances = (distanceList)
        .map<double>((distance) => double.parse(distance.toString()))
        .toList();

    List<dynamic> imageUrlDynamicList = map['imgUrl'] as List<dynamic>;
    List<String> imagesUrlList =
        imageUrlDynamicList.map((url) => url.toString()).toList();

    return Game(
      id: map['id'],
      name: map['name'],
      description: map['description'],
      genres: genresList,
      voteCount: map['voteCount'],
      voteAvg: (map["voteAvg"] ?? 0).toDouble(),
      distanceFromGates: distances,
      imgUrl: imagesUrlList,
      availableSeats: map["availableSeats"],
      totalSeats: map["totalSeats"],
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'description': description,
      'genres': genres.map((genre) => genre.index).toList(),
      'voteCount': voteCount,
      'voteAvg': voteAvg,
      'distanceFromGates': distanceFromGates,
      'imgUrl': imgUrl,
      "availableSeats": availableSeats,
      "totalSeats": totalSeats,
    };
  }

  String toJson() => json.encode(toMap());

  factory Game.fromJson(String source) =>
      Game.fromMap(json.decode(source) as Map<String, dynamic>);
}
