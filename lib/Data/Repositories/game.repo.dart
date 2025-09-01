import '../Models/Game/game.model.dart';
import '../Providers/FB Firestore/fbfirestore_repo.dart';

class GamesRepo extends FirestoreRepo<Game> {
  GamesRepo()
      : super(
          'Games',
        );

  @override
  Game? toModel(Map<String, dynamic>? item) => Game.fromMap(item ?? {});

  @override
  Map<String, dynamic>? fromModel(Game? item) => item?.toMap() ?? {};
}
