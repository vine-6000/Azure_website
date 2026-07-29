import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:azure_website/core/constants/Colors.dart';
import 'package:azure_website/core/constants/Fonts.dart';
import 'package:azure_website/core/constants/Fontsizes.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class InfoButton extends StatelessWidget {
  const InfoButton({super.key});
  final double radius = 40;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      right: 0,
      child: GestureDetector(
        onTap: () {
          AwesomeDialog(
            context: context,
            animType: AnimType.scale,
            dialogType: DialogType.noHeader,
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
            dialogBackgroundColor: AppColors.mainBG,

            body: SizedBox(
              height: 400,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.topCenter,
                      child: Agrandir(
                        text: "CALENDAR GUIDE",
                        fontWeight: FontWeight.w600,
                        fontsize: Fontsize.mobileH1,
                      ),
                    ),
                    CanvaSans(
                      text: "1. Changing Months",
                      fontWeight: FontWeight.w700,
                      fontsize: Fontsize.mobileH3,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 15, bottom: 15),
                      child: CanvaSans(
                        text:
                            "By default the calendar will show you the current month and current year. You can click the orange arrow beside the month and year to view other booked days in up comming months!.",
                        fontWeight: FontWeight.w600,
                        fontsize: Fontsize.mobileCaption,
                      ),
                    ),
                    CanvaSans(
                      text: "2. Distinct Colors",
                      fontWeight: FontWeight.w700,
                      fontsize: Fontsize.mobileH3,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 15, bottom: 5),
                      child: CanvaSans(
                        text:
                            "The Golden Color 💛, represents the present. This color can be seen in the Year, Month, and Date today",
                        fontWeight: FontWeight.w600,
                        fontsize: Fontsize.mobileCaption,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 15, bottom: 5),
                      child: CanvaSans(
                        text:
                            "The White Color 🤍, represents Availabilty. This color shows the dates available for bookings",
                        fontWeight: FontWeight.w600,
                        fontsize: Fontsize.mobileCaption,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 15, bottom: 5),
                      child: CanvaSans(
                        text:
                            "The Grey Color 🩶, represents Unavailability. This color shows the dates unavailable for bookings may it be previous days or marked days that are unavailable",
                        fontWeight: FontWeight.w600,
                        fontsize: Fontsize.mobileCaption,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 15, bottom: 15),
                      child: CanvaSans(
                        text:
                            "The Green Color 💚, represents Booked Dates. This color shows the dates where the unit has been booked",
                        fontWeight: FontWeight.w600,
                        fontsize: Fontsize.mobileCaption,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ).show();
        },
        child: Container(
          width: radius + 5,
          height: radius + 5,

          decoration: BoxDecoration(
            color: AppColors.darkgreen.withValues(alpha: 0.93),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Icon(
              Icons.info_outline,
              color: AppColors.textGold,
              size: radius,
            ),
          ),
        ),
      ),
    );
  }
}
