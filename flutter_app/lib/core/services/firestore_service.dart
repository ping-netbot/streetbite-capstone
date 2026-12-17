import 'package:cloud_firestore/cloud_firestore.dart';

/// Design pattern: Singleton.
///
/// Firestore documents for profiles, favourites and orders all live under
/// `users/{uid}`. Keeping one lazily created service means the collection
/// names exist in exactly one place.
class FirestoreService {
  FirestoreService._();

  static FirestoreService? _instance;

  static FirestoreService get instance => _instance ??= FirestoreService._();

  FirebaseFirestore get _firestore => FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get users =>
      _firestore.collection('users');

  DocumentReference<Map<String, dynamic>> userDocument(String uid) =>
      users.doc(uid);

  CollectionReference<Map<String, dynamic>> favourites(String uid) =>
      userDocument(uid).collection('favourites');

  CollectionReference<Map<String, dynamic>> orders(String uid) =>
      userDocument(uid).collection('orders');
}
