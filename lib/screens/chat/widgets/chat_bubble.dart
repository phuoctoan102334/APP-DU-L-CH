import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class MessageBubbleComponent extends StatelessWidget {
  final String text;
  final bool isMe;
  final String? senderName;
  final String? time;
  final String? avatarAsset;
  final bool isFirstInGroup;

  const MessageBubbleComponent({
    super.key,
    required this.text,
    required this.isMe,
    this.senderName,
    this.time,
    this.avatarAsset,
    this.isFirstInGroup = true,
  });

  @override
  Widget build(BuildContext context) {
    return isMe ? _buildOutgoingBubble() : _buildIncomingBubble();
  }

  Widget _buildIncomingBubble() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isFirstInGroup)
            CircleAvatar(
              radius: 18,
              backgroundImage: avatarAsset != null ? AssetImage(avatarAsset!) : null,
              backgroundColor: Colors.grey[200],
              child: avatarAsset == null
                  ? const Icon(Icons.person, size: 20, color: Colors.white)
                  : null,
            )
          else
            const SizedBox(width: 36),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isFirstInGroup) ...[
                  Row(
                    children: [
                      Text(
                        senderName ?? "",
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1E1E1E),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        time ?? "",
                        style: const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                ],
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: ThemePalette.primary,
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(15),
                      topRight: const Radius.circular(15),
                      bottomLeft: Radius.circular(isFirstInGroup ? 0 : 15),
                      bottomRight: const Radius.circular(15),
                    ),
                  ),
                  child: Text(
                    text,
                    style: const TextStyle(color: Colors.white, fontSize: 15),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 40),
        ],
      ),
    );
  }

  Widget _buildOutgoingBubble() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (isFirstInGroup && time != null) ...[
            Text(time!, style: const TextStyle(fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 4),
          ],
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const SizedBox(width: 60),
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F5F9),
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(15),
                      topRight: const Radius.circular(15),
                      bottomLeft: const Radius.circular(15),
                      bottomRight: Radius.circular(isFirstInGroup ? 0 : 15),
                    ),
                  ),
                  child: Text(
                    text,
                    style: const TextStyle(color: Colors.black87, fontSize: 15),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
