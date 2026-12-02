//packages
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
//core
import 'package:azure_website/core/constants/Colors.dart';
import 'package:azure_website/core/constants/Fonts.dart';
import 'package:azure_website/core/constants/Fontsizes.dart';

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
      profilepic: "gio.jpg",
      link: "https://www.facebook.com/giovanniboygio.dizon",
    ),
    OwnerClass(
      info: "bewbfvjkhesv",
      name: "Leny Nucum Dizon",
      profilepic: "leny.jpg",
      link: "https://www.facebook.com/leny.dizon",
    ),
    OwnerClass(
      info: "The creator of this website",
      name: "Ezzelin Irvine Dizon",
      profilepic: "irvine.jpg",
      link: "https://www.facebook.com/irvine.dizon.9",
    ),
    OwnerClass(
      info: "The designer of the website",
      name: "Charlamagne Dizon",
      profilepic: "charla.jpg",
      link: "https://www.facebook.com/CDizon.11",
    ),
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
                text: "Lets contact one of the Owners!",
                fontWeight: FontWeight.bold,
                fontsize: Fontsize.mobileH2,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              for (final owners in listOwners) ...[
                SizedBox(height: cardGap),
                Material(
                  color: CardColor,
                  borderRadius: BorderRadius.circular(cardRadius),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(cardRadius),
                    onTap: () => openLink(owners.link),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(cardPadding),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(cardRadius),
                        border: Border.all(color: Colors.black, width: 0.5),
                        color: CardColor,
                      ),
                      child: Row(
                        children: [
                          Padding(
                            padding: EdgeInsets.fromLTRB(5, 0, 5, 0),
                            child: CircleAvatar(
                              radius: circularAvatarRadius,
                              backgroundImage: AssetImage(
                                "assets/images/BooknowPics/${owners.profilepic}",
                              ),
                            ),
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
                                  fontWeight: FontWeight.bold,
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

Future<void> openLink(String url) async {
  final uri = Uri.parse(url);
  if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
    debugPrint('Could not launch $url');
  }
}

class OwnerClass {
  String name;
  String info;
  String profilepic;
  String link;
  OwnerClass({
    required this.info,
    required this.name,
    required this.profilepic,
    required this.link,
  });
}
