import 'package:flutter/material.dart';
import '../core/theme/app_animations.dart';
import '../core/theme/app_theme.dart';
import '../providers/bookmark_provider.dart';
import '../widgets/app_state_widgets.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = BookmarkProvider.instance;

    return Scaffold(
      appBar: AppBar(title: const Text('Saved')),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: provider,
          builder: (context, _) {
            final items = provider.items;
            if (items.isEmpty) {
              return const AppEmptyView(
                icon: Icons.bookmark_border_rounded,
                title: 'No saved items yet',
                subtitle:
                    'Tap the bookmark icon on any legal guide to save it here.',
              );
            }

            return ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final item = items[index];
                return FadeSlideTransition(
                  delay: Duration(milliseconds: 50 * (index + 1)),
                  child: Card(
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      leading: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppTheme.lightBlue,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(item.icon, color: AppTheme.primaryBlue),
                      ),
                      title: Text(
                        item.title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textDark,
                        ),
                      ),
                      subtitle: Text(
                        '${item.category} • ${item.subtitle}',
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppTheme.textMuted,
                        ),
                      ),
                      trailing: IconButton(
                        icon: const Icon(
                          Icons.bookmark_remove_rounded,
                          color: AppTheme.primaryBlue,
                        ),
                        tooltip: 'Remove bookmark',
                        onPressed: () => provider.removeBookmark(item.id),
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
