import 'package:azure_website/core/constants/Colors.dart';
import 'package:azure_website/core/constants/Fonts.dart';
import 'package:azure_website/core/constants/Fontsizes.dart';
import 'package:flutter/material.dart';

class Mobileamenitiespage extends StatefulWidget {
  const Mobileamenitiespage({super.key});

  @override
  State<Mobileamenitiespage> createState() => _MobileamenitiespageState();
}

class _MobileamenitiespageState extends State<Mobileamenitiespage> {
  int curPhotoNum = 1;
  final int totalNumberPhoto = 8;

  late Future<void> precacheFuture;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheFuture = precacheAllImages();
  }

  Future<void> precacheAllImages() async {
    for (int i = 1; i <= totalNumberPhoto; i++) {
      await precacheImage(
        AssetImage('assets/images/Ammenitites_Photos/$i.jpg'),
        context,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    double scrWidth = MediaQuery.of(context).size.width;

    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CanvaSans(
          text: "Ammenities You’ll Love!",
          fontsize: Fontsize.mobileH1,
          fontWeight: FontWeight.w700,
        ),
        const SizedBox(height: 30),
        Container(
          color: AppColors.softWhite,
          width: scrWidth,
          height: 300,
          child: FutureBuilder(
            future: precacheFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return Center(child: CircularProgressIndicator());
              }
              return Stack(
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    switchInCurve: Curves.easeIn,
                    switchOutCurve: Curves.easeOut,
                    child: Image.asset(
                      width: scrWidth,
                      'assets/images/Ammenitites_Photos/$curPhotoNum.jpg',
                      key: ValueKey<int>(curPhotoNum),
                      cacheWidth: 800,
                      fit: BoxFit.cover,
                      alignment: Alignment.center,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.black54,
                        ),
                        child: IconButton(
                          onPressed: () {
                            if (curPhotoNum > 1) {
                              setState(() => curPhotoNum--);
                            }
                          },
                          icon: Icon(
                            Icons.chevron_left_rounded,
                            size: 25,
                            color: AppColors.softWhite,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.black54,
                        ),
                        child: IconButton(
                          onPressed: () {
                            if (curPhotoNum < totalNumberPhoto) {
                              setState(() => curPhotoNum++);
                            }
                          },
                          icon: Icon(
                            Icons.chevron_right_rounded,
                            size: 25,
                            color: AppColors.softWhite,
                          ),
                        ),
                      ),
                    ),
                  ),
                  photoMarker(curPhotoNum, scrWidth, totalNumberPhoto),
                ],
              );
            },
          ),
        ),
        Ammeneties(curPhotoCount: curPhotoNum),
      ],
    );
  }

  Widget photoMarker(
    int current_photo_number,
    double scrWidth,
    int totalNumberPhoto,
  ) {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: SizedBox(
          width: 120,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(totalNumberPhoto, (index) {
              int dotNumber = index + 1;
              return Icon(
                current_photo_number == dotNumber
                    ? Icons.circle
                    : Icons.circle_outlined,
                color: Colors.white,
                size: 10,
              );
            }),
          ),
        ),
      ),
    );
  }
}

// Ammeneties class unchanged — no edits needed there
class Ammeneties extends StatelessWidget {
  final int curPhotoCount;

  const Ammeneties({required this.curPhotoCount, super.key});

  static final List<String> ammenetieHeader = [
    "Wave Pool and Man-made Beach Access",
    "Complimentary High-Speed Wi-Fi and Unlimited Netflix",
    "Complete Kitchen Facilities, including:",
    "Fresh Towels and Complimentary Guest Essentials",
    "Breathtaking Views of the Surrounding Landscape",
    "Your Own Private Slice of Beach, Steps Away",
    "Peaceful Lounge Areas Made for Unwinding",
    "More Exciting Amenities Coming Soon!",
  ];
  static final List<Widget> subheading = [
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CanvaSans(
          text: "Pool rates are ₱200 per person.",
          fontsize: Fontsize.mobileBody,
          fontcolor: AppColors.softblack,
          textAlign: TextAlign.start,
        ),
        CanvaSans(
          text: "Hours of operation are from Wednesday to Monday",
          fontsize: Fontsize.mobileBody,
          fontcolor: AppColors.softblack,
        ),
      ],
    ),

    CanvaSans(text: "", fontsize: Fontsize.mobileBody),
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        CanvaSans(
          text: "\u2022 Refrigerator",
          fontsize: Fontsize.mobileBody,
          fontcolor: AppColors.softblack,
        ),
        CanvaSans(
          text: "\u2022 Microwave",
          fontsize: Fontsize.mobileBody,
          fontcolor: AppColors.softblack,
        ),
        CanvaSans(
          text: "\u2022 Kettle",
          fontsize: Fontsize.mobileBody,
          fontcolor: AppColors.softblack,
        ),
        CanvaSans(
          text: "\u2022 nduction Cooker",
          fontsize: Fontsize.mobileBody,
          fontcolor: AppColors.softblack,
        ),
        CanvaSans(
          text: "\u2022 Rice Cooker",
          fontsize: Fontsize.mobileBody,
          fontcolor: AppColors.softblack,
        ),
        CanvaSans(
          text: "\u2022 Dining Utensils",
          fontsize: Fontsize.mobileBody,
          fontcolor: AppColors.softblack,
        ),
      ],
    ),
    CanvaSans(text: "", fontsize: Fontsize.mobileBody),
    CanvaSans(text: "", fontsize: Fontsize.mobileBody),
    CanvaSans(text: "", fontsize: Fontsize.mobileBody),
    CanvaSans(text: "", fontsize: Fontsize.mobileBody),
    CanvaSans(text: "", fontsize: Fontsize.mobileBody),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.lightgrey,
      height: 300,
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.all(35),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CanvaSans(
              text: ammenetieHeader[curPhotoCount - 1],
              fontsize: Fontsize.mobileH3,
              fontWeight: FontWeight.w600,
            ),
            const SizedBox(height: 5),
            subheading[curPhotoCount - 1],
          ],
        ),
      ),
    );
  }
}
