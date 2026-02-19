import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_catalog/event_data.dart';
import 'package:provider/provider.dart';
import 'package:flutter_catalog/app_localizations.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => LanguageProvider(),
      child: CalendarApp(),
    ),
  );
}

class CalendarApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calendar App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: false, // IMPORTANT FIX FOR CARD THEME ERROR
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF8FAFF),
        textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme),
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF4361EE),
          secondary: Color(0xFF3F37C9),
          surface: Colors.white,
          background: Color(0xFFF8FAFF),
        ),
        cardTheme: CardThemeData(
          elevation: 4,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.grey, width: 1),
          ),
          margin: EdgeInsets.all(8),
        ),
      ),
      home: const CalendarHomePage(),
    );
  }
}

// ------------------------ MAIN HOME PAGE ------------------------

class CalendarHomePage extends StatefulWidget {
  const CalendarHomePage({Key? key}) : super(key: key);

  @override
  _CalendarHomePageState createState() => _CalendarHomePageState();
}

class _CalendarHomePageState extends State<CalendarHomePage> {
  late DateTime currentDate;
  late DateTime selectedDate;

  @override
  void initState() {
    super.initState();
    currentDate = DateTime.now();
    selectedDate = currentDate;
  }

  void _updateMonth(int month) {
    setState(() {
      currentDate = DateTime(currentDate.year, month);
      selectedDate = DateTime(currentDate.year, month, 1);
    });
  }

  void _updateYear(int year) {
    setState(() {
      currentDate = DateTime(year, currentDate.month);
    });
  }

  Future<void> _showMonthPickerDialog(BuildContext context) async {
    final int currentMonth = currentDate.month;
    final localizations = Provider.of<LanguageProvider>(
      context,
      listen: false,
    ).localizations;

    final int? pickedMonth = await showDialog<int>(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(localizations.selectMonthTitle),
          content: SizedBox(
            width: 320,
            height: 80,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(12, (index) {
                  final int month = index + 1;
                  final bool isSelected = month == currentMonth;

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () {
                        Navigator.of(context).pop(month);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF4361EE).withOpacity(0.12)
                              : Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF4361EE)
                                : Colors.grey.shade300,
                            width: isSelected ? 1.6 : 1.0,
                          ),
                        ),
                        child: Text(
                          localizations.monthNames[index],
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.normal,
                            color: isSelected
                                ? const Color(0xFF4361EE)
                                : Colors.grey.shade800,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        );
      },
    );

