
import 'package:azure_website/core/constants/Colors.dart';
import 'package:azure_website/core/constants/Fonts.dart';
import 'package:azure_website/core/constants/Fontsizes.dart';
import 'package:flutter/material.dart';

class Loadingwidget extends StatefulWidget {
  const Loadingwidget({super.key});

  @override
  State<Loadingwidget> createState() => _LoadingwidgetState();
}

class _LoadingwidgetState extends State<Loadingwidget> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // this runs after the first frame has been built and rendered

      runSequence();
    });
  }

  int counter = 0;

  void runSequence() async {
    await Future.delayed(Duration(milliseconds: 650));
    if (!mounted) return;
    setState(() => counter++);
    await Future.delayed(Duration(milliseconds: 650));
    if (!mounted) return;
    setState(() => counter++);
    await Future.delayed(Duration(milliseconds: 650));
    if (!mounted) return;
    setState(() => counter = 0);
    if (!mounted) return;
    runSequence();
  }

  List<String> message = [
    "Loading Please Wait .",
    "Loading Please Wait . .",
    "Loading Please Wait . . .",
  ];
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black54.withValues(alpha: 0.5),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(color: AppColors.softWhite),
            const SizedBox(height: 15),
            CanvaSans(
              text: message[counter],
              fontcolor: AppColors.softWhite,
              fontsize: Fontsize.mobileH3,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),
      ),
    );
  }
}
