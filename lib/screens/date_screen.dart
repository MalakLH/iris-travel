import 'package:flutter/material.dart';
import 'cities_screen.dart';

class DateScreen extends StatefulWidget {
  const DateScreen({super.key});

  @override
  State<DateScreen> createState() => _DateScreenState();
}

class _DateScreenState extends State<DateScreen> {
  static const Color _cardColor = Color(0xFFEAF2F8);
  static const Color _rangeColor = Color(0xFFB0C8E0);
  static const Color _selectionColor = Color(0xFF900C28);
  static const Color _textPrimary = Color(0xFF1A1A1A);
  static const List<String> _monthLabels = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  DateTime focusedDay = DateTime(2026, 7, 1);
  DateTime? selectedStartDay;
  DateTime? selectedEndDay;
  DateTime? hoveredDay;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromRGBO(233, 240, 248, 1.0),
              Color.fromRGBO(249, 252, 255, 1.0),
              Color.fromRGBO(233, 240, 248, 1.0),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: TextButton(
                    onPressed: () =>
                        Navigator.pushReplacementNamed(context, '/home'),
                    child: const Text(
                      "Skip",
                      style: TextStyle(
                          color: Colors.blueAccent,
                          fontWeight: FontWeight.w600,
                          fontSize: 16),
                    ),
                  ),
                ),
                Image.asset('assets/images/logo.png', height: 80),
                const SizedBox(height: 20),
                _buildTitle(),
                const SizedBox(height: 32),
                _buildCalendarCard(),
                const SizedBox(height: 32),
                _buildContinueButton(), // La méthode corrigée est ici
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- MÉTHODE CORRIGÉE ---
  Widget _buildContinueButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: OutlinedButton(
          onPressed: () {
            // On vérifie que les DEUX dates sont sélectionnées
            if (selectedStartDay != null && selectedEndDay != null) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CitiesScreen(
                    startDate: selectedStartDay!,
                    endDate: selectedEndDay!,
                  ),
                ),
              );
            } else {
              // Message d'erreur si une date manque
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Please select a start AND an end date"),
                  backgroundColor: Colors.redAccent,
                ),
              );
            }
          },
          style: OutlinedButton.styleFrom(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
            side: const BorderSide(color: Colors.black, width: 1.4),
          ),
          child: const Text(
            'Continue',
            style: TextStyle(
                fontSize: 16, fontWeight: FontWeight.w700, color: Colors.black),
          ),
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return const Column(
      children: [
        Text(
          "Let's go places",
          style: TextStyle(
              fontSize: 26, fontWeight: FontWeight.bold, color: Colors.black),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 8),
        Text(
          "Choose the dates for your next adventure",
          style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Color(0xFF8A8A8A)),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildCalendarCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Column(
        children: [
          _buildCalendarHeader(),
          const SizedBox(height: 8),
          _buildWeekdaysRow(),
          const SizedBox(height: 6),
          _buildDateGrid(),
          const SizedBox(height: 10),
          _buildFooter(),
        ],
      ),
    );
  }

  Widget _buildCalendarHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildStepper(
          label: _monthLabels[focusedDay.month - 1],
          onPrev: () => _changeMonth(-1),
          onNext: () => _changeMonth(1),
        ),
        _buildStepper(
          label: focusedDay.year.toString(),
          onPrev: () => _changeYear(-1),
          onNext: () => _changeYear(1),
        ),
      ],
    );
  }

  Widget _buildStepper(
      {required String label,
      required VoidCallback onPrev,
      required VoidCallback onNext}) {
    return Row(
      children: [
        IconButton(
            onPressed: onPrev,
            icon: const Icon(Icons.chevron_left),
            constraints: const BoxConstraints()),
        Text(label,
            style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: _textPrimary)),
        const Icon(Icons.arrow_drop_down, color: Colors.black54, size: 20),
        IconButton(
            onPressed: onNext,
            icon: const Icon(Icons.chevron_right),
            constraints: const BoxConstraints()),
      ],
    );
  }

  Widget _buildWeekdaysRow() {
    const days = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: days
          .map((d) => SizedBox(
              width: 30,
              child: Text(d,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF9AA0A6)))))
          .toList(),
    );
  }

  Widget _buildDateGrid() {
    final days = _generateVisibleDays(focusedDay);
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 7, mainAxisSpacing: 6, crossAxisSpacing: 5),
      itemCount: days.length,
      itemBuilder: (context, index) => _buildDayCell(days[index]),
    );
  }

  Widget _buildDayCell(DateTime day) {
    final bool isCurrentMonth = day.month == focusedDay.month;
    final bool isSelectedStart = _isSameDay(day, selectedStartDay);
    final bool isSelectedEnd = _isSameDay(day, selectedEndDay);
    final bool isInRange = _isInSelectedRange(day);
    final bool isHovered = hoveredDay != null && _isSameDay(day, hoveredDay);

    Color textColor = isSelectedStart || isSelectedEnd
        ? Colors.white
        : (isInRange
            ? _textPrimary
            : (isCurrentMonth ? _textPrimary : Colors.grey.shade400));
    Color? fillColor = isSelectedStart || isSelectedEnd
        ? _selectionColor
        : (isInRange ? _rangeColor : null);

    return MouseRegion(
      onEnter: (_) => setState(() => hoveredDay = day),
      onExit: (_) => setState(() => hoveredDay = null),
      child: InkWell(
        onTap: () => _handleDayTap(day),
        child: Container(
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: fillColor ??
                  (isHovered ? Colors.grey.shade300 : Colors.transparent)),
          alignment: Alignment.center,
          child: Text(day.day.toString(),
              style: TextStyle(
                  fontSize: 13, fontWeight: FontWeight.w600, color: textColor)),
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildFooterColumn('Start', selectedStartDay),
        _buildFooterColumn('End', selectedEndDay, alignEnd: true),
      ],
    );
  }

  Widget _buildFooterColumn(String label, DateTime? date,
      {bool alignEnd = false}) {
    return Column(
      crossAxisAlignment:
          alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: _selectionColor)),
        Text(date != null ? _formatDate(date) : '--',
            style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: _textPrimary)),
      ],
    );
  }

  void _changeMonth(int delta) => setState(() =>
      focusedDay = DateTime(focusedDay.year, focusedDay.month + delta, 1));
  void _changeYear(int delta) => setState(() =>
      focusedDay = DateTime(focusedDay.year + delta, focusedDay.month, 1));

  void _handleDayTap(DateTime day) {
    setState(() {
      if (selectedStartDay == null ||
          (selectedStartDay != null && selectedEndDay != null)) {
        selectedStartDay = day;
        selectedEndDay = null;
      } else if (day.isAfter(selectedStartDay!)) {
        selectedEndDay = day;
      } else {
        selectedStartDay = day;
      }
    });
  }

  List<DateTime> _generateVisibleDays(DateTime focus) {
    final DateTime firstOfMonth = DateTime(focus.year, focus.month, 1);
    final DateTime start =
        firstOfMonth.subtract(Duration(days: firstOfMonth.weekday % 7));
    return List.generate(
        42, (i) => DateTime(start.year, start.month, start.day + i));
  }

  bool _isSameDay(DateTime? a, DateTime? b) =>
      a != null &&
      b != null &&
      a.year == b.year &&
      a.month == b.month &&
      a.day == b.day;

  bool _isInSelectedRange(DateTime day) {
    if (selectedStartDay == null || selectedEndDay == null) return false;
    return day.isAfter(selectedStartDay!) && day.isBefore(selectedEndDay!);
  }

  String _formatDate(DateTime date) =>
      '${_monthLabels[date.month - 1]} ${date.day}';
}
