import 'package:flutter/material.dart';
import 'package:forui/forui.dart';

class NetworkImageWidget extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;
  final BoxFit fit;
  final Widget? placeholder;
  final Widget? errorWidget;

  const NetworkImageWidget({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.borderRadius,
    this.fit = BoxFit.cover,
    this.placeholder,
    this.errorWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        color: FTheme.of(context).colors.muted.withOpacity(0.3),
      ),
      child: ClipRRect(
        borderRadius: borderRadius ?? BorderRadius.zero,
        child: Image.network(
          imageUrl,
          width: width,
          height: height,
          fit: fit,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;

            return placeholder ??
                Container(
                  width: width,
                  height: height,
                  decoration: BoxDecoration(
                    color: FTheme.of(context).colors.muted.withOpacity(0.3),
                    borderRadius: borderRadius,
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: FTheme.of(context).colors.primary,
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                      loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        ),
                        if (width != null && width! > 80) ...[
                          const SizedBox(height: 8),
                          Text(
                            'Loading...',
                            style: FTheme.of(context).typography.xs.copyWith(
                              color: FTheme.of(context).colors.mutedForeground,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
          },
          errorBuilder: (context, error, stackTrace) {
            return errorWidget ??
                Container(
                  width: width,
                  height: height,
                  decoration: BoxDecoration(
                    color: FTheme.of(context).colors.muted.withOpacity(0.3),
                    borderRadius: borderRadius,
                    border: Border.all(color: FTheme.of(context).colors.border),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          FIcons.imageOff,
                          size: width != null && width! > 80 ? 32 : 24,
                          color: FTheme.of(context).colors.mutedForeground,
                        ),
                        if (width != null && width! > 80) ...[
                          const SizedBox(height: 8),
                          Text(
                            'Image not available',
                            style: FTheme.of(context).typography.xs.copyWith(
                              color: FTheme.of(context).colors.mutedForeground,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ],
                    ),
                  ),
                );
          },
        ),
      ),
    );
  }
}

class PropertyImageGallery extends StatelessWidget {
  final List<String> imageUrls;
  final int selectedIndex;
  final ValueChanged<int>? onImageSelected;
  final double height;
  final BorderRadius? borderRadius;

  const PropertyImageGallery({
    super.key,
    required this.imageUrls,
    this.selectedIndex = 0,
    this.onImageSelected,
    this.height = 200,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    if (imageUrls.isEmpty) {
      return Container(
        height: height,
        decoration: BoxDecoration(
          color: FTheme.of(context).colors.primary.withOpacity(0.1),
          borderRadius: borderRadius ?? BorderRadius.circular(12),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                FIcons.house,
                size: 48,
                color: FTheme.of(context).colors.primary,
              ),
              const SizedBox(height: 8),
              Text(
                'No images available',
                style: FTheme.of(context).typography.sm.copyWith(
                  color: FTheme.of(context).colors.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      children: [
        // Main image
        Stack(
          children: [
            NetworkImageWidget(
              imageUrl: imageUrls[selectedIndex.clamp(0, imageUrls.length - 1)],
              height: height,
              width: double.infinity,
              borderRadius: borderRadius ?? BorderRadius.circular(12),
            ),
            // Image counter
            Positioned(
              bottom: 12,
              right: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: FTheme.of(context).colors.background.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${selectedIndex + 1}/${imageUrls.length}',
                  style: FTheme.of(context).typography.xs,
                ),
              ),
            ),
          ],
        ),
        if (imageUrls.length > 1) ...[
          const SizedBox(height: 12),
          // Thumbnail gallery
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: imageUrls.length,
              itemBuilder: (context, index) {
                final isSelected = index == selectedIndex;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () => onImageSelected?.call(index),
                    child: Container(
                      width: 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: isSelected
                              ? FTheme.of(context).colors.primary
                              : FTheme.of(context).colors.border,
                          width: isSelected ? 2 : 1,
                        ),
                      ),
                      child: NetworkImageWidget(
                        imageUrl: imageUrls[index],
                        width: 60,
                        height: 60,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ],
    );
  }
}
