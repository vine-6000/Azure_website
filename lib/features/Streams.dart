import 'package:firebase_database/firebase_database.dart';

final databaseRef = FirebaseDatabase.instance.ref();
Stream<DatabaseEvent> readReviews() {
  final ref = databaseRef.child('UserReviews');
  return ref.onValue;
}
