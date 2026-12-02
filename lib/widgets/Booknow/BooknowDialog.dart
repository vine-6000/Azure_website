import 'package:azure_website/core/constants/Colors.dart';
import 'package:azure_website/core/constants/Fonts.dart';
import 'package:azure_website/core/constants/Fontsizes.dart';
import 'package:azure_website/main.dart';
import 'package:azure_website/widgets/Snakcbar.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

Future<void> bookNowDialog(BuildContext context) {
  // Easily changeable sizes
  const double headingFontSize = 22;
  const double nameFontSize = 16;
  const double detailsFontSize = 13;
  const double circularAvatarRadius = 20;
  const double cardRadius = 16;
  const double cardGap = 16;
  const double cardPadding = 12;

  const Color BackgroundColor = AppColors.lightorange;
  const Color CardColor = AppColors.lightorange;

  List<OwnerClass> listOwners = [
    OwnerClass(
      info: "bewbfvjkhesv",
      name: "Giovanny Roman Dizon",
      profilepic: "",
    ),
    OwnerClass(info: "bewbfvjkhesv", name: "Leny Nucum Dizon", profilepic: ""),
    OwnerClass(
      info: "bewbfvjkhesv",
      name: "Ezzelin Irvine Dizon",
      profilepic: "",
    ),
    OwnerClass(info: "bewbfvjkhesv", name: "Charlamagne Dizon", profilepic: ""),
  ];

  return showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) => Dialog(
      child: Container(
        width: 400,

        decoration: BoxDecoration(
          color: BackgroundColor,
          borderRadius: .circular(cardRadius),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CanvaSans(
                text: "Choose one of the owners:",
                fontWeight: FontWeight.bold,
                fontsize: Fontsize.mobileH2,
              ),
              const SizedBox(height: 12),
              for (final owners in listOwners) ...[
                SizedBox(height: cardGap),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(cardPadding),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(cardRadius),
                    border: Border.all(color: Colors.black, width: 0.5),
                    color: CardColor,
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: circularAvatarRadius,
                        // backgroundImage: AssetImage('assets/images/profile.jpg'),
                        child: Icon(Icons.person),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CanvaSans(
                              text: owners.name,
                              maxlines: 1,
                              fontsize: Fontsize.mobileH3,
                            ),
                            SizedBox(height: 4),
                            CanvaSans(
                              text: owners.info,
                              fontsize: Fontsize.mobileBody,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    ),
  );
}

class OwnerClass {
  String name;
  String info;
  String profilepic;
  OwnerClass({
    required this.info,
    required this.name,
    required this.profilepic,
  });
}
