import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../core/labels.dart';
import '../core/theme.dart';
import '../features/animals/animal.dart';
import '../l10n/app_localizations.dart';

/// Network image with a soft placeholder and a paw fallback when there is no photo.
class NetworkPhoto extends StatelessWidget {
  const NetworkPhoto(this.url, {super.key, this.fit = BoxFit.cover, this.icon = Icons.pets});
  final String? url;
  final BoxFit fit;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final fallback = Container(
      color: AppColors.paleGreen,
      alignment: Alignment.center,
      child: Icon(icon, color: AppColors.iconGreen.withValues(alpha: 0.5), size: 40),
    );
    if (url == null || url!.isEmpty) return fallback;
    // kept on the phone, so photos already seen also show without network
    return CachedNetworkImage(
      imageUrl: url!,
      fit: fit,
      placeholder: (_, _) => fallback,
      errorWidget: (_, _, _) => fallback,
    );
  }
}

class StatusBadge extends StatelessWidget {
  const StatusBadge(this.label, {super.key, this.color = AppColors.primary});
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(label,
            style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w700)),
      );
}

Color moderationColor(String? status) => switch (status) {
      'approved' || 'available' => AppColors.primary,
      'rejected' || 'archived' => AppColors.danger,
      'adopted' => Colors.indigo,
      _ => Colors.orange.shade800,
    };

class AnimalCard extends StatelessWidget {
  const AnimalCard(this.animal, {super.key, required this.onTap, this.showStatus = false});
  final Animal animal;
  final VoidCallback onTap;
  final bool showStatus;

  @override
  Widget build(BuildContext context) {
    final labels = Labels(AppLocalizations.of(context));
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  NetworkPhoto(animal.coverUrl),
                  if (showStatus)
                    Positioned(
                      left: 8,
                      top: 8,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: StatusBadge(labels.animalStatus(animal.status),
                            color: moderationColor(animal.status)),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(animal.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 2),
                  Text(
                    '${labels.species(animal.species)} · ${labels.age(animal.ageMonths)}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
                  ),
                  if (animal.place.isNotEmpty)
                    Text(animal.place,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Swipeable photos with dots.
class PhotoCarousel extends StatefulWidget {
  const PhotoCarousel(this.urls, {super.key, this.height = 320});
  final List<String> urls;
  final double height;

  @override
  State<PhotoCarousel> createState() => _PhotoCarouselState();
}

class _PhotoCarouselState extends State<PhotoCarousel> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    if (widget.urls.isEmpty) {
      return SizedBox(height: widget.height, child: const NetworkPhoto(null));
    }
    return SizedBox(
      height: widget.height,
      child: Stack(
        children: [
          PageView.builder(
            itemCount: widget.urls.length,
            onPageChanged: (i) => setState(() => _index = i),
            itemBuilder: (_, i) => NetworkPhoto(widget.urls[i]),
          ),
          if (widget.urls.length > 1)
            Positioned(
              bottom: 12,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 0; i < widget.urls.length; i++)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: i == _index ? 18 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: i == _index ? AppColors.lime : Colors.white70,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Small label/value chip row used in details.
class InfoChip extends StatelessWidget {
  const InfoChip(this.icon, this.label, {super.key, this.on = true});
  final IconData icon;
  final String label;
  final bool on;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: on ? AppColors.paleGreen : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, size: 16, color: on ? AppColors.iconGreen : Colors.grey),
          const SizedBox(width: 6),
          Text(label,
              style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: on ? AppColors.iconGreen : Colors.grey.shade700)),
        ]),
      );
}
