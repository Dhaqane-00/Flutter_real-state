import 'package:flutter/material.dart';
import 'package:forui/forui.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return FScaffold(
      header: FHeader.nested(
        title: const Text('Climate'),
        prefixes: [FHeaderAction(icon: Icon(FIcons.wind), onPress: null)],
        suffixes: [FHeaderAction.x(onPress: () {})],
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 40),
            Icon(
              FIcons.search,
              size: 64,
              color: FTheme.of(context).colors.primary,
            ),
            const SizedBox(height: 20),
            Text('Search', style: FTheme.of(context).typography.xl2),
            const SizedBox(height: 20),
            FTextField(
              controller: _searchController,
              hint: 'Search for something...',
            ),
            const SizedBox(height: 20),
            FButton(
              onPress: () {
                // Add search functionality here
                if (_searchController.text.isNotEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Searching for: ${_searchController.text}'),
                    ),
                  );
                }
              },
              child: const Text('Search'),
            ),
            const SizedBox(height: 20),
            _buildRecentSearches(),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentSearches() {
    final recentSearches = [
      'Flutter',
      'Dart',
      'Mobile Development',
      'UI Design',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recent Searches',
          style: FTheme.of(
            context,
          ).typography.lg.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: recentSearches.map((search) {
            return GestureDetector(
              onTap: () {
                _searchController.text = search;
                setState(() {});
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: FTheme.of(context).colors.muted,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: FTheme.of(context).colors.border),
                ),
                child: Text(search, style: FTheme.of(context).typography.sm),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
