import 'package:azure_website/core/constants/Colors.dart';
import 'package:azure_website/core/constants/Fonts.dart';
import 'package:azure_website/core/constants/Fontsizes.dart';
import 'package:azure_website/features/Mobile/Calendar/Clientsidecode.dart';
import 'package:azure_website/features/Mobile/Calendar/InfoButton.dart';
import 'package:azure_website/widgets/Loadingwidets.dart';
import 'package:azure_website/widgets/Snakcbar.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CalendarBody extends StatefulWidget {
  const CalendarBody({super.key});

  @override
  State<CalendarBody> createState() => _CalendarBodyState();
}

class _CalendarBodyState extends State<CalendarBody> {
  int monthOffset = 0;

  void adjustMonthOffSet(
    int key,
    int selMonth_Int,
    int currentMonth,
    int selYear_Int,
    int currentYear,
  ) {
    if (key == 1) {
      if ((selMonth_Int <= currentMonth) && (selYear_Int <= currentYear)) {
        showAnimatedToast(context, "You cannot view passed months");
        return;
      }

      setState(() => monthOffset--);
    } else {
      setState(() => monthOffset++);
    }
  }

  @override
  Widget build(BuildContext context) {
    //gets the day this month starts in

    //if that day is sunday reulst is 7, so 0 skips

    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Stack(
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Padding(
                  //ther is secretly paddinh padding so that the ICon at the top right is clickable
                  padding: const EdgeInsets.only(top: 20, right: 20, left: 20),
                  child: Container(
                    width: screenWidth * 0.85,
                    height: 400,
                    decoration: BoxDecoration(
                      color: AppColors.brown,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                        bottomLeft: Radius.circular(7),
                        bottomRight: Radius.circular(7),
                      ),
                    ),

                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        children: [
                          Container(
                            height: 50,
                            decoration: BoxDecoration(
                              color: AppColors.mainBG,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Year(
                              adjustMonthOffSet: adjustMonthOffSet,
                              selectedDateInfo: SelectedDateInfo(
                                monthOffset: monthOffset,
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppColors.brown,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Stack(
                                children: [
                                  SizedBox.expand(
                                    child: Image.asset(
                                      'assets/images/backgrounds/bg1.png',
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      children: [
                                        Dates(),
                                        Divider(
                                          thickness: 2,
                                          height: 0,
                                          color: AppColors.lightorange,
                                        ),
                                        SizedBox(height: 5),

                                        Days(
                                          sDI: SelectedDateInfo(
                                            monthOffset: monthOffset,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                InfoButton(),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class Year extends StatefulWidget {
  final Function(int, int, int, int, int) adjustMonthOffSet;
  final SelectedDateInfo selectedDateInfo;

  const Year({
    required this.adjustMonthOffSet,
    required this.selectedDateInfo,
    super.key,
  });

  @override
  State<Year> createState() => _YearState();
}

class _YearState extends State<Year> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            onPressed: () => widget.adjustMonthOffSet(
              1,
              widget.selectedDateInfo.selMonth_Int,
              TodayInfo.currentMonth,
              widget.selectedDateInfo.selYear_Int,
              TodayInfo.currentYear,
            ),
            icon: Icon(
              Icons.arrow_left_outlined,
              size: 30,
              color: AppColors.vividorange,
            ),
          ),
          SizedBox(
            width: 200,
            child: Center(
              child: CanvaSans(
                text: widget.selectedDateInfo.selectedYearandMonth.toString(),
                fontsize: Fontsize.mobileH2,
                fontWeight: FontWeight.w500,
                fontcolor:
                    ((TodayInfo.currentMonth ==
                            widget.selectedDateInfo.selMonth_Int) &&
                        (TodayInfo.currentYear ==
                            widget.selectedDateInfo.selYear_Int))
                    ? AppColors.textGold
                    : AppColors.brown,
              ),
            ),
          ),
          IconButton(
            onPressed: () => widget.adjustMonthOffSet(
              2,
              widget.selectedDateInfo.selMonth_Int,
              TodayInfo.currentMonth,
              widget.selectedDateInfo.selYear_Int,
              TodayInfo.currentYear,
            ),
            icon: Icon(
              Icons.arrow_right_outlined,
              size: 30,
              color: AppColors.vividorange,
            ),
          ),
        ],
      ),
    );
  }
}

class Dates extends StatelessWidget {
  const Dates({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30,
      child: GridView.count(
        padding: EdgeInsets.zero,
        crossAxisCount: 7,
        crossAxisSpacing: 2,
        children: [
          nameOfDates("Sun"),
          nameOfDates("Mon"),
          nameOfDates("Tue"),
          nameOfDates("Wed"),
          nameOfDates("Thu"),
          nameOfDates("Fri"),
          nameOfDates("Sat"),
        ],
      ),
    );
  }

  Widget nameOfDates(String name) {
    return Align(
      alignment: Alignment.topCenter,
      child: CanvaSans(
        text: name,
        fontWeight: FontWeight.w500,
        fontsize: Fontsize.mobileBody,
        fontcolor: AppColors.mainBG,
      ),
    );
  }
}

class Days extends StatefulWidget {
  final SelectedDateInfo sDI;

  const Days({required this.sDI, super.key});

  @override
  State<Days> createState() => _DaysState();
}

class _DaysState extends State<Days> {
  @override
  Widget build(BuildContext context) {
    final int daysSkiped = widget.sDI.skips;
    final int selectedYear = widget.sDI.selYear_Int;
    final int selectedMonth = widget.sDI.selMonth_Int;
    final int dayToday = TodayInfo.currentDay;
    final int monthToday = TodayInfo.currentMonth;
    final int yearToday = TodayInfo.currentYear;

    final int totaldays = widget.sDI.daysInSelectedMonth;
    final String recordedDate = '$selectedYear-$selectedMonth';

    int selectedDate(int index) {
      return (index - daysSkiped + 1);
    }

    //MAIN BODT OF WIDGET
    return StreamBuilder(
      stream: readDates(),
      builder: (context, asyncSnapshot) {
        if (!asyncSnapshot.hasData) {
          return Expanded(child: Loadingwidget());
        }
        //get the datasnapshot
        final dataSnapshot = asyncSnapshot.data!.snapshot; // <-- .snapshot here
        Map<dynamic, dynamic> e = {};
        if (dataSnapshot.exists) {
          e = dataSnapshot.value as Map<dynamic, dynamic>;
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
        return Expanded(
          child: GridView.count(
            padding: EdgeInsets.zero,
            crossAxisCount: 7,
            mainAxisSpacing: 2,
            crossAxisSpacing: 2,
            children: List.generate(
              totaldays + daysSkiped,
              (index) => (index > daysSkiped - 1)
                  ? daysContainer(
                      index: index,

                      isBooked:
                          (e["$recordedDate-${selectedDate(index)}"]) ?? false,
                      daysSkiped: daysSkiped,
                      selectedYear: selectedYear,
                      selectedMonth: selectedMonth,
                      dayToday: dayToday,
                      monthToday: monthToday,
                      yearToday: yearToday,
                    )
                  : blankContainer(),
            ),
          ),
        );
      },
    );
  }

  Widget daysContainer({
    required int index,

    required bool isBooked,
    required int daysSkiped,
    required int selectedYear,
    required int selectedMonth,
    required int dayToday,
    required int monthToday,
    required int yearToday,
  }) {
    return Container(
      decoration: BoxDecoration(
        color:
            ((dayToday > (index - daysSkiped + 1)) &&
                (monthToday == selectedMonth) &&
                (yearToday == selectedYear))
            ? AppColors.mainBG.withValues(alpha: 0.7)
            : (isBooked)
            ? Colors.lightGreen
            : AppColors.mainBG,
        borderRadius: BorderRadius.all(Radius.circular(6)),
      ),
      child: Align(
        alignment: Alignment.center,
        child: CanvaSans(
          text: "${index - daysSkiped + 1}",
          fontWeight:
              ((dayToday == (index - daysSkiped + 1)) &&
                  (monthToday == selectedMonth) &&
                  (yearToday == selectedYear))
              ? FontWeight.w900
              : FontWeight.w600,
          fontcolor:
              ((dayToday == (index - daysSkiped + 1)) &&
                  (monthToday == selectedMonth) &&
                  (yearToday == selectedYear))
              ? AppColors.textGold
              : AppColors.brown,
        ),
      ),
    );
  }

  Widget blankContainer() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(3)),
      ),
    );
  }
}

class TodayInfo {
  static DateTime selectedDate = DateTime.now();

  //mark as late because they are initializzed or was assigned a value in the body and not in the initializer
  static int currentYear = selectedDate.year;
  static int currentMonth = selectedDate.month;
  static int currentDay = selectedDate.day;
}

class SelectedDateInfo {
  final int monthOffset;
  late int daysInSelectedMonth = DateTime(
    TodayInfo.currentYear,
    TodayInfo.currentMonth + 1 + monthOffset,
    0,
  ).day;
  late int selMonth_Int = DateTime(
    TodayInfo.currentYear,
    TodayInfo.currentMonth + monthOffset,
  ).month;
  late int selYear_Int = DateTime(
    TodayInfo.currentYear,
    TodayInfo.currentMonth + monthOffset,
  ).year;

  late String selectedYearandMonth = DateFormat.yMMMM().format(
    DateTime(TodayInfo.currentYear, TodayInfo.currentMonth + monthOffset),
  );

  late int startingWeekday = DateTime(
    TodayInfo.currentYear,
    TodayInfo.currentMonth + monthOffset,
    1,
  ).weekday;

  late int skips = (startingWeekday == 7) ? 0 : startingWeekday;

  SelectedDateInfo({required this.monthOffset});
}
