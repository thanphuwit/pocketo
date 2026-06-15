import 'package:flutter/material.dart';
import 'package:pocketo/model/model.dart';
import 'package:pocketo/theme/theme_color.dart';
import 'package:pocketo/widget/pkt_icon.dart';
import 'package:intl/intl.dart';

class ListItem extends StatelessWidget {
  final String type;
  final String category;
  final String title;
  final DateTime timestamp;
  final double amount;
  const ListItem({
    super.key,
    required this.type,
    required this.category,
    required this.title,
    required this.timestamp,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        spacing: 12,
        children: [
          // Container(
          //   width: 44,
          //   height: 44,
          //   decoration: BoxDecoration(
          //     gradient: AppColor.pktGradient,
          //     borderRadius: BorderRadius.circular(12),
          //   ),
          //   child: PktIcon.fromName(name: category, size: 20),
          // ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                ),
                Row(
                  spacing: 6,
                  children: [
                    // Container(
                    //   width: 16,
                    //   height: 16,
                    //   decoration: BoxDecoration(
                    //     color: Colors.black,
                    //     shape: BoxShape.circle,
                    //   ),
                    // ),
                    Text(
                      formatTransactionDate(timestamp.toString()),
                      style: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
                    ),

                    // Text(
                    //   'Sat · Today, 7:30 PM',
                    //   style: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
                    // ),
                  ],
                ),
              ],
            ),
          ),
          Text(
            '${type == 'expense' ? '-' : '+'}$amount\฿',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: type == 'expense' ? Colors.red : Colors.green,
            ),
          ),
        ],
      ),
    );
  }
}

String formatTransactionDate(String timestampStr) {
  try {
    String cleanTimestamp = timestampStr.replaceAll('+00', '');
    // 1. แปลง String จาก Supabase ให้กลายเป็น DateTime Object (เป็นเวลา Local ของเครื่องผู้ใช้)
    DateTime dateTime = DateTime.parse(cleanTimestamp);

    // 2. ดึงเวลาปัจจุบันมาเทียบ (ตัดเศษเวลาให้เหลือแค่วันที่)
    DateTime now = DateTime.now();
    DateTime today = DateTime(now.year, now.month, now.day);
    DateTime yesterday = today.subtract(const Duration(days: 1));
    DateTime targetDate = DateTime(dateTime.year, dateTime.month, dateTime.day);

    // 3. กำหนดคำจำกัดความ (Today / Yesterday / หรือชื่อวันปกติ)
    String dayPrefix = '';
    if (targetDate == today) {
      dayPrefix = 'Today';
    } else if (targetDate == yesterday) {
      dayPrefix = 'Yesterday';
    } else {
      // ถ้าไม่ใช่ วันนี้/เมื่อวาน ให้แสดงเป็นชื่อวันย่อ เช่น "Sun", "Mon", "Sat"
      dayPrefix = DateFormat('E').format(dateTime);
    }

    // 4. จัดฟอร์แมตส่วนที่เหลือ: ชื่อวันย่อร่วมกับเวลา เช่น "Sat · Today, 7:30 PM"
    // ดึงชื่อวัน (เช่น Sat)
    // ดึงเวลา (เช่น 7:30 PM)
    String timeStr = DateFormat('h:mm a').format(dateTime);

    // นำมาร้อยเรียงเข้าด้วยกันตามฟอร์แมตที่คุณต้องการ
    return '$dayPrefix, $timeStr';
  } catch (e) {
    return 'Invalid Date'; // ดักเผื่อกรณี Data ส่งมาผิดพลาดแอปจะได้ไม่พัง
  }
}
