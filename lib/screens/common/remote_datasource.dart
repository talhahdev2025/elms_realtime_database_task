import 'package:firebase_database/firebase_database.dart';

class RemoteDatasource {
  RemoteDatasource({FirebaseDatabase? firebaseDatabase})
    : _db = firebaseDatabase ?? FirebaseDatabase.instance;

  final FirebaseDatabase _db;

  Future<Map<String, dynamic>> fetch({required String node}) async {
    final ref = _db.ref(node);
    final snapshot = await ref.get();

    if (!snapshot.exists && snapshot.value == null) {
      return {};
    }
    final data = Map<String, dynamic>.from(snapshot.value as Map);
    // print(data);
    return data;
  }

  Future<void> update({
    required String node,
    required Map<String, dynamic> data,
    required String id,
  }) async {
    final ref = _db.ref(node);
    await ref.child(id).update(data);
  }

  Future<void> delete({required String node, required String id}) async {
    final ref = _db.ref(node);
    await ref.child(id).remove();
  }
}
