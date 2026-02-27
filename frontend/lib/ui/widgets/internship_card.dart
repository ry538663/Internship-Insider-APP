import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class InternshipCard extends StatelessWidget {
  final String title;
  final String organization;
  final String stipend;
  final String thumbnail;

  const InternshipCard({
    Key? key,
    required this.title,
    required this.organization,
    required this.stipend,
    required this.thumbnail,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320, // constrain width for listview
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min, // Use minimum size possible
        children: [
          // Thumbnail
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.network(
              thumbnail,
              height: 140, // Reduced from 180 to fit in 260 box
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Organization Avatar/Icon placeholder
                CircleAvatar(
                  backgroundColor: AppColors.primaryRed,
                  child: Text(organization[0],
                      style: const TextStyle(color: Colors.white)),
                ),
                const SizedBox(width: 12),
                // Text details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: AppColors.textMain,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        organization,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 14,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        stipend,
                        style: const TextStyle(
                          color: AppColors.primaryRed,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                // Action: Bookmark
                IconButton(
                  icon: const Icon(Icons.bookmark_border,
                      color: AppColors.textSecondary),
                  onPressed: () {/* Bookmark logic */},
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
