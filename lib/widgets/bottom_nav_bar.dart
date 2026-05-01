import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_typography.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key, required this.currentIndex, required this.onTap});
  final int currentIndex;
  final ValueChanged<int> onTap;

  static const _items = [
    _NavItem(icon: Icons.home_rounded, label: 'الرَّئيسِيَّة'),
    _NavItem(icon: Icons.menu_book_rounded, label: 'الدُّروس'),
    _NavItem(icon: Icons.emoji_events_rounded, label: 'الجَوائِز'),
    _NavItem(icon: Icons.chat_bubble_outline_rounded, label: 'أَصدِقاء'),
    _NavItem(icon: Icons.person_outline_rounded, label: 'حِسابي'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(_items.length, (i) {
          final active = i == currentIndex;
          final item = _items[i];
          return GestureDetector(
            onTap: () => onTap(i),
            behavior: HitTestBehavior.opaque,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 44, height: 30,
                  decoration: BoxDecoration(
                    color: active ? AppColors.mango.withValues(alpha: 0.125) : Colors.transparent,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Icon(item.icon, size: 22, color: active ? AppColors.mango : AppColors.muted),
                ),
                const SizedBox(height: 2),
                Text(
                  item.label,
                  style: AppTypography.caption.copyWith(
                    color: active ? AppColors.mango : AppColors.muted,
                    fontWeight: active ? FontWeight.w800 : FontWeight.w600,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class _NavItem {
  const _NavItem({required this.icon, required this.label});
  final IconData icon;
  final String label;
}
