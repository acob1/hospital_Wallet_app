import 'package:flutter/material.dart';
import 'package:health_wallet_app/app_theme.dart';
import 'package:health_wallet_app/features/notifications/screens/notification_settings_screen.dart';

class NotificationItem {
  final String emoji;
  final Color bgColor;
  final String title;
  final String description;
  final String time;
  final bool unread;

  const NotificationItem({
    required this.emoji,
    required this.bgColor,
    required this.title,
    required this.description,
    required this.time,
    this.unread = false,
  });
}

const _notifications = [
  NotificationItem(
    emoji: '🩺',
    bgColor: Color(0xFFFFE0E0),
    title: 'Vitals Alert',
    description: "Ama Serwaa's BP is 180/110 — Critical",
    time: '5 min ago',
    unread: true,
  ),
  NotificationItem(
    emoji: '💊',
    bgColor: Color(0xFFFFF0D0),
    title: 'Medication Reminder',
    description: 'Time to take Metformin 500mg',
    time: '15 min ago',
    unread: true,
  ),
  NotificationItem(
    emoji: '📋',
    bgColor: Color(0xFFF0EDE4),
    title: 'Lab Results Ready',
    description: 'Your CBC results from Korle Bu are available',
    time: '1 hr ago',
    unread: true,
  ),
  NotificationItem(
    emoji: '🛡️',
    bgColor: Color(0xFFEDE0F0),
    title: 'Insurance Claim',
    description: 'Acacia Health approved your claim — GH₵ 120',
    time: '2 hrs ago',
    unread: false,
  ),
];

void showNotificationPopup(BuildContext context) {
  showDialog(
    context: context,
    barrierColor: Colors.black26,
    builder: (context) {
      return const _NotificationDialog();
    },
  );
}

class _NotificationDialog extends StatefulWidget {
  const _NotificationDialog();

  @override
  State<_NotificationDialog> createState() => _NotificationDialogState();
}

class _NotificationDialogState extends State<_NotificationDialog> {
  late List<NotificationItem> _items;

  @override
  void initState() {
    super.initState();
    _items = List.from(_notifications);
  }

  void _markAllRead() {
    setState(() {
      _items = _items
          .map(
            (n) => NotificationItem(
              emoji: n.emoji,
              bgColor: n.bgColor,
              title: n.title,
              description: n.description,
              time: n.time,
              unread: false,
            ),
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Padding(
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top + 56,
          left: 20,
          right: 20,
        ),
        child: Material(
          color: Colors.transparent,
          child: Container(
            constraints: const BoxConstraints(maxHeight: 440),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.15),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildHeader(),
                const Divider(height: 1, color: AppColors.border),
                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    itemCount: _items.length,
                    separatorBuilder: (_, _) => const Divider(
                      height: 1,
                      indent: 76,
                      color: AppColors.border,
                    ),
                    itemBuilder: (context, index) {
                      return _NotificationTile(item: _items[index]);
                    },
                  ),
                ),
                const Divider(height: 1, color: AppColors.border),
                _buildSettingsButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Notifications',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: AppColors.text,
            ),
          ),
          GestureDetector(
            onTap: _markAllRead,
            child: const Text(
              'Mark all read',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: SizedBox(
        width: double.infinity,
        child: TextButton.icon(
          onPressed: () {
            Navigator.of(context).pop();
            Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationSettingsScreen()));
          },
          icon: const Icon(Icons.settings_rounded, size: 18),
          label: const Text('Notification Settings'),
          style: TextButton.styleFrom(
            backgroundColor: AppColors.bg,
            foregroundColor: AppColors.text,
            padding: const EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            textStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final NotificationItem item;

  const _NotificationTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: item.bgColor,
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: Text(item.emoji, style: const TextStyle(fontSize: 22)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight:
                        item.unread ? FontWeight.w700 : FontWeight.w600,
                    color: AppColors.text,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  item.description,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.sub,
                    height: 1.3,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  item.time,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.sub.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ),
          if (item.unread) ...[
            const SizedBox(width: 8),
            Container(
              width: 10,
              height: 10,
              margin: const EdgeInsets.only(top: 4),
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
