import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../services/contact_photo_style.dart';

/// Photo + scrim for fullscreen contact backgrounds (detail screen, previews).
class ContactPhotoFullscreenBackdrop extends StatelessWidget {
  const ContactPhotoFullscreenBackdrop({
    super.key,
    required this.photoBytes,
    required this.placement,
    required this.overlayBase,
    this.cacheWidth,
  });

  final Uint8List photoBytes;
  final ContactPhotoFullscreenPlacement placement;
  final Color overlayBase;
  final int? cacheWidth;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;
    final bandHeight = placement == ContactPhotoFullscreenPlacement.full
        ? screenHeight
        : screenHeight * ContactPhotoFullscreenPlacement.bandHeightFraction;

    final topOffset = switch (placement) {
      ContactPhotoFullscreenPlacement.full => 0.0,
      ContactPhotoFullscreenPlacement.top => 0.0,
      ContactPhotoFullscreenPlacement.center => (screenHeight - bandHeight) / 2,
      ContactPhotoFullscreenPlacement.bottom => screenHeight - bandHeight,
    };

    final gradient = placement == ContactPhotoFullscreenPlacement.full
      ? [
            overlayBase.withValues(alpha: 0.58),
            overlayBase.withValues(alpha: 0.42),
            overlayBase.withValues(alpha: 0.68),
          ]
      : [
            overlayBase.withValues(alpha: 0.45),
            overlayBase.withValues(alpha: 0.32),
            overlayBase.withValues(alpha: 0.55),
          ];

    final cacheHeight =
        (bandHeight * MediaQuery.devicePixelRatioOf(context))
            .round()
            .clamp(1, 2048);

    return Stack(
      children: [
        Positioned(
          top: topOffset,
          left: 0,
          right: 0,
          height: bandHeight,
          child: Image.memory(
            photoBytes,
            fit: BoxFit.cover,
            alignment: Alignment.center,
            gaplessPlayback: true,
            cacheWidth: cacheWidth,
            cacheHeight: cacheHeight,
            errorBuilder: (_, __, ___) => const SizedBox.shrink(),
          ),
        ),
        Positioned(
          top: topOffset,
          left: 0,
          right: 0,
          height: bandHeight,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: gradient,
              ),
            ),
          ),
        ),
      ],
    );
  }
}