    if (pickedMonth != null) {
      _updateMonth(pickedMonth);
    }
  }

  Future<void> _showYearPickerDialog(BuildContext context) async {
    final int currentYear = currentDate.year;
    final int startYear = currentYear - 6;
    final int endYear = startYear + 11; // 12 options total
    final localizations = Provider.of<LanguageProvider>(
      context,
      listen: false,
    ).localizations;

    final int? pickedYear = await showDialog<int>(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(localizations.selectYearTitle),
          content: SizedBox(
            width: 320,
            height: 80,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(endYear - startYear + 1, (index) {
                  final int year = startYear + index;
                  final bool isSelected = year == currentYear;

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () {
                        Navigator.of(context).pop(year);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF4361EE).withOpacity(0.12)
                              : Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF4361EE)
                                : Colors.grey.shade300,
                            width: isSelected ? 1.6 : 1.0,
                          ),
                        ),
                        child: Text(
                          '$year',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.normal,
                            color: isSelected
                                ? const Color(0xFF4361EE)
                                : Colors.grey.shade800,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        );
      },
    );

    if (pickedYear != null) {
      _updateYear(pickedYear);
    }
  }

  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context);
    final localizations = languageProvider.localizations;
    final int year = currentDate.year;
    final String monthName = localizations.monthNames[currentDate.month - 1];
    final int daysInMonth = DateUtils.getDaysInMonth(year, currentDate.month);

    // Align the grid so the 1st of the month appears under the correct weekday.
    // DateTime.weekday: Monday = 1 ... Sunday = 7. Our header starts from Sunday,
    // so we map Sunday -> 0, Monday -> 1, ..., Saturday -> 6.
    final int firstWeekday = DateTime(year, currentDate.month, 1).weekday;
    final int firstDayOffset = firstWeekday % 7;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFF),
      body: Stack(
        children: [
          // Background: Calendar (App bar + weekday headers + grid)
          SafeArea(
            child: Column(
              children: [
                // ------------------------ APP BAR ------------------------
                Container(
                  margin: EdgeInsets.zero,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF4361EE), Color(0xFF3F37C9)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withOpacity(0.22),
                        blurRadius: 18,
                        offset: const Offset(0, 10),
                      ),
                    ],
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.18),
                      width: 1.2,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          localizations.appTitle,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      // MONTH + YEAR SELECTORS
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // ---------------- MONTH SELECTOR ----------------
                          InkWell(
                            borderRadius: BorderRadius.circular(30),
                            onTap: () => _showMonthPickerDialog(context),
                            child: Container(
                              width: 120,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(30),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              child: Center(
                                child: Text(
                                  monthName,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          // ---------------- YEAR SELECTOR ----------------
                          InkWell(
                            borderRadius: BorderRadius.circular(30),
                            onTap: () => _showYearPickerDialog(context),
                            child: Container(
                              width: 120,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(30),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              child: Center(
                                child: Text(
                                  '$year',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // ---------------- WEEKDAY HEADERS ----------------
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: localizations.weekdayHeaders
                        .map(
                          (day) => Container(
                            width: 40,
                            alignment: Alignment.center,
                            child: Text(
                              day,
                              style: const TextStyle(
                                color: Color(0xFF6B7280),
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),

                // ---------------- CALENDAR GRID ----------------
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    child: GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      // Extra cells at the beginning for days before the 1st.
                      itemCount: firstDayOffset + daysInMonth,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 7,
                            mainAxisSpacing: 2,
                            crossAxisSpacing: 2,
                            childAspectRatio: 1.25,
                          ),
                      itemBuilder: (context, index) {
                        // Empty slots before the first day of the month
                        if (index < firstDayOffset) {
                          return const SizedBox.shrink();
                        }

                        final int day = index - firstDayOffset + 1;

                        final bool isSelected =
                            selectedDate.year == year &&
                            selectedDate.month == currentDate.month &&
                            selectedDate.day == day;

                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.symmetric(
                            horizontal: 2,
                            vertical: 1,
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(12),
                              onTap: () {
                                setState(() {
                                  selectedDate = DateTime(
                                    year,
                                    currentDate.month,
                                    day,
                                  );
                                });
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? const Color(0xFF4361EE).withOpacity(0.1)
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(12),
                                  border: isSelected
                                      ? Border.all(
                                          color: const Color(0xFF4361EE),
                                          width: 2,
                                        )
                                      : null,
                                ),
                                child: Center(
                                  child: Text(
                                    '$day',
                                    style: TextStyle(
                                      color: isSelected
                                          ? const Color(0xFF4361EE)
                                          : const Color(0xFF2D3748),
                                      fontSize: 14,
                                      fontWeight: isSelected
                                          ? FontWeight.bold
                                          : FontWeight.normal,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          // FOREGROUND: Draggable Events bottom sheet
          DraggableScrollableSheet(
            // Only two effective positions: 50% and 75% of the screen height
            initialChildSize: 0.5,
            minChildSize: 0.5,
            maxChildSize: 0.75,
            snap: true,
            snapSizes: const [0.5, 0.75],
            builder: (context, scrollController) {
              return Container(
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 5,
                      blurRadius: 15,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 40,
                          height: 4,
                          margin: const EdgeInsets.only(bottom: 20),
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      Text(
                        localizations.eventsTitle,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.grey[800],
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${selectedDate.day} ${localizations.monthNames[selectedDate.month - 1]} ${selectedDate.year}',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              color: Colors.grey[600],
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                      const SizedBox(height: 16),

                      // Show static events for the selected date
                      Builder(
                        builder: (context) {
                          final DateTime key = DateTime(
                            selectedDate.year,
                            selectedDate.month,
                            selectedDate.day,
                          );

                          final events = staticEvents[key] ?? const <String>[];

                          if (events.isEmpty) {
                            return Text(
                              localizations.noEventsMessage,
                              style: const TextStyle(
                                color: Color(0xFF6B7280),
                                fontSize: 14,
                              ),
                            );
                          }

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: events
                                .map(
                                  (e) => Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 4.0,
                                    ),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Icon(
                                          Icons.circle,
                                          size: 6,
                                          color: Color(0xFF4361EE),
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            e,
                                            style: const TextStyle(
                                              color: Color(0xFF4B5563),
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                                .toList(),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
      // ---------------- FLOATING ACTION BUTTON FOR LANGUAGE SWITCH ----------------
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          languageProvider.toggleLanguage();
        },
        backgroundColor: Colors.transparent,
        elevation: 0,
        child: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF4361EE), Color(0xFF3F37C9)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF4361EE).withOpacity(0.4),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: Text(
              languageProvider.currentLanguage == AppLanguage.english
                  ? 'E'
                  : 'తె',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
