import 'package:flutter/material.dart';
import 'package:forui/forui.dart';
import '../../widgets/theme_toggle.dart';
import '../../theme/theme_provider.dart';
import '../../widgets/property_detail_sheet.dart';
import '../../widgets/network_image_widget.dart';

class HomeScreen extends StatefulWidget {
  final ThemeProvider themeProvider;

  const HomeScreen({super.key, required this.themeProvider});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'All';
  final List<String> _filterOptions = ['All', 'For Sale', 'For Rent', 'New'];

  @override
  Widget build(BuildContext context) {
    return FScaffold(
      header: FHeader(
        title: Text(
          'RealEstate Pro',
          style: FTheme.of(context).typography.xl2.copyWith(
            fontWeight: FontWeight.bold,
            color: FTheme.of(context).colors.primary,
          ),
        ),
        suffixes: [
          FHeaderAction(
            icon: Icon(FIcons.bell),
            onPress: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Notifications')));
            },
          ),
        ],
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWelcomeSection(context),
            const SizedBox(height: 24),
            _buildSearchSection(context),
            const SizedBox(height: 24),
            _buildQuickStats(context),
            const SizedBox(height: 24),
            _buildFilterTabs(context),
            const SizedBox(height: 20),
            _buildFeaturedProperties(context),
            const SizedBox(height: 24),
            _buildRecentProperties(context),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            FTheme.of(context).colors.primary,
            FTheme.of(context).colors.primary.withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome Back!',
                      style: FTheme.of(context).typography.xl.copyWith(
                        color: FTheme.of(context).colors.primaryForeground,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Find your dream property today',
                      style: FTheme.of(context).typography.sm.copyWith(
                        color: FTheme.of(
                          context,
                        ).colors.primaryForeground.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: FTheme.of(context).colors.muted.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: FTheme.of(context).colors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Search Properties',
            style: FTheme.of(
              context,
            ).typography.lg.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: FTextField(
                  controller: _searchController,
                  hint: 'Location, property type, or keyword...',
                ),
              ),
              const SizedBox(width: 12),
              FButton(
                style: FButtonStyle.primary(),
                onPress: () {
                  if (_searchController.text.isNotEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Searching for: ${_searchController.text}',
                        ),
                      ),
                    );
                  }
                },
                child: const Icon(FIcons.search),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStats(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(context, '1,234', 'Properties', FIcons.house),
        ),
        const SizedBox(width: 12),
        Expanded(child: _buildStatCard(context, '567', 'For Sale', FIcons.tag)),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(context, '89', 'New Today', FIcons.plus),
        ),
      ],
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String value,
    String label,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: FTheme.of(context).colors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: FTheme.of(context).colors.border),
        boxShadow: [
          BoxShadow(
            color: FTheme.of(context).colors.foreground.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: FTheme.of(context).colors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: FTheme.of(context).colors.primary,
              size: 20,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: FTheme.of(
              context,
            ).typography.lg.copyWith(fontWeight: FontWeight.bold),
          ),
          Text(
            label,
            style: FTheme.of(context).typography.xs.copyWith(
              color: FTheme.of(context).colors.mutedForeground,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterTabs(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Browse Properties',
          style: FTheme.of(
            context,
          ).typography.lg.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: _filterOptions.map((filter) {
              final isSelected = _selectedFilter == filter;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: GestureDetector(
                  onTap: () => setState(() => _selectedFilter = filter),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? FTheme.of(context).colors.primary
                          : FTheme.of(context).colors.secondary,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected
                            ? FTheme.of(context).colors.primary
                            : FTheme.of(context).colors.border,
                      ),
                    ),
                    child: Text(
                      filter,
                      style: FTheme.of(context).typography.sm.copyWith(
                        color: isSelected
                            ? FTheme.of(context).colors.primaryForeground
                            : FTheme.of(context).colors.foreground,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturedProperties(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Featured Properties',
              style: FTheme.of(
                context,
              ).typography.lg.copyWith(fontWeight: FontWeight.w600),
            ),
            GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('View all featured properties')),
                );
              },
              child: Text(
                'View All',
                style: FTheme.of(context).typography.sm.copyWith(
                  color: FTheme.of(context).colors.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 280,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 3,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(right: 16),
                child: _buildFeaturedPropertyCard(context, index),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturedPropertyCard(BuildContext context, int index) {
    final properties = [
      {
        'title': 'Modern Villa',
        'price': '\$850,000',
        'location': 'Beverly Hills, CA',
        'beds': '4',
        'baths': '3',
        'area': '2,500 sq ft',
        'images':
            'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=400&h=300&fit=crop,https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=400&h=300&fit=crop,https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?w=400&h=300&fit=crop',
        'mainImage':
            'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=400&h=300&fit=crop',
      },
      {
        'title': 'Downtown Loft',
        'price': '\$450,000',
        'location': 'Manhattan, NY',
        'beds': '2',
        'baths': '2',
        'area': '1,200 sq ft',
        'images':
            'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=400&h=300&fit=crop,https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=400&h=300&fit=crop,https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=400&h=300&fit=crop',
        'mainImage':
            'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=400&h=300&fit=crop',
      },
      {
        'title': 'Beach House',
        'price': '\$1,200,000',
        'location': 'Malibu, CA',
        'beds': '5',
        'baths': '4',
        'area': '3,200 sq ft',
        'images':
            'https://images.unsplash.com/photo-1571896349842-33c89424de2d?w=400&h=300&fit=crop,https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=400&h=300&fit=crop,https://images.unsplash.com/photo-1613977257363-707ba9348227?w=400&h=300&fit=crop',
        'mainImage':
            'https://images.unsplash.com/photo-1571896349842-33c89424de2d?w=400&h=300&fit=crop',
      },
    ];

    final property = properties[index];

    return GestureDetector(
      onTap: () {
        PropertyDetailSheet.show(
          context,
          property: property,
          themeProvider: widget.themeProvider,
        );
      },
      child: Container(
        width: 260,
        decoration: BoxDecoration(
          color: FTheme.of(context).colors.background,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: FTheme.of(context).colors.border),
          boxShadow: [
            BoxShadow(
              color: FTheme.of(context).colors.foreground.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Property Image
            Stack(
              children: [
                NetworkImageWidget(
                  imageUrl: property['mainImage'] ?? '',
                  height: 140,
                  width: double.infinity,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: FTheme.of(
                        context,
                      ).colors.background.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      FIcons.heart,
                      size: 16,
                      color: FTheme.of(context).colors.mutedForeground,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    property['price']!,
                    style: FTheme.of(context).typography.lg.copyWith(
                      fontWeight: FontWeight.bold,
                      color: FTheme.of(context).colors.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    property['title']!,
                    style: FTheme.of(
                      context,
                    ).typography.base.copyWith(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    property['location']!,
                    style: FTheme.of(context).typography.sm.copyWith(
                      color: FTheme.of(context).colors.mutedForeground,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _buildPropertyFeature(
                        context,
                        FIcons.house,
                        property['beds']!,
                      ),
                      const SizedBox(width: 12),
                      _buildPropertyFeature(
                        context,
                        FIcons.droplets,
                        property['baths']!,
                      ),
                      const SizedBox(width: 12),
                      _buildPropertyFeature(
                        context,
                        FIcons.square,
                        property['area']!,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPropertyFeature(
    BuildContext context,
    IconData icon,
    String value,
  ) {
    return Row(
      children: [
        Icon(icon, size: 14, color: FTheme.of(context).colors.mutedForeground),
        const SizedBox(width: 4),
        Text(
          value,
          style: FTheme.of(context).typography.xs.copyWith(
            color: FTheme.of(context).colors.mutedForeground,
          ),
        ),
      ],
    );
  }

  Widget _buildRecentProperties(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recent Properties',
          style: FTheme.of(
            context,
          ).typography.lg.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 16),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 3,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _buildRecentPropertyCard(context, index),
            );
          },
        ),
      ],
    );
  }

  Widget _buildRecentPropertyCard(BuildContext context, int index) {
    final properties = [
      {
        'title': 'Cozy Apartment',
        'price': '\$320,000',
        'location': 'Brooklyn, NY',
        'beds': '2',
        'baths': '1',
        'area': '950 sq ft',
        'type': 'For Sale',
        'images':
            'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=400&h=300&fit=crop,https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=400&h=300&fit=crop',
        'mainImage':
            'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=400&h=300&fit=crop',
      },
      {
        'title': 'Family Home',
        'price': '\$2,500/month',
        'location': 'Austin, TX',
        'beds': '3',
        'baths': '2',
        'area': '1,800 sq ft',
        'type': 'For Rent',
        'images':
            'https://images.unsplash.com/photo-1568605114967-8130f3a36994?w=400&h=300&fit=crop,https://images.unsplash.com/photo-1570129477492-45c003edd2be?w=400&h=300&fit=crop',
        'mainImage':
            'https://images.unsplash.com/photo-1568605114967-8130f3a36994?w=400&h=300&fit=crop',
      },
      {
        'title': 'Studio Loft',
        'price': '\$280,000',
        'location': 'Portland, OR',
        'beds': '1',
        'baths': '1',
        'area': '600 sq ft',
        'type': 'New',
        'images':
            'https://images.unsplash.com/photo-1560448204-61ef9b229570?w=400&h=300&fit=crop,https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=400&h=300&fit=crop',
        'mainImage':
            'https://images.unsplash.com/photo-1560448204-61ef9b229570?w=400&h=300&fit=crop',
      },
    ];

    final property = properties[index];

    return GestureDetector(
      onTap: () {
        PropertyDetailSheet.show(
          context,
          property: property,
          themeProvider: widget.themeProvider,
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: FTheme.of(context).colors.background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: FTheme.of(context).colors.border),
          boxShadow: [
            BoxShadow(
              color: FTheme.of(context).colors.foreground.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            NetworkImageWidget(
              imageUrl: property['mainImage'] ?? '',
              width: 80,
              height: 80,
              borderRadius: BorderRadius.circular(8),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        property['title']!,
                        style: FTheme.of(
                          context,
                        ).typography.base.copyWith(fontWeight: FontWeight.w600),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: property['type'] == 'New'
                              ? FTheme.of(
                                  context,
                                ).colors.primary.withOpacity(0.1)
                              : FTheme.of(context).colors.secondary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          property['type']!,
                          style: FTheme.of(context).typography.xs.copyWith(
                            color: property['type'] == 'New'
                                ? FTheme.of(context).colors.primary
                                : FTheme.of(context).colors.foreground,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    property['location']!,
                    style: FTheme.of(context).typography.sm.copyWith(
                      color: FTheme.of(context).colors.mutedForeground,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        property['price']!,
                        style: FTheme.of(context).typography.base.copyWith(
                          fontWeight: FontWeight.bold,
                          color: FTheme.of(context).colors.primary,
                        ),
                      ),
                      Row(
                        children: [
                          _buildPropertyFeature(
                            context,
                            FIcons.house,
                            property['beds']!,
                          ),
                          const SizedBox(width: 8),
                          _buildPropertyFeature(
                            context,
                            FIcons.droplets,
                            property['baths']!,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
