import 'package:material_ui/material_ui.dart';

// Design only: sample conversations that cannot be opened yet.
class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Color primary = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 4,
        shadowColor: Colors.black26,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Text(
          'Chats',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: primary,
          ),
        ),
      ),
      body: ListView(
        children: const [
          ChatItem(
            initials: 'PS',
            name: 'Pasang Sherpa',
            message: 'I can do it for USD 110, jeep included.',
            time: '10:24',
            unread: true,
          ),
          ChatItem(
            initials: 'MG',
            name: 'Maya Gurung',
            message: 'Okay, see you in Baglung!',
            time: 'Yesterday',
          ),
        ],
      ),
    );
  }
}

// One conversation in the list
class ChatItem extends StatelessWidget {
  const ChatItem({
    super.key,
    required this.initials,
    required this.name,
    required this.message,
    required this.time,
    this.unread = false,
  });

  final String initials;
  final String name;
  final String message;
  final String time;
  final bool unread;

  @override
  Widget build(BuildContext context) {
    final Color primary = Theme.of(context).colorScheme.primary;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: primary,
            child: Text(
              initials,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      time,
                      style: TextStyle(
                        fontSize: 12,
                        color: unread ? primary : Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                // Unread messages are darker and bolder
                Text(
                  message,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: unread ? FontWeight.w600 : FontWeight.normal,
                    color: unread ? Colors.black87 : Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
