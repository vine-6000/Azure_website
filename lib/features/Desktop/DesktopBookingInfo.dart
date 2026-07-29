import 'package:azure_website/core/constants/Colors.dart';
import 'package:azure_website/core/constants/Fonts.dart';
import 'package:azure_website/core/constants/Fontsizes.dart';
import 'package:azure_website/widgets/Snakcbar.dart';
import 'package:flutter/material.dart';

class DesktopBookinginfo extends StatelessWidget {
  const DesktopBookinginfo({super.key});

  @override
  Widget build(BuildContext context) {
    double scrWidth = MediaQuery.of(context).size.width;
    double containerWidth = scrWidth * 0.28;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 55),
          child: Align(
            alignment: Alignment.topLeft,
            child: CanvaSans(
              text: "Booking Information",
              fontsize: Fontsize.webH1,
              fontWeight: FontWeight.w700,
              fontcolor: AppColors.softblack,
            ),
          ),
        ),
        SizedBox(height: 30),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(width: 20),
              BookingHoursSection(containerWidth: containerWidth),
              SizedBox(width: 20),
              ImportantNotesSection(containerWidth: containerWidth),
              SizedBox(width: 20),
              RatesSection(containerWidth: containerWidth),
            ],
          ),
        ),
        SizedBox(height: 50),
        LuxuryButton(text: "Book Now!"),
      ],
    );
  }
}

class BookingHoursSection extends StatelessWidget {
  final double containerWidth;

  const BookingHoursSection({required this.containerWidth, super.key});

  final Color textColor = AppColors.lightorange;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: containerWidth,
      decoration: BoxDecoration(
        color: AppColors.brown,
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CanvaSans(
              text: "Hours",
              fontsize: Fontsize.webH2,
              fontcolor: textColor,
              fontWeight: FontWeight.w600,
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CanvaSans(
                      text: "Check In",
                      fontsize: Fontsize.webH3,
                      fontcolor: textColor,
                    ),
                    CanvaSans(
                      text: "Check Out",
                      fontsize: Fontsize.webH3,
                      fontcolor: textColor,
                    ),
                  ],
                ),
                SizedBox(width: 50),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CanvaSans(
                      text: "2 PM",
                      fontsize: Fontsize.webH3,
                      fontcolor: textColor,
                    ),
                    CanvaSans(
                      text: "12 Noon",
                      fontsize: Fontsize.webH3,
                      fontcolor: textColor,
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 30),
            CanvaSans(
              text: "Key pick up via mailbox",
              fontsize: Fontsize.webH3,
              fontcolor: textColor,
            ),
          ],
        ),
      ),
    );
  }
}

class ImportantNotesSection extends StatelessWidget {
  final double containerWidth;

  const ImportantNotesSection({required this.containerWidth, super.key});

  final Color textColor = AppColors.lightorange;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: containerWidth,

      decoration: BoxDecoration(
        color: AppColors.brown,
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CanvaSans(
              text: "Important Notes",
              fontsize: Fontsize.webH2,
              fontcolor: textColor,
              fontWeight: FontWeight.w600,
            ),
            Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CanvaSans(
                    text: "\u2022 Pool is closed every Tuesday for maintenance",
                    fontsize: Fontsize.webH3,
                    fontcolor: textColor,
                  ),
                  CanvaSans(
                    text: "\u2022 Proper swimwear required",
                    fontsize: Fontsize.webH3,
                    fontcolor: textColor,
                  ),
                  CanvaSans(
                    text: "\u2022 Non-smoking unit",
                    fontsize: Fontsize.webH3,
                    fontcolor: textColor,
                  ),
                  CanvaSans(
                    text: "\u2022 Light cooking only",
                    fontsize: Fontsize.webH3,
                    fontcolor: textColor,
                  ),
                  CanvaSans(
                    text: "\u2022 Clean as you go",
                    fontsize: Fontsize.webH3,
                    fontcolor: textColor,
                  ),
                  CanvaSans(
                    text: "\u2022 Security deposit: ₱1,000 (refundable)",
                    fontsize: Fontsize.webH3,
                    fontcolor: textColor,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RatesSection extends StatelessWidget {
  final double containerWidth;

  const RatesSection({required this.containerWidth, super.key});
  final Color textColor = AppColors.lightorange;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: containerWidth,

      decoration: BoxDecoration(
        color: AppColors.brown,
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CanvaSans(
              text: "Rates",
              fontsize: Fontsize.webH2,
              fontcolor: textColor,
              fontWeight: FontWeight.w600,
            ),
            SizedBox(height: 15),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CanvaSans(
                  text: "Weekdays",
                  fontsize: Fontsize.webH3,
                  fontcolor: textColor,
                  fontWeight: FontWeight.w700,
                ),
                CanvaSans(
                  text: "₱2,500 (2 people)",
                  fontsize: Fontsize.webH3,
                  fontcolor: textColor,
                ),
                SizedBox(height: 20),
                CanvaSans(
                  text: "Weekends",
                  fontsize: Fontsize.webH3,
                  fontcolor: textColor,
                  fontWeight: FontWeight.w700,
                ),
                CanvaSans(
                  text: "₱2,800 (2 people)",
                  fontsize: Fontsize.webH3,
                  fontcolor: textColor,
                ),
                SizedBox(height: 20),
                CanvaSans(
                  text: "Additional Person",
                  fontsize: Fontsize.webH3,
                  fontcolor: textColor,
                  fontWeight: FontWeight.w700,
                ),
                CanvaSans(
                  text: "₱300/head \n(max. of 4 people)",
                  fontsize: Fontsize.webH3,
                  fontcolor: textColor,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class LuxuryButton extends StatelessWidget {
  final String text;
  // final VoidCallback onPressed;

  const LuxuryButton({required this.text, super.key});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: () {
        showCustomSnackBar(context, "User clicked Book now!");
      },
      style: OutlinedButton.styleFrom(
        // 1. Match the dark brown/charcoal text & border color from your image
        side: const BorderSide(color: Color(0xFF4A3E3D), width: 1.0),
        foregroundColor: const Color(0xFF4A3E3D),

        // 2. Button shape (rectangular with tiny rounded corners for smoothness)
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.0)),

        // 3. internal breathing room (padding) to match the aspect ratio
        padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 16.0),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 16.0,
          fontWeight: FontWeight.w400,
          letterSpacing:
              1.5, // Subtle letter spacing to match the luxury aesthetic
        ),
      ),
    );
  }
}
