import 'package:firebase_database/firebase_database.dart';

//points to the top of the data base
final databaseRef = FirebaseDatabase.instance.ref();

Future<String?> addReview(
  String userName,
  String userStatement,
  double starRating,
) async {
  //access the child node in that database and that child node's child node
  final ref = databaseRef.child('UserReviews');
  final newReviewRef = ref.push();

  if ((userStatement == "") || (userName == "")) {
    return "Text Fields Cannot be Empty";
  }

  try {
    await newReviewRef.set({
      'username': userName,
      'statement': userStatement,
      'rating': starRating,
      'Monitored': false,
    });
    return null;
  } catch (e) {
    return "samting WONG!@@!@!";
  }
}

Stream<DatabaseEvent> readReviews() {
  final ref = databaseRef.child('UserReviews');
  return ref.onValue;
}
