import 'package:azure_website/core/constants/Colors.dart';
import 'package:azure_website/core/constants/Fonts.dart';
import 'package:azure_website/core/constants/Fontsizes.dart';
import 'ClientsideCode.dart';
import 'package:azure_website/widgets/Snakcbar.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class Customdialogbox extends StatefulWidget {
  final VoidCallback toggleDialog;
  const Customdialogbox({required this.toggleDialog, super.key});

  @override
  State<Customdialogbox> createState() => _CustomdialogboxState();
}

class _CustomdialogboxState extends State<Customdialogbox> {
  @override
  Widget build(BuildContext context) {
    return DimBackground(toggleDialog: widget.toggleDialog);
  }
}

class DimBackground extends StatefulWidget {
  final VoidCallback toggleDialog;
  const DimBackground({required this.toggleDialog, super.key});

  @override
  State<DimBackground> createState() => _DimBackgroundState();
}

class _DimBackgroundState extends State<DimBackground> {
  bool visible = false;
  int animationduration = 300;

  Future<void> closeWithAnimation() async {
    setState(() => visible = false); // triggers the shrink/fade-out animation
    await Future.delayed(
      Duration(milliseconds: animationduration),
    ); // wait for animation to finish
    if (!mounted) return;
    widget.toggleDialog(); // NOW tell the parent to actually remove this widget
  }

  @override
  void initState() {
    super.initState();
    // start invisible/small, then trigger the animation right after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() => visible = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => closeWithAnimation(),
      child: SizedBox.expand(
        child: AnimatedOpacity(
          opacity: visible ? 1 : 0,
          duration: Duration(milliseconds: animationduration),
          child: Container(
            color: AppColors.softblack.withValues(alpha: 0.4),
            child: MainBody(toggleDialog: closeWithAnimation),
          ),
        ),
      ),
    );
  }
}

class MainBody extends StatefulWidget {
  final VoidCallback toggleDialog;
  const MainBody({required this.toggleDialog, super.key});

  @override
  State<MainBody> createState() => _MainBodyState();
}

class _MainBodyState extends State<MainBody> {
  bool visible = false;

  @override
  void initState() {
    super.initState();
    // start invisible/small, then trigger the animation right after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() => visible = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: () {},
      child: AnimatedScale(
        scale: visible ? 1.0 : 0.4,
        duration: Duration(milliseconds: 250),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: screenWidth * 0.8,
              height: 450,
              decoration: BoxDecoration(
                color: AppColors.mainBG,

                borderRadius: .circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: BodyContents(toggleDialog: widget.toggleDialog),
              ),
            ),
            scrollableReminder(),
          ],
        ),
      ),
    );
  }

  Widget scrollableReminder() {
    return Container(
      width: 200,

      decoration: BoxDecoration(
        color: AppColors.mainBG,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(15),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(PhosphorIconsBold.caretUp, size: 15),
          SizedBox(width: 10),
          Text("This is Scrollable"),
        ],
      ),
    );
  }
}

class BodyContents extends StatefulWidget {
  final VoidCallback toggleDialog;
  const BodyContents({required this.toggleDialog, super.key});

  @override
  State<BodyContents> createState() => _BodyContentsState();
}

class _BodyContentsState extends State<BodyContents> {
  //build the controllers here at the parent and pass it down to the children so they both have access to them

  final TextEditingController nameController = TextEditingController();
  final TextEditingController statementController = TextEditingController();

  int userRating = 0;

  void changRating(int rating) {
    setState(() => userRating = rating);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    //
    nameController.dispose();
    statementController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Agrandir(
            text: "Add Review Record!",
            fontWeight: FontWeight.w600,
            fontsize: Fontsize.mobileH2,
          ),
          const SizedBox(height: 10),
          UserName(nameController: nameController),
          const SizedBox(height: 10),
          UserRating(userRating: userRating, changRating: changRating),
          const SizedBox(height: 10),
          UserStatement(statementController: statementController),
          const SizedBox(height: 10),
          SaveandCancelButtons(
            toggleDialog: widget.toggleDialog,
            userRating: userRating,
            nameController: nameController,
            statementController: statementController,
          ),
        ],
      ),
    );
  }
}

class UserName extends StatelessWidget {
  final TextEditingController nameController;
  const UserName({required this.nameController, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CanvaSans(
          text: "Custommer Name:",
          fontWeight: FontWeight.w600,
          fontsize: Fontsize.mobileBody,
        ),
        SizedBox(height: 10),
        TextField(
          controller: nameController,
          keyboardType: TextInputType.multiline,
          textAlignVertical: TextAlignVertical
              .top, // text starts at the top, not vertically centered
          decoration: InputDecoration(
            hintText: "Ex: Irvine N. Dizon",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ],
    );
  }
}

class UserRating extends StatefulWidget {
  final void Function(int) changRating;
  final int userRating;
  const UserRating({
    required this.userRating,
    required this.changRating,
    super.key,
  });

