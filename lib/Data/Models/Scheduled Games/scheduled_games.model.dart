import 'dart:convert';

class ScheduledGames {
  String id;
  String gameId;
  String name;
  List<double> distanceFromGates;
  String? interval;
  String imgUrl;
  String qrCode;
  bool rated;

  ScheduledGames({
    required this.id,
    required this.gameId,
    required this.name,
    required this.distanceFromGates,
    this.interval,
    required this.imgUrl,
    required this.qrCode,
    this.rated = false,
  });

  factory ScheduledGames.fromMap(Map<String, dynamic> map) {
    List<dynamic> distanceList = map['distanceFromGates'] as List<dynamic>;

    List<double> distances = (distanceList)
        .map<double>((distance) => double.parse(distance.toString()))
        .toList();

    return ScheduledGames(
        id: map['id'],
        gameId: map['gameId'],
        name: map['name'],
        distanceFromGates: distances,
        interval: map['interval'],
        imgUrl: map['imgUrl'],
        qrCode: map['qrCode'],
        rated: map["rated"]);
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'gameId': gameId,
      'name': name,
      'distanceFromGates': distanceFromGates,
      'interval': interval,
      'imgUrl': imgUrl,
      'qrCode': qrCode,
      "rated": rated,
    };
  }

  String toJson() => json.encode(toMap());

  factory ScheduledGames.fromJson(String source) =>
      ScheduledGames.fromMap(json.decode(source) as Map<String, dynamic>);
}
