import 'package:flutter/material.dart';

class ClearCacheDialog extends StatelessWidget {
  const ClearCacheDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Clear Cache?'),
      content: const Text(
        'This will delete all:\n'
        '\u2022 Favorites\n'
        '\u2022 Recently viewed\n'
        '\u2022 Search history\n'
        '\u2022 Cached images\n'
        '\u2022 Cached configuration\n\n'
        'This action cannot be undone.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: const Text('Clear'),
        ),
      ],
    );
  }
}