  @override
  State<UserRating> createState() => _UserRatingState();
}

class _UserRatingState extends State<UserRating> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CanvaSans(
          text: "Custommer Rating:",
          fontWeight: FontWeight.w600,
          fontsize: Fontsize.mobileBody,
        ),
        SizedBox(height: 10),
        starWidgets(widget.userRating, widget.changRating),
      ],
    );
  }

  Widget starWidgets(int rating, void Function(int) changRating) {
    double starsize = 35;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        IconButton(
          onPressed: () => changRating(1),
          icon: Icon(
            (rating > 0) ? Icons.star : Icons.star_border,
            color: Colors.amber,
            size: starsize,
          ),
        ),
        IconButton(
          onPressed: () => changRating(2),
          icon: Icon(
            (rating > 1) ? Icons.star : Icons.star_border,
            color: Colors.amber,
            size: starsize,
          ),
        ),
        IconButton(
          onPressed: () => changRating(3),
          icon: Icon(
            (rating > 2) ? Icons.star : Icons.star_border,
            color: Colors.amber,
            size: starsize,
          ),
        ),
        IconButton(
          onPressed: () => changRating(4),
          icon: Icon(
            (rating > 3) ? Icons.star : Icons.star_border,
            color: Colors.amber,
            size: starsize,
          ),
        ),
        IconButton(
          onPressed: () => changRating(5),
          icon: Icon(
            (rating > 4) ? Icons.star : Icons.star_border,
            color: Colors.amber,
            size: starsize,
          ),
        ), // F
      ],
    );
  }
}

class UserStatement extends StatelessWidget {
  final TextEditingController statementController;
  const UserStatement({required this.statementController, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CanvaSans(
          text: "Custommer Statement:",
          fontWeight: FontWeight.w600,
          fontsize: Fontsize.mobileBody,
        ),
        SizedBox(height: 10),
        TextField(
          controller: statementController,
          maxLines: null, // allows unlimited line wrapping/growth
          minLines: 8, // starting visible height, in lines
          keyboardType: TextInputType.multiline,
          textAlignVertical: TextAlignVertical
              .top, // text starts at the top, not vertically centered
          decoration: InputDecoration(
            hintText: "Write their comment here...",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ],
    );
  }
}

class SaveandCancelButtons extends StatelessWidget {
  final VoidCallback toggleDialog;
  final TextEditingController nameController;
  final TextEditingController statementController;
  final int userRating;
  const SaveandCancelButtons({
    required this.toggleDialog,
    required this.nameController,
    required this.statementController,
    required this.userRating,

    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        button(
          buttonText: "Save",
          textColor: AppColors.mainBG,
          buttonColor: Colors.green.withValues(alpha: 0.93),
          function: () async {
            String userName = nameController.text.trim();
            String userStatement = statementController.text.trim();
            //!Might consider having half star reviews so Stored as bool but recorded as Int for now
            double starRating = userRating * 1;
            String? error = await addReview(
              userName,
              userStatement,
              starRating,
            );
            if (error == null) {
              if (!context.mounted) return; // <-- this, instead of `!mounted`
              showBeautifulSnackBar(
                context,
                message: "Saved Successfully to Data base!",
                type: SnackBarType.success,
              );
              toggleDialog();
            } else {
              if (!context.mounted) return; // <-- this, instead of `!mounted`
              showBeautifulSnackBar(
                context,
                message: "ERROR: $error",
                type: SnackBarType.error,
              );
            }
          },
        ),
        button(
          buttonText: "Cancel",
          textColor: AppColors.mainBG,
          buttonColor: Colors.red.withValues(alpha: 0.93),

          function: () {
            toggleDialog();
          },
        ),
      ],
    );
  }

  Widget button({
    required String buttonText,
    required Color textColor,
    required Color buttonColor,
    required Function() function,
  }) {
    return SizedBox(
      width: 100,
      child: OutlinedButton.icon(
        onPressed: () => function(),

        label: CanvaSans(
          text: buttonText,
          fontcolor: AppColors.brown,
          fontWeight: FontWeight.w600,
        ),

        style: OutlinedButton.styleFrom(
          backgroundColor: buttonColor,
          side: BorderSide(color: AppColors.brown, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30), // pill shape
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        ),
      ),
    );
  }
}
