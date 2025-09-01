//t2 Core Packages Imports
//t2 Dependancies Imports
//t3 Services
//t3 Models
//t1 Exports

import '../Models/Visitor/visitor.model.dart';
import '../Providers/FB Firestore/fbfirestore_repo.dart';

class VisitorRepo extends FirestoreRepo<Visitor> {
  VisitorRepo()
      : super(
          'Visitor',
        );

  @override
  Visitor? toModel(Map<String, dynamic>? item) => Visitor.fromMap(item ?? {});

  @override
  Map<String, dynamic>? fromModel(Visitor? item) => item?.toMap() ?? {};
}
