import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'widgets/chat_tile.dart';

class InboxView extends StatelessWidget {
  const InboxView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: Column(
          children: [
            _createTopDisplay(context),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(25),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    icon: Icon(Icons.search, color: Colors.grey),
                    hintText: "Search Chat",
                    hintStyle: TextStyle(color: Colors.grey),
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: const [
                  ConversationEntry(
                    name: "Yoo Jin",
                    lastMessage: "It's a beautiful place",
                    unreadCount: 2,
                    time: "10:32 AM",
                    avatarAsset: "img/avatar/1.png",
                  ),
                  ConversationEntry(
                    name: "Jonathan P",
                    lastMessage: "We can start at 8am",
                    time: "10:30 AM",
                    avatarAsset: "img/avatar/4.png",
                  ),
                  ConversationEntry(
                    name: "Myung Dae",
                    lastMessage: "See you tomorrow",
                    time: "11:30 AM",
                    avatarAsset: "img/avatar/8.png",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _createTopDisplay(BuildContext context) {
    return Stack(
      children: [
        Image.asset(
          'img/weather.png',
          width: double.infinity,
          height: 180,
          fit: BoxFit.cover,
        ),
        Positioned.fill(
          child: Container(color: Colors.black.withOpacity(0.1)),
        ),
        const Positioned(
          left: 20,
          bottom: 30,
          child: Text(
            "Chat",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        Positioned(
          top: MediaQuery.of(context).padding.top + 10,
          right: 20,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.search, color: Colors.white, size: 24),
          ),
        ),
      ],
    );
  }
}
