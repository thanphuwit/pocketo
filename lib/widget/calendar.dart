import 'package:flutter/material.dart';
import 'package:pocketo/theme/theme_color.dart';

class CalendarItem {
  final String day;
  final String date;
  final int amount;
  final bool isActive;
  CalendarItem({
    required this.day,
    required this.date,
    required this.amount,
    this.isActive = false,
  });
}

class Calendar extends StatelessWidget {
  final List<CalendarItem> days;
  const Calendar({super.key, required this.days});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(color: Colors.white),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: days
            .map(
              (item) => _CalendarDate(
                day: item.day,
                date: item.date,
                amount: item.amount,
                isActive: item.isActive,
              ),
            )
            .toList(),
      ),
    );
  }
}

class _CalendarDate extends StatelessWidget {
  const _CalendarDate({
    required this.day,
    required this.date,
    required this.amount,
    this.isActive = false,
  });
  final String day;
  final String date;
  final int amount;
  final bool isActive;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46,
      padding: EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        gradient: isActive ? AppColor.pktGradient : null,
        borderRadius: BorderRadius.circular(14),
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: Color(0xFF000000).withValues(alpha: 0.35),
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Column(
        spacing: 4,
        children: [
          Text(
            day,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: isActive
                  ? Color(0xFFFFFFFF).withValues(alpha: 0.8)
                  : Color(0xFF6B7280),
            ),
          ),
          Text(
            date,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: isActive ? Color(0xFFFFFFFF) : Color(0xFF1F2937),
            ),
          ),
          Text(
            '฿$amount',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: isActive
                  ? Color(0xFFFFFFFF).withValues(alpha: 0.8)
                  : Color(0xFF6B7280),
            ),
          ),
          _CalendarDot(color: Colors.red),
        ],
      ),
    );
  }
}

class _CalendarDot extends StatelessWidget {
  const _CalendarDot({required this.color});
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 4,
      height: 4,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }
}
