import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/urbont_colors.dart';
import '../../../core/theme/urbont_typography.dart';
import '../../../core/theme/urbont_spacing.dart';
import '../../../shared/widgets/urbont_app_bar.dart';
import '../../../shared/widgets/app_card.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'Messages',
        showBackButton: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(URBONTSpacing.md),
        children: [
          _buildConversationCard(
            context: context,
            driverName: 'John Smith',
            lastMessage: 'I\'m 5 minutes away',
            time: '2 min ago',
            unread: true,
          ),
          const SizedBox(height: URBONTSpacing.sm),
          _buildConversationCard(
            context: context,
            driverName: 'Maria Garcia',
            lastMessage: 'Thank you for the ride!',
            time: '1 hour ago',
            unread: false,
          ),
          const SizedBox(height: URBONTSpacing.sm),
          _buildConversationCard(
            context: context,
            driverName: 'Support Team',
            lastMessage: 'How can we help you today?',
            time: 'Yesterday',
            unread: false,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigate to interpreter mode
          context.push('/interpreter-mode');
        },
        backgroundColor: URBONTColors.accent,
        child: const Icon(Icons.interpreter_mode, color: Colors.white),
      ),
    );
  }
  
  Widget _buildConversationCard({
    required BuildContext context,
    required String driverName,
    required String lastMessage,
    required String time,
    required bool unread,
  }) {
    return AppCard(
      onTap: () {
        // Navigate to chat screen
        context.push(
          '/chat/conversation_123',
          extra: {
            'otherUserName': driverName,
            'otherUserRole': 'driver',
          },
        );
      },
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: URBONTColors.accent.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person, color: URBONTColors.accent, size: 28),
          ),
          const SizedBox(width: URBONTSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      driverName,
                      style: URBONTTypography.label.copyWith(
                        fontWeight: unread ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                    Text(time, style: URBONTTypography.caption),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        lastMessage,
                        style: URBONTTypography.body.copyWith(
                          color: unread ? URBONTColors.textPrimary : URBONTColors.textSecondary,
                          fontWeight: unread ? FontWeight.w600 : FontWeight.normal,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (unread) ...[
                      const SizedBox(width: 8),
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: URBONTColors.accent,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
