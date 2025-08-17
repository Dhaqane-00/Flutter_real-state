import 'package:flutter/material.dart';
import 'package:forui/forui.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<FavoriteItem> favoriteItems = [
    FavoriteItem(
      id: '1',
      title: 'Flutter Development',
      description: 'Learn Flutter app development',
      category: 'Programming',
    ),
    FavoriteItem(
      id: '2',
      title: 'UI/UX Design',
      description: 'Modern design principles',
      category: 'Design',
    ),
    FavoriteItem(
      id: '3',
      title: 'Dart Language',
      description: 'Master Dart programming',
      category: 'Programming',
    ),
    FavoriteItem(
      id: '4',
      title: 'Mobile Architecture',
      description: 'App architecture patterns',
      category: 'Architecture',
    ),
    FavoriteItem(
      id: '5',
      title: 'State Management',
      description: 'Flutter state management solutions',
      category: 'Programming',
    ),
  ];

  void _removeFavorite(String id) {
    setState(() {
      favoriteItems.removeWhere((item) => item.id == id);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Removed from favorites'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Icon(
            FIcons.heart,
            size: 64,
            color: FTheme.of(context).colors.primary,
          ),
          const SizedBox(height: 20),
          Text('Favorites', style: FTheme.of(context).typography.xl2),
          const SizedBox(height: 10),
          Text(
            favoriteItems.isEmpty
                ? 'No favorites yet. Add some items to see them here!'
                : 'Your favorite items (${favoriteItems.length})',
            style: FTheme.of(context).typography.base,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          if (favoriteItems.isEmpty)
            _buildEmptyState()
          else
            _buildFavoritesList(),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          Icon(
            FIcons.heart,
            size: 48,
            color: FTheme.of(context).colors.mutedForeground,
          ),
          const SizedBox(height: 16),
          Text(
            'Start adding favorites!',
            style: FTheme.of(context).typography.lg.copyWith(
              color: FTheme.of(context).colors.mutedForeground,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Tap the heart icon on items you love to see them here.',
            style: FTheme.of(context).typography.sm.copyWith(
              color: FTheme.of(context).colors.mutedForeground,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildFavoritesList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: favoriteItems.length,
      itemBuilder: (context, index) {
        final item = favoriteItems[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          child: GestureDetector(
            onTap: () {
              // Handle item tap - could navigate to detail screen
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Tapped on ${item.title}')),
              );
            },
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: FTheme.of(context).colors.background,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: FTheme.of(context).colors.border,
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: FTheme.of(
                      context,
                    ).colors.foreground.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: FTheme.of(context).colors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      FIcons.heart,
                      color: FTheme.of(context).colors.primary,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title,
                          style: FTheme.of(context).typography.base.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.description,
                          style: FTheme.of(context).typography.sm.copyWith(
                            color: FTheme.of(context).colors.mutedForeground,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: FTheme.of(context).colors.secondary,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            item.category,
                            style: FTheme.of(context).typography.xs.copyWith(
                              color: FTheme.of(
                                context,
                              ).colors.secondaryForeground,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  GestureDetector(
                    onTap: () => _removeFavorite(item.id),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: FTheme.of(
                          context,
                        ).colors.destructive.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        FIcons.x,
                        color: FTheme.of(context).colors.destructive,
                        size: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class FavoriteItem {
  final String id;
  final String title;
  final String description;
  final String category;

  const FavoriteItem({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
  });
}
