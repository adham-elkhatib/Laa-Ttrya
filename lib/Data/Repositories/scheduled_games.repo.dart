//t2 Core Packages Imports
//t2 Dependancies Imports
//t3 Services
//t3 Models
//t1 Exports

import '../Models/Scheduled Games/scheduled_games.model.dart';
import '../Providers/FB Firestore/fbfirestore_repo.dart';

class ScheduledGamesRepo extends FirestoreRepo<ScheduledGames> {
  ScheduledGamesRepo(String visitorID)
      : super(
          'Visitor/$visitorID/ScheduledGames',
        );

  @override
  ScheduledGames? toModel(Map<String, dynamic>? item) =>
      ScheduledGames.fromMap(item ?? {});

  @override
  Map<String, dynamic>? fromModel(ScheduledGames? item) => item?.toMap() ?? {};
}
