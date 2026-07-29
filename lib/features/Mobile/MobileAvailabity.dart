import 'package:azure_website/core/constants/Colors.dart';
import 'package:azure_website/core/constants/Fonts.dart';
import 'package:azure_website/core/constants/Fontsizes.dart';
import 'package:azure_website/features/Mobile/Calendar/ViewCalendar.dart';
import 'package:flutter/material.dart';

class MobileAvailabilityPage extends StatefulWidget {
  const MobileAvailabilityPage({super.key});

  @override
  State<MobileAvailabilityPage> createState() => _MobileAvailabilityPageState();
}

class _MobileAvailabilityPageState extends State<MobileAvailabilityPage> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 500,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 30, bottom: 20),
            child: CanvaSans(
              text: "Check Our Availability!",
              fontsize: Fontsize.mobileH1,
              fontWeight: FontWeight.w700,
            ),
          ),
          CalendarBody(),
        ],
      ),
    );
  }
}
