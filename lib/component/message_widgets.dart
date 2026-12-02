import 'package:flutter/material.dart';

import 'app_theme.dart';
import 'identity_widgets.dart';

class ConversationTile extends StatelessWidget {
  const ConversationTile(
    this.name,
    this.project,
    this.preview,
    this.time, {
    super.key,
    required this.onTap,
    this.initials = 'AP',
    this.unreadCount = 0,
    this.sentByMe = false,
    this.isOnline = false,
  });

  final String name, project, preview, time;
  final VoidCallback onTap;
  final String initials;
  final int unreadCount;
  final bool sentByMe, isOnline;

  @override
  Widget build(BuildContext context) => ListTile(
    onTap: onTap,
    contentPadding: const EdgeInsets.symmetric(vertical: 5),
    leading: Stack(
      clipBehavior: Clip.none,
      children: [
        AvatarBadge(initials: initials, size: 46),
        if (isOnline)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: 13,
              height: 13,
              decoration: BoxDecoration(
                color: AppColors.green,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
          ),
      ],
    ),
    title: Row(
      children: [
        Expanded(
          child: Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.primaryText,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Text(
          time,
          style: TextStyle(
            color: unreadCount > 0 ? AppColors.green : AppColors.muted,
            fontSize: 11,
            fontWeight: unreadCount > 0 ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ],
    ),
    subtitle: Padding(
      padding: const EdgeInsets.only(top: 3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            project,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: AppColors.muted, fontSize: 11),
          ),
          const SizedBox(height: 2),
          Row(
            children: [
              if (sentByMe) ...[
                const Icon(
                  Icons.done_all_rounded,
                  size: 15,
                  color: AppColors.blue,
                ),
                const SizedBox(width: 3),
              ],
              Expanded(
                child: Text(
                  preview,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12),
                ),
              ),
              if (unreadCount > 0) ...[
                const SizedBox(width: 8),
                Container(
                  constraints: const BoxConstraints(
                    minWidth: 19,
                    minHeight: 19,
                  ),
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  decoration: const BoxDecoration(
                    color: AppColors.green,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '$unreadCount',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    ),
  );
}
