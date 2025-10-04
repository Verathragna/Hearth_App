import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      {
        'type': 'like',
        'user': 'Sarah Johnson',
        'action': 'liked your recipe',
        'recipe': 'Mushroom Risotto',
        'time': '2h ago',
        'avatar': 'https://images.unsplash.com/photo-1489424731084-a5d8b219a5bb?w=150',
        'read': false,
      },
      {
        'type': 'comment',
        'user': 'Alex Chen',
        'action': 'commented on',
        'recipe': 'Chocolate Cake',
        'time': '4h ago',
        'avatar': 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150',
        'read': false,
      },
      {
        'type': 'follow',
        'user': 'Mike Thompson',
        'action': 'started following you',
        'recipe': null,
        'time': '1d ago',
        'avatar': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150',
        'read': true,
      },
      {
        'type': 'save',
        'user': 'Emma Davis',
        'action': 'saved your recipe',
        'recipe': 'Mediterranean Salad',
        'time': '2d ago',
        'avatar': 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=150',
        'read': true,
      },
      {
        'type': 'like',
        'user': 'Maria Rodriguez',
        'action': 'liked your recipe',
        'recipe': 'Grilled Chicken',
        'time': '3d ago',
        'avatar': 'https://images.unsplash.com/photo-1494790108755-2616c0763c65?w=150',
        'read': true,
      },
    ];

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: Text(
          'Notifications',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Theme.of(context).colorScheme.surface,
        elevation: 0,
        actions: [
          TextButton(
            onPressed: () {
              // TODO: Mark all as read
            },
            child: Text(
              'Mark all read',
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
      body: notifications.isEmpty
          ? _buildEmptyState(context)
          : ListView.builder(
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                final notification = notifications[index];
                return _buildNotificationItem(context, notification);
              },
            ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications_none,
            size: 64,
            color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.4),
          ),
          const SizedBox(height: 16),
          Text(
            'No notifications yet',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'When someone likes or comments on your recipes,\nyou\'ll see it here',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.4),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem(BuildContext context, Map<String, dynamic> notification) {
    final isRead = notification['read'] as bool;
    
    return Container(
      decoration: BoxDecoration(
        color: isRead 
            ? Colors.transparent 
            : Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.1),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Stack(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundImage: NetworkImage(notification['avatar'] as String),
            ),
            if (!isRead)
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                      color: Theme.of(context).colorScheme.surface,
                      width: 2,
                    ),
                  ),
                ),
              ),
          ],
        ),
        title: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: notification['user'] as String,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              TextSpan(
                text: ' ${notification['action']}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              if (notification['recipe'] != null) ...[
                TextSpan(
                  text: ' "${notification['recipe']}"',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            ],
          ),
        ),
        subtitle: Text(
          notification['time'] as String,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
        trailing: _getNotificationIcon(context, notification['type'] as String),
        onTap: () {
          // TODO: Handle notification tap
        },
      ),
    );
  }

  Widget _getNotificationIcon(BuildContext context, String type) {
    late IconData iconData;
    late Color iconColor;

    switch (type) {
      case 'like':
        iconData = Icons.favorite;
        iconColor = Colors.red;
        break;
      case 'comment':
        iconData = Icons.chat_bubble;
        iconColor = Theme.of(context).colorScheme.primary;
        break;
      case 'follow':
        iconData = Icons.person_add;
        iconColor = Theme.of(context).colorScheme.secondary;
        break;
      case 'save':
        iconData = Icons.bookmark;
        iconColor = Theme.of(context).colorScheme.tertiary;
        break;
      default:
        iconData = Icons.notifications;
        iconColor = Theme.of(context).colorScheme.onSurface;
    }

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: iconColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Icon(
        iconData,
        size: 16,
        color: iconColor,
      ),
    );
  }
}