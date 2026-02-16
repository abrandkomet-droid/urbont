import 'package:flutter/material.dart';
import '../../core/theme/URBONT_colors.dart';
import '../../core/theme/URBONT_typography.dart';

class PassengerBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  
  const PassengerBottomNavBar({
    required this.currentIndex,
    required this.onTap,
    super.key,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: URBONTColors.border)),
        boxShadow: [
          BoxShadow(
            color: Color(0x0D000000),
            offset: Offset(0, -2),
            blurRadius: 4,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildTab(0, Icons.home, 'Home'),
          _buildTab(1, Icons.list_alt, 'Trips'),
          _buildTab(2, Icons.chat_bubble_outline, 'Messages'),
          _buildTab(3, Icons.support_agent, 'Support'),
          _buildTab(4, Icons.person_outline, 'Profile'),
        ],
      ),
    );
  }
  
  Widget _buildTab(int index, IconData icon, String label) {
    final isActive = currentIndex == index;
    final color = isActive ? URBONTColors.accent : URBONTColors.textSecondary;
    
    return InkWell(
      onTap: () => onTap(index),
      child: SizedBox(
        width: 70,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 4),
            Text(
              label,
              style: URBONTTypography.caption.copyWith(color: color),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
