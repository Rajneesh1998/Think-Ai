import 'package:flutter/material.dart';
import 'package:markdown_widget/markdown_widget.dart';
import 'package:think_ai/model/chat_message_model.dart';
import 'package:think_ai/widgets/color_utils.dart';

class MessageBubble extends StatelessWidget {
  final ChatMessageModel message;

  const MessageBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final bool isUser = message.role == "user";

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        padding: const EdgeInsets.all(14),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.82,
        ),
        decoration: BoxDecoration(
          color: isUser ? ColorUtils.button : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(18),
            topRight: const Radius.circular(18),
            bottomLeft: Radius.circular(isUser ? 18 : 4),
            bottomRight: Radius.circular(isUser ? 4 : 18),
          ),
          border: isUser ? null : Border.all(color: Colors.grey.shade300),
          boxShadow: isUser
              ? null
              : [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: isUser
            ? SelectableText(
          message.content,
          style: const TextStyle(
            fontSize: 15,
            height: 1.45,
            color: Colors.white,
          ),
        )
            : MarkdownBlock(
          data: message.content,
          selectable: true,
          config: MarkdownConfig(
            configs: [
              PConfig(
                textStyle: const TextStyle(
                  fontSize: 15,
                  height: 1.6,
                  color: Colors.black87,
                ),
              ),
              H1Config(
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  height: 1.4,
                  color: Colors.black,
                ),
              ),
              H2Config(
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  height: 1.4,
                  color: Colors.black,
                ),
              ),
              H3Config(
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  height: 1.4,
                  color: Colors.black,
                ),
              ),
              CodeConfig(
                style: const TextStyle(
                  fontSize: 14,
                  fontFamily: 'monospace',
                  height: 1.5,
                ),
              ),
              PreConfig(
                decoration: BoxDecoration(
                  color: const Color(0xfff5f5f5),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xffe0e0e0)),
                ),
                padding: const EdgeInsets.all(12),
              ),
              BlockquoteConfig(
                textColor: Colors.black87,
                sideColor: Colors.blueGrey,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}