import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/gestures.dart';
import 'package:forui/forui.dart';
import '../theme/theme_provider.dart';
import 'network_image_widget.dart';

class PropertyDetailSheet extends StatefulWidget {
  final Map<String, String> property;
  final ThemeProvider themeProvider;
  final ScrollController? scrollController;

  const PropertyDetailSheet({
    super.key,
    required this.property,
    required this.themeProvider,
    this.scrollController,
  });

  @override
  State<PropertyDetailSheet> createState() => _PropertyDetailSheetState();

  static void show(
    BuildContext context, {
    required Map<String, String> property,
    required ThemeProvider themeProvider,
  }) {
    showFSheet(
      context: context,
      side: FLayout.btt,
      mainAxisMaxRatio: null,
      builder: (context) => DraggableScrollableSheet(
        expand: false,
        builder: (context, controller) => ScrollConfiguration(
          // This is required to enable dragging on desktop.
          behavior: ScrollConfiguration.of(context).copyWith(
            dragDevices: {
              PointerDeviceKind.touch,
              PointerDeviceKind.mouse,
              PointerDeviceKind.trackpad,
            },
          ),
          child: PropertyDetailSheet(
            property: property,
            themeProvider: themeProvider,
            scrollController: controller,
          ),
        ),
      ),
    );
  }
}

