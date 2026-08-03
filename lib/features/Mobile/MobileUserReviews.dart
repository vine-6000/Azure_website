import 'package:azure_website/core/constants/Colors.dart';
import 'package:azure_website/core/constants/Fonts.dart';
import 'package:azure_website/core/constants/Fontsizes.dart';
import 'package:azure_website/features/Streams.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class MobileUserReviews extends StatefulWidget {
  const MobileUserReviews({super.key});

  @override
  State<MobileUserReviews> createState() => _MobileUserReviewsState();
}

class _MobileUserReviewsState extends State<MobileUserReviews> {
  final PageController controller = PageController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void goNext() {
    controller.nextPage(
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void goPrevious() {
    controller.previousPage(
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Stack(
        children: [
          Container(
            color: AppColors.azure,
            height: 380,
            child: Padding(
              padding: const EdgeInsets.all(50.0),
              child: Guests(controller: controller),
            ),
          ),
          leftbutton(goPrevious),
          rightbutton(goNext),
        ],
      ),
    );
  }

  Widget leftbutton(Function() switchcom) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Align(
        alignment: Alignment.centerLeft,
        child: IconButton(
          onPressed: () {
            switchcom();
          },
          icon: Icon(
            Icons.chevron_left_rounded,
            size: 45,
            color: AppColors.softWhite,
          ),
        ),
      ),
    );
  }

  Widget rightbutton(Function() switchcom) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Align(
        alignment: Alignment.centerRight,
        child: IconButton(
          onPressed: () {
            switchcom();
          },
          icon: Icon(
            Icons.chevron_right_rounded,
            size: 45,
            color: AppColors.softWhite,
          ),
        ),
      ),
    );
  }
}

class Guests extends StatefulWidget {
  final PageController controller;
  const Guests({required this.controller, super.key});

  @override
  State<Guests> createState() => _GuestsState();
}

class _GuestsState extends State<Guests> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    //buuild the stream here

    streamBuilder = readReviews();
  }

  late Stream<DatabaseEvent> streamBuilder;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 500,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              child: CanvaSans(
                text: "Let our guests speak for themselves!",
                fontsize: Fontsize.mobileH1,
                fontWeight: FontWeight.w700,
                fontcolor: AppColors.softWhite,
                textAlign: TextAlign.center,
              ),
            ),

            Expanded(
              child: StreamBuilder(
                stream: streamBuilder,
                builder: (context, asyncSnapshot) {
                  if (!asyncSnapshot.hasData) {
                    return Expanded(child: CircularProgressIndicator());
                  }
                  //get the datasnapshot
                  final dataSnapshot =
                      asyncSnapshot.data!.snapshot; // <-- .snapshot here
                  Map<dynamic, dynamic> allReviews = {};
                  List<dynamic> reviewsList = [];
                  if (dataSnapshot.exists) {
                    allReviews = dataSnapshot.value as Map<dynamic, dynamic>;
                    //get just the values ignoring the keys
                    reviewsList = allReviews.values.toList();

                    //Filter out reviewlist to only include those with Monitired set to true
                    for (int i = reviewsList.length - 1; i >= 0; i--) {
                      // debugPrint("int $i = ${reviewsList[i]}");
                      if (!reviewsList[i]["Monitored"]) {
                        // print(
                        //   "int $i = ${reviewsList[i]["username"]} ${reviewsList[i]["Monitored"]}",
                        // );
                        reviewsList.remove(reviewsList[i]);
                      }
                    }

                    // debugPrint("$reviewsList");

                    return PageView(
                      controller: widget.controller,
                      physics:
                          NeverScrollableScrollPhysics(), // disables manual swiping
                      children: List.generate(reviewsList.length, (index) {
                        final review = reviewsList[index];
                        return GuestsBody(
                          username: review['username'],
                          statement: review['statement'],
                          rating: review['rating'],
                        );
                      }),
                    );
                  }
                  if (asyncSnapshot.hasError) {
                    return Center(
                      child: CanvaSans(
                        text: "Uh Oh... Something went wrong",
                        fontcolor: AppColors.lightorange,
                        fontWeight: FontWeight.bold,
                      ),
                    );
                  }
                  return Center(
                    child: CanvaSans(
                      text: "No Comments Recorded",
                      fontWeight: FontWeight.w600,
                      fontsize: Fontsize.mobileH2,
                      fontcolor: AppColors.mainBG,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class GuestsBody extends StatefulWidget {
  final String username;
  final String statement;
  final int rating;
  const GuestsBody({
    required this.username,
    required this.statement,
    required this.rating,

    super.key,
  });

  @override
  State<GuestsBody> createState() => _GuestsBodyState();
}

class _GuestsBodyState extends State<GuestsBody> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CanvaSans(
            text: widget.username,
            fontsize: Fontsize.mobileH3,
            fontcolor: AppColors.softWhite,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 10),
          CanvaSans(
            text: widget.statement,
            fontsize: Fontsize.mobileH3,
            fontcolor: AppColors.softWhite,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20),
          Rating(rating: widget.rating),
        ],
      ),
    );
  }
}

class Rating extends StatefulWidget {
  final int rating;
  const Rating({required this.rating, super.key});

  @override
  State<Rating> createState() => _RatingState();
}

class _RatingState extends State<Rating> {
  double starsize = 30;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(
          (widget.rating > 0) ? Icons.star : Icons.star_border,
          color: Colors.amber,
          size: starsize,
        ),
        Icon(
          (widget.rating > 1) ? Icons.star : Icons.star_border,
          color: Colors.amber,
          size: starsize,
        ),
        Icon(
          (widget.rating > 2) ? Icons.star : Icons.star_border,
          color: Colors.amber,
          size: starsize,
        ), // F
        Icon(
          (widget.rating > 3) ? Icons.star : Icons.star_border,
          color: Colors.amber,
          size: starsize,
        ), // F
        Icon(
          (widget.rating > 4) ? Icons.star : Icons.star_border,
          color: Colors.amber,
          size: starsize,
        ), // F
      ],
    );
  }
}

class UserReview {
  final String userName;
  final String userComment;
  final int rating; // Must be between 1 and 5

  const UserReview({
    required this.userName,
    required this.userComment,
    required this.rating,
  });
}
