import 'package:flutter/material.dart';
import 'package:pocketo/theme/theme_color.dart';
import 'package:pocketo/widget/pkt_icon.dart';

class PktTab {
  final String title;
  final PktIcons icon;

  const PktTab({required this.title, required this.icon});
}

class PktTabSwitcher extends StatelessWidget {
  final List<PktTab> tabs;
  final int selectedIndex;
  final ValueChanged<int> onTab;

  const PktTabSwitcher({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onTab,
  });

  Alignment _alignment() {
    if (tabs.length <= 1) {
      return Alignment.center;
    }

    final x = -1 + (selectedIndex * 2 / (tabs.length - 1));

    return Alignment(x, 0);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF).withValues(alpha: 0.38),
        border: Border.all(
          color: const Color(0xFFFFFFFF).withValues(alpha: 0.6),
        ),
        borderRadius: BorderRadius.circular(999),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000).withValues(alpha: 0.07),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SizedBox(
        height: 48,
        child: Stack(
          children: [
            AnimatedAlign(
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOutCubic,
              alignment: _alignment(),
              child: FractionallySizedBox(
                widthFactor: 1 / tabs.length,
                heightFactor: 1,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: AppColor.pktGradient,
                    borderRadius: BorderRadius.circular(999),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF000000).withValues(alpha: 0.25),
                        blurRadius: 20,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            Row(
              children: List.generate(tabs.length, (index) {
                final item = tabs[index];
                final selected = index == selectedIndex;

                return Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(999),
                    onTap: () => onTab(index),
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          PktIcon(
                            icon: item.icon,
                            size: 16,
                            color: selected
                                ? Colors.white
                                : const Color(0xFF6B7280),
                          ),

                          const SizedBox(width: 8),

                          AnimatedDefaultTextStyle(
                            duration: const Duration(milliseconds: 200),
                            curve: Curves.easeOutCubic,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: selected
                                  ? Colors.white
                                  : const Color(0xFF6B7280),
                            ),
                            child: Text(item.title),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