class _PropertyDetailSheetState extends State<PropertyDetailSheet> {
  bool _isBookmarked = false;
  int _selectedImageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: FTheme.of(context).colors.background,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: SingleChildScrollView(
        controller: widget.scrollController,
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),
            const SizedBox(height: 20),
            _buildImageGallery(context),
            const SizedBox(height: 20),
            _buildPropertyInfo(context),
            const SizedBox(height: 20),
            _buildFeatures(context),
            const SizedBox(height: 20),
            _buildDescription(context),
            const SizedBox(height: 20),
            _buildAmenities(context),
            const SizedBox(height: 20),
            _buildLocationInfo(context),
            const SizedBox(height: 20),
            _buildAgentInfo(context),
            const SizedBox(height: 24),
            _buildActionButtons(context),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.property['title'] ?? 'Property',
                style: FTheme.of(
                  context,
                ).typography.xl2.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(
                    FIcons.mapPin,
                    size: 16,
                    color: FTheme.of(context).colors.mutedForeground,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    widget.property['location'] ?? 'Location',
                    style: FTheme.of(context).typography.sm.copyWith(
                      color: FTheme.of(context).colors.mutedForeground,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Row(
          children: [
            GestureDetector(
              onTap: () {
                setState(() {
                  _isBookmarked = !_isBookmarked;
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      _isBookmarked
                          ? 'Added to favorites'
                          : 'Removed from favorites',
                    ),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: _isBookmarked
                      ? FTheme.of(context).colors.primary.withOpacity(0.1)
                      : FTheme.of(context).colors.secondary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  _isBookmarked ? FIcons.heart : FIcons.heart,
                  size: 20,
                  color: _isBookmarked
                      ? FTheme.of(context).colors.primary
                      : FTheme.of(context).colors.mutedForeground,
                ),
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: FTheme.of(context).colors.secondary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  FIcons.x,
                  size: 20,
                  color: FTheme.of(context).colors.foreground,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildImageGallery(BuildContext context) {
    final imagesString = widget.property['images'] ?? '';
    final imageUrls = imagesString.isNotEmpty
        ? imagesString.split(',').map((url) => url.trim()).toList()
        : <String>[];

    return PropertyImageGallery(
      imageUrls: imageUrls,
      selectedIndex: _selectedImageIndex,
      onImageSelected: (index) {
        setState(() {
          _selectedImageIndex = index;
        });
      },
      height: 200,
    );
  }

  Widget _buildPropertyInfo(BuildContext context) {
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.property['price'] ?? '\$0',
                style: FTheme.of(context).typography.xl.copyWith(
                  fontWeight: FontWeight.bold,
                  color: FTheme.of(context).colors.primary,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: FTheme.of(context).colors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  widget.property['type'] ?? 'For Sale',
                  style: FTheme.of(context).typography.xs.copyWith(
                    color: FTheme.of(context).colors.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildInfoItem(
                context,
                FIcons.house,
                widget.property['beds'] ?? '0',
                'Bedrooms',
              ),
              const SizedBox(width: 20),
              _buildInfoItem(
                context,
                FIcons.droplets,
                widget.property['baths'] ?? '0',
                'Bathrooms',
              ),
              const SizedBox(width: 20),
              _buildInfoItem(
                context,
                FIcons.square,
                widget.property['area'] ?? '0',
                'Sq Ft',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(
    BuildContext context,
    IconData icon,
    String value,
    String label,
  ) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: FTheme.of(context).colors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 16, color: FTheme.of(context).colors.primary),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: FTheme.of(
            context,
          ).typography.sm.copyWith(fontWeight: FontWeight.w600),
        ),
        Text(
          label,
          style: FTheme.of(context).typography.xs.copyWith(
            color: FTheme.of(context).colors.mutedForeground,
          ),
        ),
      ],
    );
  }

  Widget _buildFeatures(BuildContext context) {
    final features = [
      'Modern Kitchen',
      'Hardwood Floors',
      'Central Air',
      'Parking',
      'Garden',
      'Fireplace',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Key Features',
          style: FTheme.of(
            context,
          ).typography.lg.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: features.map((feature) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: FTheme.of(context).colors.secondary,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: FTheme.of(context).colors.border),
              ),
              child: Text(feature, style: FTheme.of(context).typography.sm),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildDescription(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Description',
          style: FTheme.of(
            context,
          ).typography.lg.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Text(
          'This stunning ${widget.property['title']?.toLowerCase()} offers modern living in a prime location. '
          'With ${widget.property['beds']} bedrooms and ${widget.property['baths']} bathrooms, '
          'this property features high-end finishes, spacious layouts, and premium amenities. '
          'Perfect for families or professionals seeking luxury and convenience.',
          style: FTheme.of(context).typography.base.copyWith(
            color: FTheme.of(context).colors.mutedForeground,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildAmenities(BuildContext context) {
    final amenities = [
      {'icon': FIcons.car, 'name': 'Parking'},
      {'icon': FIcons.wifi, 'name': 'WiFi'},
      {'icon': FIcons.shield, 'name': 'Security'},
      {'icon': FIcons.zap, 'name': 'Gym'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Amenities',
          style: FTheme.of(
            context,
          ).typography.lg.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 3,
          ),
          itemCount: amenities.length,
          itemBuilder: (context, index) {
            final amenity = amenities[index];
            return Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: FTheme.of(context).colors.secondary.withOpacity(0.5),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: FTheme.of(context).colors.border),
              ),
              child: Row(
                children: [
                  Icon(
                    amenity['icon'] as IconData,
                    size: 16,
                    color: FTheme.of(context).colors.primary,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    amenity['name'] as String,
                    style: FTheme.of(context).typography.sm,
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildLocationInfo(BuildContext context) {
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
          Row(
            children: [
              Icon(
                FIcons.mapPin,
                size: 20,
                color: FTheme.of(context).colors.primary,
              ),
              const SizedBox(width: 8),
              Text(
                'Location & Nearby',
                style: FTheme.of(
                  context,
                ).typography.base.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildLocationItem(context, 'School', '0.5 miles', FIcons.book),
          const SizedBox(height: 8),
          _buildLocationItem(context, 'Hospital', '1.2 miles', FIcons.plus),
          const SizedBox(height: 8),
          _buildLocationItem(
            context,
            'Shopping Mall',
            '0.8 miles',
            FIcons.shoppingBag,
          ),
        ],
      ),
    );
  }

  Widget _buildLocationItem(
    BuildContext context,
    String name,
    String distance,
    IconData icon,
  ) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: FTheme.of(context).colors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Icon(icon, size: 14, color: FTheme.of(context).colors.primary),
        ),
        const SizedBox(width: 12),
        Expanded(child: Text(name, style: FTheme.of(context).typography.sm)),
        Text(
          distance,
          style: FTheme.of(context).typography.xs.copyWith(
            color: FTheme.of(context).colors.mutedForeground,
          ),
        ),
      ],
    );
  }

  Widget _buildAgentInfo(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: FTheme.of(context).colors.secondary.withOpacity(0.5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: FTheme.of(context).colors.border),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: FTheme.of(context).colors.primary,
            child: Icon(
              FIcons.user,
              color: FTheme.of(context).colors.primaryForeground,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sarah Johnson',
                  style: FTheme.of(
                    context,
                  ).typography.base.copyWith(fontWeight: FontWeight.w600),
                ),
                Text(
                  'Real Estate Agent',
                  style: FTheme.of(context).typography.sm.copyWith(
                    color: FTheme.of(context).colors.mutedForeground,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: FTheme.of(context).colors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  FIcons.phone,
                  size: 16,
                  color: FTheme.of(context).colors.primary,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: FTheme.of(context).colors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  FIcons.mail,
                  size: 16,
                  color: FTheme.of(context).colors.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: FButton(
            style: FButtonStyle.outline(),
            onPress: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Scheduling a tour...')),
              );
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(FIcons.calendar, size: 16),
                const SizedBox(width: 8),
                const Text('Schedule Tour'),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: FButton(
            style: FButtonStyle.primary(),
            onPress: () {
              _showBookingConfirmation(context);
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(FIcons.check, size: 16),
                const SizedBox(width: 8),
                const Text('Book Now'),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showBookingConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirm Booking'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Property: ${widget.property['title']}'),
              Text('Price: ${widget.property['price']}'),
              Text('Location: ${widget.property['location']}'),
              const SizedBox(height: 16),
              const Text(
                'Are you sure you want to proceed with booking this property?',
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop(); // Close the sheet
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Booking confirmed for ${widget.property['title']}!',
                    ),
                    backgroundColor: FTheme.of(context).colors.primary,
                  ),
                );
              },
              child: const Text('Confirm Booking'),
            ),
          ],
        );
      },
    );
  }
}
