import 'package:flutter/material.dart';

import '../component/app_theme.dart';
import '../component/identity_widgets.dart';
import '../component/message_widgets.dart';

class MessagesPage extends StatefulWidget {
  const MessagesPage({super.key});

  @override
  State<MessagesPage> createState() => _MessagesPageState();
}

class _MessagesPageState extends State<MessagesPage> {
  static const _green = Color(0xFF075E54);
  static const _chatBackground = Color(0xFFF4F1EB);

  final _searchController = TextEditingController();
  final _searchFocusNode = FocusNode();
  final _messageController = TextEditingController();
  final _messageScrollController = ScrollController();
  final List<_Conversation> _conversations = _createConversations();

  _Conversation? _activeConversation;
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    _messageController.dispose();
    _messageScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.canvas,
    body: SafeArea(
      child: LayoutBuilder(
        builder: (context, bounds) => Center(
          child: SizedBox(
            width: bounds.maxWidth < 440 ? bounds.maxWidth : 440,
            height: bounds.maxHeight,
            child: Column(
              children: [
                _activeConversation == null
                    ? _buildInboxHeader()
                    : _buildChatHeader(_activeConversation!),
                Expanded(
                  child: _activeConversation == null
                      ? _buildConversationList()
                      : _buildChat(_activeConversation!),
                ),
                if (_activeConversation != null) _buildComposer(),
              ],
            ),
          ),
        ),
      ),
    ),
  );

  Widget _buildInboxHeader() => Container(
    color: Colors.transparent,
    padding: const EdgeInsets.fromLTRB(20, 14, 14, 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'Pesan',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            IconButton(
              tooltip: 'Cari percakapan',
              onPressed: () => _searchFocusNode.requestFocus(),
              icon: const Icon(Icons.search_rounded, color: Colors.black),
            ),
          ],
        ),
        const SizedBox(height: 8),
        TextField(
          focusNode: _searchFocusNode,
          controller: _searchController,
          onChanged: (value) => setState(() => _searchQuery = value.trim()),
          style: const TextStyle(color: AppColors.primaryText, fontSize: 14),
          decoration: InputDecoration(
            hintText: 'Cari percakapan...',
            prefixIcon: const Icon(Icons.search_rounded),
            suffixIcon: _searchQuery.isEmpty
                ? null
                : IconButton(
                    tooltip: 'Hapus pencarian',
                    onPressed: () {
                      _searchController.clear();
                      setState(() => _searchQuery = '');
                    },
                    icon: const Icon(Icons.close_rounded),
                  ),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(vertical: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadii.pill),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadii.pill),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadii.pill),
              borderSide: const BorderSide(color: AppColors.lightBlue),
            ),
          ),
        ),
      ],
    ),
  );

  Widget _buildConversationList() {
    final visibleConversations = _conversations.where((conversation) {
      final query = _searchQuery.toLowerCase();
      return conversation.name.toLowerCase().contains(query) ||
          conversation.project.toLowerCase().contains(query) ||
          conversation.lastMessage.toLowerCase().contains(query);
    }).toList();

    return visibleConversations.isEmpty
        ? const Center(
            child: Text(
              'Percakapan tidak ditemukan',
              style: TextStyle(color: AppColors.muted),
            ),
          )
        : ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            itemCount: visibleConversations.length,
            separatorBuilder: (context, index) =>
                const Divider(height: 1, indent: 66),
            itemBuilder: (context, index) {
              final conversation = visibleConversations[index];
              return ConversationTile(
                conversation.name,
                conversation.project,
                conversation.lastMessage,
                conversation.messages.isEmpty
                    ? ''
                    : _formatTime(conversation.messages.last.sentAt),
                initials: conversation.initials,
                unreadCount: conversation.unreadCount,
                sentByMe:
                    conversation.messages.isNotEmpty &&
                    conversation.messages.last.fromMe,
                onTap: () {
                  FocusScope.of(context).unfocus();
                  setState(() {
                    conversation.unreadCount = 0;
                    _activeConversation = conversation;
                  });
                },
              );
            },
          );
  }

  Widget _buildChatHeader(_Conversation conversation) => Container(
    height: 66,
    padding: const EdgeInsets.symmetric(horizontal: 8),
    color: AppColors.blue,
    child: Row(
      children: [
        IconButton(
          key: const Key('back-to-conversations'),
          tooltip: 'Kembali ke daftar pesan',
          onPressed: () {
            FocusScope.of(context).unfocus();
            setState(() => _activeConversation = null);
          },
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
        ),
        AvatarBadge(initials: conversation.initials, size: 40),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                conversation.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                conversation.isOnline ? 'online' : conversation.project,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ),
        PopupMenuButton<String>(
          tooltip: 'Opsi percakapan',
          icon: const Icon(Icons.more_vert_rounded, color: Colors.white),
          onSelected: (value) {
            if (value == 'clear') _confirmClearConversation(conversation);
          },
          itemBuilder: (context) => const [
            PopupMenuItem(value: 'clear', child: Text('Bersihkan percakapan')),
          ],
        ),
      ],
    ),
  );

  Widget _buildChat(_Conversation conversation) => Container(
    color: _chatBackground,
    child: ListView.builder(
      key: ValueKey(conversation.name),
      controller: _messageScrollController,
      padding: const EdgeInsets.fromLTRB(14, 18, 14, 18),
      itemCount: conversation.messages.length,
      itemBuilder: (context, index) =>
          _MessageBubble(message: conversation.messages[index]),
    ),
  );

  Widget _buildComposer() => Container(
    padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
    color: const Color(0xFFF7F7F7),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: TextField(
            key: const Key('message-composer'),
            controller: _messageController,
            minLines: 1,
            maxLines: 4,
            textCapitalization: TextCapitalization.sentences,
            onSubmitted: (_) => _sendMessage(),
            decoration: InputDecoration(
              hintText: 'Ketik pesan',
              prefixIcon: const Icon(Icons.emoji_emotions_outlined),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadii.pill),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadii.pill),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadii.pill),
                borderSide: const BorderSide(color: _green),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        IconButton.filled(
          key: const Key('send-message'),
          tooltip: 'Kirim pesan',
          onPressed: _sendMessage,
          style: IconButton.styleFrom(
            backgroundColor: _green,
            foregroundColor: Colors.white,
            minimumSize: const Size(48, 48),
          ),
          icon: const Icon(Icons.send_rounded, size: 21),
        ),
      ],
    ),
  );

  void _sendMessage() {
    final text = _messageController.text.trim();
    final conversation = _activeConversation;
    if (text.isEmpty || conversation == null) return;

    setState(() {
      conversation.messages.add(
        _ChatMessage(text: text, fromMe: true, sentAt: DateTime.now()),
      );
      _messageController.clear();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_messageScrollController.hasClients) {
        _messageScrollController.animateTo(
          _messageScrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _confirmClearConversation(_Conversation conversation) async {
    final shouldClear = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Bersihkan percakapan?'),
        content: const Text('Semua pesan di percakapan ini akan dihapus.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Bersihkan'),
          ),
        ],
      ),
    );
    if (shouldClear == true && mounted) {
      setState(() {
        conversation.messages.clear();
        _activeConversation = null;
      });
    }
  }

  String _formatTime(DateTime time) =>
      '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';

  static List<_Conversation> _createConversations() {
    final now = DateTime.now();
    return [
      _Conversation(
        name: 'Rina Maheswari',
        initials: 'RM',
        project: 'Dashboard Inventori Sederhana',
        isOnline: true,
        unreadCount: 1,
        messages: [
          _ChatMessage(
            text: 'Hai, bagaimana perkembangan dashboard inventori?',
            fromMe: false,
            sentAt: now.subtract(const Duration(minutes: 35)),
          ),
          _ChatMessage(
            text: 'Sudah hampir selesai, tinggal merapikan tampilan.',
            fromMe: true,
            sentAt: now.subtract(const Duration(minutes: 28)),
          ),
          _ChatMessage(
            text: 'Jangan lupa tambahkan kondisi stok minimum ya.',
            fromMe: false,
            sentAt: now.subtract(const Duration(minutes: 18)),
          ),
        ],
      ),
      _Conversation(
        name: 'Dimas Pratama',
        initials: 'DP',
        project: 'Pemetaan Proses Produksi',
        messages: [
          _ChatMessage(
            text: 'Bisa kirim revisi alur produksinya hari ini?',
            fromMe: false,
            sentAt: now.subtract(const Duration(hours: 3)),
          ),
          _ChatMessage(
            text: 'Terima kasih, sudah saya kirim revisinya.',
            fromMe: true,
            sentAt: now.subtract(const Duration(hours: 2)),
          ),
        ],
      ),
      _Conversation(
        name: 'Tim Studio Kreasi Digital',
        initials: 'SK',
        project: 'Landing Page UMKM Lokal',
        messages: [
          _ChatMessage(
            text: 'Brief proyek tersedia di ruang kerja.',
            fromMe: false,
            sentAt: now.subtract(const Duration(days: 1)),
          ),
        ],
      ),
    ];
  }
}

