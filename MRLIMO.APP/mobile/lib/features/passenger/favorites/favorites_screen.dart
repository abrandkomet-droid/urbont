import 'package:flutter/material.dart';
import '../../../core/theme/urbont_colors.dart';
import '../../../core/theme/urbont_typography.dart';
import '../../../core/theme/urbont_spacing.dart';
import '../../../shared/widgets/urbont_app_bar.dart';
import '../../../shared/widgets/app_card.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});
  
  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  // TODO: Fetch from Supabase
  final List<Map<String, dynamic>> _favorites = [
    {'id': '1', 'name': 'John Smith', 'rating': 4.9, 'trips': 12},
    {'id': '2', 'name': 'Maria Garcia', 'rating': 5.0, 'trips': 8},
    {'id': '3', 'name': 'David Lee', 'rating': 4.8, 'trips': 5},
  ];
  
  void _removeFavorite(String id) {
    setState(() {
      _favorites.removeWhere((driver) => driver['id'] == id);
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Removed from favorites')),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'Favorite Drivers',
        showBackButton: true,
      ),
      body: _favorites.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.favorite_border, size: 64, color: URBONTColors.textSecondary),
                  const SizedBox(height: URBONTSpacing.md),
                  Text(
                    'No favorite drivers yet',
                    style: URBONTTypography.h3.copyWith(
                      color: URBONTColors.textSecondary,
                    ),
                  ),
                ],
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(URBONTSpacing.md),
              itemCount: _favorites.length,
              separatorBuilder: (context, index) => const SizedBox(height: URBONTSpacing.sm),
              itemBuilder: (context, index) {
                final driver = _favorites[index];
                return AppCard(
                  child: Row(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: URBONTColors.accent.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.person,
                          color: URBONTColors.accent,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: URBONTSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(driver['name'], style: URBONTTypography.label),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(Icons.star, color: URBONTColors.warning, size: 16),
                                const SizedBox(width: 4),
                                Text(
                                  driver['rating'].toString(),
                                  style: URBONTTypography.caption,
                                ),
                                const SizedBox(width: URBONTSpacing.sm),
                                Text(
                                  '• ${driver['trips']} trips',
                                  style: URBONTTypography.caption,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.favorite, color: URBONTColors.error),
                        onPressed: () => _removeFavorite(driver['id']),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
