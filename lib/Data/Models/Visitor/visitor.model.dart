import 'dart:convert';

class Visitor {
  final String id;
  final String email;
  final String fullName;
  final int age;
  final int heightInCm;
  List<String> likedGames;
  List<int>? preferences;
  final String qrCode;

  Visitor({
    required this.id,
    required this.email,
    required this.fullName,
    required this.age,
    required this.heightInCm,
    required this.qrCode,
    required this.likedGames,
    this.preferences,
  });

  factory Visitor.fromMap(Map<String, dynamic> map) {
    return Visitor(
      id: map['id'],
      qrCode: map['qrCode'],
      email: map['email'],
      fullName: map['fullName'],
      age: map['age'],
      heightInCm: map['heightInCm'],
      likedGames: (map['likedGames'] as List<dynamic>)
          .map((e) => e.toString())
          .toList(),
      preferences: map['preferences'] != null
          ? (map['preferences'] as List<dynamic>).map((e) => e as int).toList()
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'qrCode': qrCode,
      'email': email,
      'fullName': fullName,
      'age': age,
      'heightInCm': heightInCm,
      "likedGames": likedGames,
      "preferences": preferences,
    };
  }

  String toJson() => json.encode(toMap());

  factory Visitor.fromJson(String source) =>
      Visitor.fromMap(json.decode(source) as Map<String, dynamic>);
}
