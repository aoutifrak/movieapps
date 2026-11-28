import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mangabuddy/core/notifications/firebase_service.dart';

final notificationCategoriesProvider =
    StateNotifierProvider<NotificationCategoriesNotifier, Map<String, bool>>((
      ref,
    ) {
      return NotificationCategoriesNotifier(ref);
    });

class NotificationCategoriesNotifier extends StateNotifier<Map<String, bool>> {
  final Ref _ref;

  NotificationCategoriesNotifier(this._ref)
    : super({
        'general': true,
        'promotions': true,
        'updates': true,
        'recommendations': true,
      });

  Future<void> toggle(String category) async {
    final current = state[category] ?? true;
    state = {...state, category: !current};

    final service = _ref.read(firebaseNotificationServiceProvider);
    final topic = 'category_$category';
    if (!current) {
      await service.subscribeToTopic(topic);
    } else {
      await service.unsubscribeFromTopic(topic);
    }
  }

  Future<void> setGlobalOptOut(bool optOut) async {
    // Global opt-out — clears all subscriptions
    final service = _ref.read(firebaseNotificationServiceProvider);
    for (final category in state.keys) {
      final topic = 'category_$category';
      if (optOut) {
        await service.unsubscribeFromTopic(topic);
      } else {
        await service.subscribeToTopic(topic);
      }
    }
    state = state.map((key, value) => MapEntry(key, !optOut));
  }
}

class NotificationSettings extends ConsumerWidget {
  const NotificationSettings({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(notificationCategoriesProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 24, 16, 8),
          child: Text(
            'NOTIFICATIONS',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 12,
              letterSpacing: 1.2,
            ),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.notifications_off_outlined),
          title: const Text('Push Notifications'),
          subtitle: const Text('Receive notifications on this device'),
          trailing: Switch(
            value: categories.values.any((v) => v),
            onChanged: (value) {
              ref
                  .read(notificationCategoriesProvider.notifier)
                  .setGlobalOptOut(!value);
            },
          ),
        ),
        ...categories.entries.map((entry) {
          return ListTile(
            leading: const Icon(Icons.category_outlined),
            title: Text(_categoryLabel(entry.key)),
            trailing: Switch(
              value: entry.value,
              onChanged: (_) {
                ref
                    .read(notificationCategoriesProvider.notifier)
                    .toggle(entry.key);
              },
            ),
          );
        }),
      ],
    );
  }

  String _categoryLabel(String category) {
    switch (category) {
      case 'general':
        return 'General Announcements';
      case 'promotions':
        return 'Promotions & Offers';
      case 'updates':
        return 'App Updates';
      case 'recommendations':
        return 'Content Recommendations';
      default:
        return category;
    }
  }
}
