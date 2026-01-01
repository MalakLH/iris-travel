import 'package:flutter/material.dart';

/// Interactive date range picker screen matching the provided design.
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

  DateTime focusedDay = DateTime(2025, 8, 1);
  DateTime? selectedStartDay;
  DateTime? selectedEndDay;
  DateTime? hoveredDay;

  @override
  void initState() {
    super.initState();
    // Default selection to match the reference design.
    selectedStartDay = DateTime(2025, 8, 17);
    selectedEndDay = DateTime(2025, 8, 25);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildHeader(),
              const SizedBox(height: 24),
              _buildTitle(),
              const SizedBox(height: 32),
              _buildCalendarCard(),
              const SizedBox(height: 32),
              _buildContinueButton(),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const SizedBox(width: 60),
              Image.asset(
                'assets/images/logo.png',
            height: 48,
            fit: BoxFit.contain,
          ),
          TextButton(
            onPressed: () {},
            child: const Text(
              'Skip',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF6B6B6B),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    return Column(
      children: const [
        Text(
          "Let's go places",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 8),
        Text(
          "Choose the dates for your next adventure",
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Color(0xFF8A8A8A),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildCalendarCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: _cardColor,
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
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

  Widget _buildStepper({required String label, required VoidCallback onPrev, required VoidCallback onNext}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          onPressed: onPrev,
          icon: const Icon(Icons.chevron_left),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: _textPrimary,
            ),
          ),
        ),
        const Icon(Icons.arrow_drop_down, color: Colors.black54, size: 20),
        IconButton(
          onPressed: onNext,
          icon: const Icon(Icons.chevron_right),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
      ],
    );
  }

  Widget _buildWeekdaysRow() {
    const days = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: days
          .map(
            (d) => SizedBox(
              width: 30,
              child: Text(
                d,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF9AA0A6),
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildDateGrid() {
    final days = _generateVisibleDays(focusedDay);
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        mainAxisSpacing: 6,
        crossAxisSpacing: 5,
      ),
      itemCount: days.length,
      itemBuilder: (context, index) {
        final day = days[index];
        return _buildDayCell(day);
      },
    );
  }

  Widget _buildDayCell(DateTime day) {
    final bool isCurrentMonth = day.month == focusedDay.month;
    final bool isSelectedStart = _isSameDay(day, selectedStartDay);
    final bool isSelectedEnd = _isSameDay(day, selectedEndDay);
    final bool isInRange = _isInSelectedRange(day);
    final bool isHovered = hoveredDay != null && _isSameDay(day, hoveredDay);

    Color textColor;
    Color? fillColor;

    if (isSelectedStart || isSelectedEnd) {
      fillColor = _selectionColor;
      textColor = Colors.white;
    } else if (isInRange) {
      fillColor = _rangeColor;
      textColor = _textPrimary;
    } else if (!isCurrentMonth) {
      textColor = Colors.grey.shade400;
    } else {
      textColor = _textPrimary;
    }

    final bool showHover = isHovered && fillColor == null;

    return MouseRegion(
      onEnter: (_) => setState(() => hoveredDay = day),
      onExit: (_) => setState(() => hoveredDay = null),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: () => _handleDayTap(day),
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: fillColor ?? (showHover ? Colors.grey.shade300 : Colors.transparent),
          ),
          alignment: Alignment.center,
          constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
          child: Text(
            day.day.toString(),
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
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

  Widget _buildFooterColumn(String label, DateTime? date, {bool alignEnd = false}) {
    return Column(
      crossAxisAlignment: alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: _selectionColor,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          date != null ? _formatDate(date) : '--',
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: _textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildContinueButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: OutlinedButton(
          onPressed: () {},
          style: OutlinedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(28),
            ),
            side: const BorderSide(color: Colors.black, width: 1.4),
          ),
          child: const Text(
            'Continue',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }

  // --- Interaction helpers ---
  void _changeMonth(int delta) {
    setState(() {
      focusedDay = DateTime(focusedDay.year, focusedDay.month + delta, 1);
    });
  }

  void _changeYear(int delta) {
    setState(() {
      focusedDay = DateTime(focusedDay.year + delta, focusedDay.month, 1);
    });
  }

  void _handleDayTap(DateTime day) {
    setState(() {
      if (selectedStartDay == null || (selectedStartDay != null && selectedEndDay != null)) {
        selectedStartDay = day;
        selectedEndDay = null;
      } else if (selectedStartDay != null && selectedEndDay == null) {
        if (day.isAfter(selectedStartDay!)) {
          selectedEndDay = day;
        } else {
          selectedStartDay = day;
          selectedEndDay = null;
        }
      }
    });
  }

  // --- Date helpers ---
  List<DateTime> _generateVisibleDays(DateTime focus) {
    final DateTime firstOfMonth = DateTime(focus.year, focus.month, 1);
    final int weekdayFromSunday = firstOfMonth.weekday % 7; // Sunday -> 0
    final DateTime start = firstOfMonth.subtract(Duration(days: weekdayFromSunday));

    return List<DateTime>.generate(42, (i) => DateTime(start.year, start.month, start.day + i));
  }

  static bool _isSameDay(DateTime? a, DateTime? b) {
    if (a == null || b == null) return false;
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  bool _isInSelectedRange(DateTime day) {
    if (selectedStartDay == null || selectedEndDay == null) return false;
    final DateTime start = selectedStartDay!;
    final DateTime end = selectedEndDay!;
    return (day.isAfter(start) || _isSameDay(day, start)) && (day.isBefore(end) || _isSameDay(day, end));
  }

  static String _formatDate(DateTime date) {
    final String month = _monthLabels[date.month - 1];
    return '$month ${date.day}';
  }
}
