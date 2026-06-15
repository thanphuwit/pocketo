import 'package:flutter/material.dart';
import 'package:pocketo/model/model.dart';
import 'package:pocketo/widget/list_item.dart';

class ListCard extends StatelessWidget {
  final List<Transaction> lists;
  const ListCard({super.key, required this.lists});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xFFFFFFFF).withValues(alpha: 0.7)),
        borderRadius: BorderRadius.circular(22),
        color: Color(0xFFFFFFFF).withValues(alpha: 0.55),
        boxShadow: [
          BoxShadow(
            color: Color(0xFF000000).withValues(alpha: 0.07),
            blurRadius: 24,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (int i = 0; i < lists.length; i++) ...[
            Padding(
              padding: const EdgeInsets.all(16),
              child: ListItem(
                type: lists[i].type,
                category: lists[i].category,
                title: lists[i].title,
                timestamp: lists[i].timestamp,
                amount: lists[i].amount,
              ),
            ),
            if (i < lists.length - 1)
              Divider(
                height: 1,
                color: Color(0xFF6B7280).withValues(alpha: 0.08),
              ),
          ],
        ],
      ),
    );
  }
}
