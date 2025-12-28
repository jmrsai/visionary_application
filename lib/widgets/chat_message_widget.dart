import 'package:flutter/material.dart';
import '../models/chat_models.dart';
import 'package:visionary_app/core/theme/app_theme.dart';

class ChatMessageWidget extends StatelessWidget {
  final ChatMessage message;
  final Function(String) onQuickReply;

  const ChatMessageWidget({
    super.key,
    required this.message,
    required this.onQuickReply,
  });

  @override
  Widget build(BuildContext context) {
    final isUser = message.type == MessageType.user;
    final isSystem = message.type == MessageType.system;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!isUser && !isSystem) _buildAIAvatar(),
              if (!isUser && !isSystem) const SizedBox(width: 8),
              Flexible(
                child: _buildMessageBubble(context, isUser, isSystem),
              ),
              if (isUser) const SizedBox(width: 48), // Balance spacing
            ],
          ),
          if (message.quickReplies != null) _buildQuickReplies(),
        ],
      ),
    );
  }

  Widget _buildAIAvatar() {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.smart_toy,
        size: 16,
        color: Colors.blue,
      ),
    );
  }

  Widget _buildMessageBubble(BuildContext context, bool isUser, bool isSystem) {
    Color bubbleColor;
    Color textColor;
    
    if (isUser) {
      bubbleColor = AppTheme.chatUserBubble;
      textColor = Colors.white;
    } else if (isSystem) {
      bubbleColor = AppTheme.chatSystemBubble;
      textColor = Colors.orange.shade800;
    } else {
      bubbleColor = AppTheme.chatAiBubble;
      textColor = Colors.black87;
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bubbleColor,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(16),
          topRight: const Radius.circular(16),
          bottomLeft: Radius.circular(isUser ? 16 : 4),
          bottomRight: Radius.circular(isUser ? 4 : 16),
        ),
        border: isSystem ? Border.all(color: Colors.orange.shade200) : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser && !isSystem) _buildAIHeader(),
          Text(
            message.content,
            style: TextStyle(
              color: textColor,
              fontSize: 14,
              height: 1.4,
            ),
          ),
          if (message.severity != null) _buildSeverityBadge(),
          if (message.analysis != null) _buildAnalysisDetails(),
        ],
      ),
    );
  }

  Widget _buildAIHeader() {
    return const Padding(
      padding: EdgeInsets.only(bottom: 4),
      child: Text(
        'AI Health Assistant',
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: Colors.blue,
        ),
      ),
    );
  }

  Widget _buildSeverityBadge() {
    if (message.severity == null) return const SizedBox.shrink();
    
    Color badgeColor;
    String badgeText;
    IconData badgeIcon;
    
    switch (message.severity!) {
      case MessageSeverity.emergency:
        badgeColor = AppTheme.severityEmergency;
        badgeText = '🚨 Emergency';
        badgeIcon = Icons.error;
        break;
      case MessageSeverity.high:
        badgeColor = AppTheme.severityHigh;
        badgeText = '⚠️ High Priority';
        badgeIcon = Icons.warning;
        break;
      case MessageSeverity.medium:
        badgeColor = AppTheme.severityMedium;
        badgeText = '📋 Moderate';
        badgeIcon = Icons.info;
        break;
      case MessageSeverity.low:
        badgeColor = AppTheme.severityLow;
        badgeText = '✅ Low Risk';
        badgeIcon = Icons.check_circle;
        break;
    }
    
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: badgeColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: badgeColor.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(badgeIcon, size: 12, color: badgeColor),
          const SizedBox(width: 4),
          Text(
            badgeText,
            style: TextStyle(
              color: badgeColor,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnalysisDetails() {
    if (message.analysis == null) return const SizedBox.shrink();
    
    final analysis = message.analysis!;
    
    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Analysis Details:',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Condition: ${analysis.condition}',
            style: const TextStyle(fontSize: 12),
          ),
          const SizedBox(height: 2),
          Text(
            'Confidence: ${analysis.confidence}%',
            style: const TextStyle(fontSize: 12),
          ),
          if (analysis.recommendations.isNotEmpty) ...[
            const SizedBox(height: 8),
            const Text(
              'Recommendations:',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
            ...analysis.recommendations.map((rec) => Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                '• $rec',
                style: const TextStyle(fontSize: 11),
              ),
            )),
          ],
        ],
      ),
    );
  }

  Widget _buildQuickReplies() {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      child: Wrap(
        spacing: 8,
        runSpacing: 4,
        children: message.quickReplies!.map((reply) => InkWell(
          onTap: () => onQuickReply(reply),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey.withOpacity(0.3)),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              reply,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.black87,
              ),
            ),
          ),
        )).toList(),
      ),
    );
  }
}
