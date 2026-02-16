import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/urbont_colors.dart';
import '../../../core/theme/urbont_typography.dart';
import '../../../core/theme/urbont_spacing.dart';
import '../../../core/services/translation_service.dart';
import '../../../shared/widgets/urbont_app_bar.dart';
import '../../../shared/widgets/app_input.dart';

class ChatScreen extends StatefulWidget {
  final String conversationId;
  final String otherUserName;
  final String otherUserRole; // 'driver' or 'passenger'
  
  const ChatScreen({
    required this.conversationId,
    required this.otherUserName,
    required this.otherUserRole,
    super.key,
  });
  
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  final _translationService = TranslationService();
  
  bool _showTranslations = true;
  bool _isLoading = false;
  
  // Mock messages (TODO: Fetch from Supabase Realtime)
  final List<Map<String, dynamic>> _messages = [
    {
      'id': '1',
      'text': 'Hello! I am on my way to pick you up.',
      'originalLang': 'en',
      'translatedText': 'Hola! Voy en camino a recogerte.',
      'translatedLang': 'es',
      'senderId': 'driver1',
      'senderName': 'John Smith',
      'timestamp': DateTime.now().subtract(const Duration(minutes: 5)),
      'isMe': false,
    },
    {
      'id': '2',
      'text': 'Gracias! ¿Cuánto tiempo falta?',
      'originalLang': 'es',
      'translatedText': 'Thank you! How much time is left?',
      'translatedLang': 'en',
      'senderId': 'passenger1',
      'senderName': 'Maria Garcia',
      'timestamp': DateTime.now().subtract(const Duration(minutes: 4)),
      'isMe': true,
    },
    {
      'id': '3',
      'text': 'About 5 minutes',
      'originalLang': 'en',
      'translatedText': 'Aproximadamente 5 minutos',
      'translatedLang': 'es',
      'senderId': 'driver1',
      'senderName': 'John Smith',
      'timestamp': DateTime.now().subtract(const Duration(minutes: 3)),
      'isMe': false,
    },
  ];
  
  Future<void> _sendMessage() async {
    if (_messageController.text.trim().isEmpty) return;
    
    setState(() => _isLoading = true);
    
    final messageText = _messageController.text.trim();
    _messageController.clear();
    
    // Auto-translate the message
    final translation = await _translationService.autoTranslate(messageText);
    
    // Add message to list
    setState(() {
      _messages.add({
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'text': messageText,
        'originalLang': translation['originalLang'],
        'translatedText': translation['translated'],
        'translatedLang': translation['translatedLang'],
        'senderId': 'currentUser',
        'senderName': 'You',
        'timestamp': DateTime.now(),
        'isMe': true,
      });
      _isLoading = false;
    });
    
    // Scroll to bottom
    Future.delayed(const Duration(milliseconds: 100), () {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
    
    // TODO: Send to Supabase Realtime
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: URBONTAppBar(
        title: widget.otherUserName,
        showBackButton: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.interpreter_mode),
            onPressed: () {
              context.push('/interpreter-mode');
            },
            tooltip: 'Interpreter Mode',
          ),
          IconButton(
            icon: Icon(_showTranslations ? Icons.translate : Icons.translate_outlined),
            onPressed: () {
              setState(() => _showTranslations = !_showTranslations);
            },
            tooltip: _showTranslations ? 'Hide Translations' : 'Show Translations',
          ),
        ],
      ),
      body: Column(
        children: [
          // Translation Toggle Banner
          if (_showTranslations)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: URBONTSpacing.md,
                vertical: URBONTSpacing.sm,
              ),
              color: URBONTColors.accent.withOpacity(0.1),
              child: Row(
                children: [
                  const Icon(Icons.translate, color: URBONTColors.accent, size: 16),
                  const SizedBox(width: URBONTSpacing.sm),
                  Expanded(
                    child: Text(
                      'Auto-translation enabled',
                      style: URBONTTypography.caption.copyWith(
                        color: URBONTColors.accent,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          
          // Messages List
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(URBONTSpacing.md),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                return _buildMessageBubble(message);
              },
            ),
          ),
          
          // Input Area
          Container(
            padding: const EdgeInsets.all(URBONTSpacing.md),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [URBONTShadows.lg],
            ),
            child: SafeArea(
              child: Row(
                children: [
                  Expanded(
                    child: AppInput(
                      controller: _messageController,
                      hint: 'Type a message...',
                      maxLines: null,
                      onSubmitted: (_) => _sendMessage(),
                    ),
                  ),
                  const SizedBox(width: URBONTSpacing.sm),
                  IconButton(
                    icon: _isLoading
                        ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.send),
                    onPressed: _isLoading ? null : _sendMessage,
                    color: URBONTColors.accent,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildMessageBubble(Map<String, dynamic> message) {
    final isMe = message['isMe'] as bool;
    final originalLang = message['originalLang'] as String;
    final translatedLang = message['translatedLang'] as String;
    
    return Padding(
      padding: const EdgeInsets.only(bottom: URBONTSpacing.md),
      child: Row(
        mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isMe) ...[
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: URBONTColors.accent.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.person, size: 16, color: URBONTColors.accent),
            ),
            const SizedBox(width: URBONTSpacing.sm),
          ],
          Flexible(
            child: Column(
              crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                // Message Bubble
                Container(
                  padding: const EdgeInsets.all(URBONTSpacing.md),
                  decoration: BoxDecoration(
                    color: isMe ? URBONTColors.accent : URBONTColors.surface,
                    borderRadius: BorderRadius.circular(URBONTRadius.lg),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Language Flag
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            originalLang == 'en' ? '🇺🇸' : '🇪🇸',
                            style: const TextStyle(fontSize: 12),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            originalLang.toUpperCase(),
                            style: URBONTTypography.caption.copyWith(
                              color: isMe ? Colors.white70 : URBONTColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      
                      // Original Text
                      Text(
                        message['text'] as String,
                        style: URBONTTypography.body.copyWith(
                          color: isMe ? Colors.white : URBONTColors.textPrimary,
                        ),
                      ),
                      
                      // Translation
                      if (_showTranslations) ...[
                        const SizedBox(height: URBONTSpacing.sm),
                        Container(
                          padding: const EdgeInsets.all(URBONTSpacing.sm),
                          decoration: BoxDecoration(
                            color: isMe
                                ? Colors.white.withOpacity(0.2)
                                : URBONTColors.background,
                            borderRadius: BorderRadius.circular(URBONTRadius.sm),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                translatedLang == 'en' ? '🇺🇸' : '🇪🇸',
                                style: const TextStyle(fontSize: 10),
                              ),
                              const SizedBox(width: 4),
                              Flexible(
                                child: Text(
                                  message['translatedText'] as String,
                                  style: URBONTTypography.caption.copyWith(
                                    color: isMe ? Colors.white70 : URBONTColors.textSecondary,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                
                // Timestamp
                const SizedBox(height: 4),
                Text(
                  _formatTimestamp(message['timestamp'] as DateTime),
                  style: URBONTTypography.caption.copyWith(
                    color: URBONTColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          if (isMe) const SizedBox(width: URBONTSpacing.sm),
        ],
      ),
    );
  }
  
  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);
    
    if (difference.inMinutes < 1) return 'Just now';
    if (difference.inMinutes < 60) return '${difference.inMinutes}m ago';
    if (difference.inHours < 24) return '${difference.inHours}h ago';
    
    return '${timestamp.month}/${timestamp.day} ${timestamp.hour}:${timestamp.minute.toString().padLeft(2, '0')}';
  }
  
  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}
