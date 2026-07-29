import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';

//points to the top of the data base
final databaseRef = FirebaseDatabase.instance.ref();


//Map<dynamic, dynamic>?
Stream<DatabaseEvent> readDates() {
  final ref = databaseRef.child('markedDates');
  return ref.onValue;
}
