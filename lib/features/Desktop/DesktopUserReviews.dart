import 'package:azure_website/core/constants/Colors.dart';
import 'package:azure_website/core/constants/Fonts.dart';
import 'package:azure_website/core/constants/Fontsizes.dart';
import 'package:azure_website/features/Streams.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class Desktopuserreviews extends StatefulWidget {
  const Desktopuserreviews({super.key});

  @override
  State<Desktopuserreviews> createState() => _DesktopuserreviewsState();
}

class _DesktopuserreviewsState extends State<Desktopuserreviews> {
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
    return Container(
      color: AppColors.azure,
      height: 600,
      child: Padding(
        padding: const EdgeInsets.all(50.0),
        child: IntrinsicHeight(
          child: Stack(
            children: [
              Guests(controller: controller),
              leftbutton(goPrevious),
              rightbutton(goNext),
            ],
          ),
        ),
      ),
    );
  }

  Widget leftbutton(Function() switchcom) {
    return Padding(
      padding: const EdgeInsets.only(left: 10),
      child: Align(
        alignment: Alignment.centerLeft,
        child: IconButton(
          onPressed: () => switchcom(),
          icon: Icon(
            Icons.chevron_left_rounded,
            size: 70,
            color: AppColors.softWhite,
          ),
        ),
      ),
    );
  }

  Widget rightbutton(Function() switchcom) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: Align(
        alignment: Alignment.centerRight,
        child: IconButton(
          onPressed: () => switchcom(),
          icon: Icon(
            Icons.chevron_right_rounded,
            size: 70,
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
  late Stream<DatabaseEvent> streamBuilder;

  @override
  void initState() {
    super.initState();
    streamBuilder = readReviews();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 550,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CanvaSans(
              text: "Let our guests speak for themselves!",
              fontsize: Fontsize.webH1,
              fontWeight: FontWeight.w700,
              fontcolor: AppColors.softWhite,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 40),
            Expanded(
              child: StreamBuilder(
                stream: streamBuilder,
                builder: (context, asyncSnapshot) {
                  if (!asyncSnapshot.hasData) {
                    return Center(child: CircularProgressIndicator());
                  }
                  final dataSnapshot = asyncSnapshot.data!.snapshot;
                  if (dataSnapshot.exists) {
                    final Map<dynamic, dynamic> allReviews =
                        dataSnapshot.value as Map<dynamic, dynamic>;
                    final List<dynamic> reviewsList = allReviews.values
                        .toList();

                    return PageView(
                      controller: widget.controller,
                      physics: NeverScrollableScrollPhysics(),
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
                      fontsize: Fontsize.webH2,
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

class GuestsBody extends StatelessWidget {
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
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CanvaSans(
            text: statement,
            fontsize: Fontsize.webH3,
            fontcolor: AppColors.softWhite,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20),
          CanvaSans(
            text: username,
            fontsize: Fontsize.webH3,
            fontcolor: AppColors.softWhite,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 40),
          Rating(rating: rating),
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
  double starsize = 50;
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
        ),
        Icon(
          (widget.rating > 3) ? Icons.star : Icons.star_border,
          color: Colors.amber,
          size: starsize,
        ),
        Icon(
          (widget.rating > 4) ? Icons.star : Icons.star_border,
          color: Colors.amber,
          size: starsize,
        ),
      ],
    );
  }
}
