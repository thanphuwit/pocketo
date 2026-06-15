import 'package:flutter/material.dart';

class CombineCard extends StatelessWidget {
  final List<Widget> children;
  const CombineCard({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Color(0xFF000000).withValues(alpha: 0.1),
            blurRadius: 32,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: Column(children: [...children]),
    );
  }
}
