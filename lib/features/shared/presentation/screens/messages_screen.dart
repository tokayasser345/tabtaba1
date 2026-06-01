import 'package:flutter/material.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';
import 'package:tabtaba/features/shared/presentation/screens/chat_conversation_screen.dart';

// SCREEN 8: Messages

class MessagesScreen extends StatefulWidget {
  final bool isTherapist;
  final bool hideBottomNav;

  const MessagesScreen({
    super.key,
    this.isTherapist = true,
    this.hideBottomNav = false,
  });

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  final TextEditingController _searchController = TextEditingController();

  List<Map<String, dynamic>> _filteredChats(
    List<Map<String, dynamic>> chats,
    String query,
  ) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return chats;
    return chats
        .where((c) => (c['name'] as String).toLowerCase().contains(q))
        .toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chats = [
      {
        'name': 'Yassin Al-Jamal',
        'msg': 'Thank you doctor, I feel much b...',
        'time': '10:45 AM',
        'unread': 2,
      },
      {
        'name': 'Noura Al-Saeed',
        'msg': "Can we postpone Tuesday's ses...",
        'time': 'Yesterday',
        'unread': 0,
      },
      {
        'name': 'Mohammed Khalid',
        'msg': 'The weekly report has been sent.',
        'time': 'Monday',
        'unread': 0,
      },
      {
        'name': 'Fahad bin Issa',
        'msg': "Received the notes, I'll work on t...",
        'time': 'May 22',
        'unread': 0,
      },
      {
        'name': 'Toka yasser',
        'msg': "Thank you for the session yesterday, I feel much better.",
        'time': 'May 22',
        'unread': 0,
      },
    ];

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: BoxDecoration(
          gradient: AppColors.verticalBackgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Messages',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      const Text(
                        'Connect with your patients calmly',
                        style: TextStyle(color: AppColors.textGrey),
                      ),
                      const SizedBox(height: 16),

                      // Search
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.search, color: AppColors.textGrey),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                controller: _searchController,
                                onChanged: (_) => setState(() {}),
                                decoration: const InputDecoration(
                                  hintText: 'Search for a patient...',
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                            if (_searchController.text.isNotEmpty)
                              IconButton(
                                tooltip: 'Clear',
                                onPressed: () {
                                  _searchController.clear();
                                  setState(() {});
                                },
                                icon: const Icon(Icons.close, size: 18),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Active now
                      Row(
                        children: [
                          const Text(
                            'ACTIVE NOW',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(width: 6),
                          const CircleAvatar(
                            radius: 4,
                            backgroundColor: Colors.green,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      SizedBox(
                        height: 80,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: ['Ahmed A.', 'Sarah M.', 'Layla K.']
                              .map(
                                (name) => Padding(
                                  padding: const EdgeInsets.only(right: 16),
                                  child: GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute<void>(
                                          builder: (_) =>
                                              ChatConversationScreen(
                                                chatName: name,
                                              ),
                                        ),
                                      );
                                    },
                                    child: Column(
                                      children: [
                                        Stack(
                                          children: [
                                            CircleAvatar(
                                              radius: 26,
                                              backgroundColor:
                                                  AppColors.primaryLight,
                                              child: const Icon(
                                                Icons.person,
                                                color: AppColors.primary,
                                              ),
                                            ),
                                            const Positioned(
                                              bottom: 0,
                                              right: 0,
                                              child: CircleAvatar(
                                                radius: 6,
                                                backgroundColor: Colors.green,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          name,
                                          style: const TextStyle(
                                            fontSize: 11,
                                            color: AppColors.textGrey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Filtered chat list
                      ..._filteredChats(chats, _searchController.text).map(
                        (chat) => _ChatTile(
                          name: chat['name'] as String,
                          msg: chat['msg'] as String,
                          time: chat['time'] as String,
                          unread: chat['unread'] as int,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute<void>(
                                builder: (_) => ChatConversationScreen(
                                  chatName: chat['name'] as String,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (!widget.hideBottomNav)
                buildBottomNav(context, 2, isTherapist: widget.isTherapist),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChatTile extends StatelessWidget {
  final String name;
  final String msg;
  final String time;
  final int unread;
  final VoidCallback? onTap;

  const _ChatTile({
    required this.name,
    required this.msg,
    required this.time,
    required this.unread,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 4),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          color: unread > 0 ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: AppColors.primaryLight,
                  child: const Icon(Icons.person, color: AppColors.primary),
                ),
                if (unread > 0)
                  Positioned(
                    top: 0,
                    left: 0,
                    child: CircleAvatar(
                      radius: 9,
                      backgroundColor: AppColors.primary,
                      child: Text(
                        '$unread',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontWeight: unread > 0
                          ? FontWeight.bold
                          : FontWeight.normal,
                      color: unread > 0
                          ? AppColors.primary
                          : AppColors.textDark,
                    ),
                  ),
                  Text(
                    msg,
                    style: const TextStyle(
                      color: AppColors.textGrey,
                      fontSize: 13,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Text(
              time,
              style: const TextStyle(color: AppColors.textGrey, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