class _Conversation {
  _Conversation({
    required this.name,
    required this.initials,
    required this.project,
    required this.messages,
    this.isOnline = false,
    this.unreadCount = 0,
  });

  final String name;
  final String initials;
  final String project;
  final bool isOnline;
  int unreadCount;
  final List<_ChatMessage> messages;

  String get lastMessage =>
      messages.isEmpty ? 'Belum ada pesan' : messages.last.text;
}

class _ChatMessage {
  const _ChatMessage({
    required this.text,
    required this.fromMe,
    required this.sentAt,
  });

  final String text;
  final bool fromMe;
  final DateTime sentAt;
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({required this.message});

  final _ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final alignment = message.fromMe
        ? Alignment.centerRight
        : Alignment.centerLeft;
    final backgroundColor = message.fromMe
        ? const Color(0xFFD9FDD3)
        : Colors.white;
    final radius = BorderRadius.only(
      topLeft: const Radius.circular(14),
      topRight: const Radius.circular(14),
      bottomLeft: Radius.circular(message.fromMe ? 14 : 4),
      bottomRight: Radius.circular(message.fromMe ? 4 : 14),
    );

    return Align(
      alignment: alignment,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 310),
        margin: const EdgeInsets.only(bottom: 9),
        padding: const EdgeInsets.fromLTRB(12, 9, 10, 7),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: radius,
          boxShadow: const [
            BoxShadow(
              color: Color(0x0A000000),
              blurRadius: 2,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                message.text,
                style: const TextStyle(
                  color: AppColors.primaryText,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
            ),
            const SizedBox(height: 3),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${message.sentAt.hour.toString().padLeft(2, '0')}:${message.sentAt.minute.toString().padLeft(2, '0')}',
                  style: const TextStyle(color: AppColors.muted, fontSize: 10),
                ),
                if (message.fromMe) ...[
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.done_all_rounded,
                    size: 14,
                    color: _MessagesPageState._green,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
