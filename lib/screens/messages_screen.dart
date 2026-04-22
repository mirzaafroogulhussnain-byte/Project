import 'package:flutter/material.dart';

import '../app_shared.dart';
import 'widgets.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  static const List<MessageThread> threads = [
    MessageThread(
      name: 'Order Support',
      message: 'Your smart watch order is packed and dispatching tonight.',
      time: '2m',
      unread: 2,
      avatar: Icons.support_agent_rounded,
    ),
    MessageThread(
      name: 'Deals Assistant',
      message: 'Flash sale: keyboards and speakers up to 25% off.',
      time: '11m',
      unread: 1,
      avatar: Icons.local_offer_outlined,
    ),
    MessageThread(
      name: 'Returns Desk',
      message: 'Return request approved. Pickup expected tomorrow.',
      time: '1h',
      unread: 0,
      avatar: Icons.assignment_return_outlined,
    ),
    MessageThread(
      name: 'The Shope Zone',
      message: 'Welcome to premium membership. Enjoy early access drops.',
      time: '3h',
      unread: 0,
      avatar: Icons.verified_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Messages',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 6),
        const Text(
          'Support, order updates and premium recommendations.',
          style: TextStyle(color: Color(0xFF475569)),
        ),
        const SizedBox(height: 14),
        ...threads.map(
          (thread) => Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => ChatScreen(thread: thread)),
                );
              },
              leading: CircleAvatar(
                backgroundColor: const Color(0xFFE0ECFF),
                child: Icon(thread.avatar, color: const Color(0xFF1E3A8A)),
              ),
              title: Text(thread.name, style: const TextStyle(fontWeight: FontWeight.w700)),
              subtitle: Text(
                thread.message,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    thread.time,
                    style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                  ),
                  const SizedBox(height: 6),
                  if (thread.unread > 0)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2563EB),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${thread.unread}',
                        style: const TextStyle(color: Colors.white, fontSize: 11),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key, required this.thread});

  final MessageThread thread;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(thread.name),
        backgroundColor: Colors.white,
      ),
      body: AppWallpaper(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: const [
                  ChatBubble(text: 'Hi! Need help with your recent order?', isMe: false),
                  ChatBubble(text: 'Yes, can I get delivery ETA for my keyboard?', isMe: true),
                  ChatBubble(text: 'Sure, estimated delivery is tomorrow by 6 PM.', isMe: false),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(12),
              color: Colors.white,
              child: Row(
                children: [
                  const Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Type a message',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: () {},
                    child: const Icon(Icons.send_rounded),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

