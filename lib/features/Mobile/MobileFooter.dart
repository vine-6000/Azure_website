//Flutter
import 'package:flutter/material.dart';

//Packages
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
//Core
import 'package:azure_website/core/constants/Colors.dart';
import 'package:azure_website/core/constants/Fonts.dart';
import 'package:azure_website/core/constants/Fontsizes.dart';

class MobileFooter extends StatelessWidget {
  const MobileFooter({super.key});
  Future<void> openLink(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    double iconSizes = 30;
    double scrWidth = MediaQuery.of(context).size.width;
    return Stack(
      children: [
        Image.asset(
          'assets/images/backgrounds/bg1.png',
          height: 380,
          fit: BoxFit.cover,
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            scrWidth * 0.09,
            scrWidth * 0.13,
            scrWidth * 0.09,
            scrWidth * 0.13,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const SizedBox(width: 15),
                  SizedBox(
                    width: 230,
                    child: Image.asset(
                      'assets/images/Serenity_Suites.png',
                      color: AppColors.softWhite,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              Row(
                children: [
                  InkWell(
                    onTap: () => openLink(
                      'https://www.facebook.com/profile.php?id=100095294306147',
                    ),
                    child: FaIcon(
                      FontAwesomeIcons.facebook,
                      color: AppColors.softWhite,
                      size: iconSizes,
                    ),
                  ),
                  const SizedBox(width: 16),
                  InkWell(
                    onTap: () =>
                        openLink('https://www.instagram.com/your_handle'),
                    child: FaIcon(
                      FontAwesomeIcons.instagram,
                      color: AppColors.softWhite,
                      size: iconSizes,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),
              CanvaSans(
                text: "Contact us at:",
                fontsize: Fontsize.mobileBody,
                fontcolor: AppColors.softWhite,
              ),
              CanvaSans(
                text: "0908 550 4880",
                fontsize: Fontsize.mobileBody,
                fontcolor: AppColors.softWhite,
              ),
              CanvaSans(
                text: "serenitysuitee@gmail.com",
                fontsize: Fontsize.mobileBody,
                fontcolor: AppColors.softWhite,
              ),

              const SizedBox(height: 15),
              CanvaSans(
                text: "San Fernando Interchange, San Fernando,",
                fontsize: Fontsize.mobileBody,
                fontcolor: AppColors.softWhite,
              ),
              CanvaSans(
                text: "2000 Pampanga, Philippines",
                fontsize: Fontsize.mobileBody,
                fontcolor: AppColors.softWhite,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
