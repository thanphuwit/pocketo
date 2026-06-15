import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pocketo/theme/theme_color.dart';

class BaseHeader extends StatelessWidget implements PreferredSizeWidget {
  const BaseHeader({Key? key}) : super(key: key);

  @override
  Size get preferredSize => const Size.fromHeight(74);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: EdgeInsets.only(left: 20, right: 20, top: 12, bottom: 16),
        // decoration: BoxDecoration(border: Border.all(color: Colors.black)),
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Good Morning',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      height: 1.25,
                    ),
                  ),
                  Text(
                    DateFormat('EEEE, MMM d').format(DateTime.now()),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF6B7280),
                      height: 20 / 13,
                    ),
                  ),
                ],
              ),
            ),
            // Container(
            //   width: 44,
            //   height: 44,
            //   alignment: Alignment.center,
            //   decoration: BoxDecoration(
            //     gradient: AppColor.pktGradient,
            //     borderRadius: BorderRadius.circular(999),
            //     boxShadow: [
            //       BoxShadow(
            //         color: Color(0xFF000000).withValues(alpha: 0.3),
            //         blurRadius: 24,
            //         offset: Offset(0, 0),
            //       ),
            //     ],
            //   ),
            //   child: Text(
            //     'SA',
            //     style: TextStyle(
            //       fontSize: 14,
            //       fontWeight: FontWeight.w700,
            //       color: Colors.white,
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
