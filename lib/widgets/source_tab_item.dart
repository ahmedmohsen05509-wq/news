import 'package:flutter/material.dart';

class SourceTabItem extends StatelessWidget {
  final String title;
  final bool isSelected;
  final bool isDarkMode;
  final VoidCallback onTap;

  const SourceTabItem({
    super.key,
    required this.title,
    required this.isSelected,
    required this.isDarkMode,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor = isDarkMode ? Colors.white : const Color(0xFF171717);
    final activeTextColor = isDarkMode ? Colors.black : Colors.white;

    final inactiveBorderColor = isDarkMode ? Colors.white54 : const Color(0xFF171717);
    final inactiveTextColor = isDarkMode ? Colors.white : const Color(0xFF171717);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? activeColor : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isSelected ? activeColor : inactiveBorderColor,
            width: 1.5,
          ),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              color: isSelected ? activeTextColor : inactiveTextColor,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }
}
